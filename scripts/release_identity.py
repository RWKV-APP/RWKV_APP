#!/usr/bin/env python3
"""Validate the shared release identity before CI builds or Apple continuation."""

import argparse
import contextlib
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import platform
import re
import shutil
import subprocess
import sys
import stat
import tempfile
import zipfile
from urllib.parse import unquote, urljoin, urlparse
from urllib.request import url2pathname


APPLE_IDENTITY = Path('tools/output/apple-release-identity.json')
IOS_INFO = 'ios/mlx-swift_Cmlx.bundle/Info.plist'


def command(*args, cwd=None):
    return subprocess.check_output(args, cwd=cwd, text=True, encoding='utf-8').strip()


def verify_chat_weights(catalog, weights):
    if weights.get('generation') != 'g1n':
        raise ValueError('Current Chat release must use G1n')
    files = {item['distribution']['path']: item for item in weights['artifacts']}
    rows = catalog['chat']['model_config']
    g1d_sizes = {0.1, 0.4}
    covered = set()
    sizes = set()
    for row in rows:
        size = row['modelSize']
        sizes.add(size)
        generation = 'g1d' if size in g1d_sizes else weights['generation']
        path = unquote(urlparse(row['url']).path)
        names = [row['name'], path.rsplit('/', 1)[-1]]
        if row.get('fileName'):
            names.append(row['fileName'])
        for name in names:
            revisions = re.findall(r'(?<![a-z0-9])g\d+[a-z0-9]*(?![a-z0-9])', name.lower())
            declared = re.findall(r'(?<![a-z0-9.])(\d+(?:\.\d+)?)b(?![a-z0-9])', name.lower())
            if set(revisions) != {generation} or set(map(float, declared)) != {size}:
                raise ValueError(f'Invalid Chat generation or size: {name}')
        if size in g1d_sizes:
            continue
        key = path.removeprefix('HaloWang/rwkv-weights/resolve/main/')
        item = files.get(key)
        if (key == path or not item or item['filename'] != names[1] or item['modelSize'] != size
                or item['fileSize'] != row['fileSize'] or item['sha256'] != row['sha256']
                or not re.fullmatch('[0-9a-f]{64}', item['sha256'])
                or row['name'] not in item['catalogNames'] or item['quantization'] != row['quantization']
                or not set(row['platforms']).issubset(item['platforms'])
                or item['mirrors']['huggingface']['path'] != key):
            raise ValueError(f'Chat download differs from release metadata: {key}')
        covered.add(key)
    if (sizes != g1d_sizes | {1.5, 2.9, 7.2, 13.3} or covered != set(files)
            or len(files) != len(weights['artifacts']) or weights['pendingArtifacts']
            or any(len(files) != weights[k] for k in ('artifactCount', 'catalogArtifactCount', 'requiredArtifactCount'))
            or sum(row['modelSize'] not in g1d_sizes for row in rows) != weights['catalogRowCount']):
        raise ValueError('Incomplete Chat release matrix')


def load_release(root):
    release = json.loads((root / 'release.json').read_text(encoding='utf-8'))
    version = release['version']
    build = release['build']
    if not re.fullmatch(r'\d+\.\d+\.\d+', release['flutterVersion']):
        raise ValueError('A fixed Flutter version is required')
    if not re.fullmatch(r'\d+\.\d+\.\d+', version) or type(build) is not int or build < 1:
        raise ValueError('Invalid release version/build')
    tag = release.get('tag', version)
    if tag not in (version, f'{version}+{build}'):
        raise ValueError('Invalid release tag for version/build')
    actual = re.search(r'^version:\s*(\S+)', (root / 'pubspec.yaml').read_text(encoding='utf-8'), re.M)
    if actual is None or actual[1] != f'{version}+{build}':
        raise ValueError('release.json and pubspec.yaml version/build differ')
    catalog = json.loads((root / 'remote/latest.json').read_text(encoding='utf-8'))
    snapshot = json.loads((root / f'remote/{build}.json').read_text(encoding='utf-8'))
    if type(catalog.get('configBuild')) is not int or catalog['configBuild'] != build or snapshot != catalog:
        raise ValueError('Bundled and build-specific catalogs must match the release build')
    verify_chat_weights(catalog, release['weights'])
    for key in ('adapter', 'native'):
        if not re.fullmatch(r'[0-9a-f]{40}', release[key]['commit']):
            raise ValueError(f'{key} must use a full commit SHA')
    if release['adapter']['repository'] != 'RWKV-APP/rwkv_mobile_flutter' or release['native']['repository'] != 'RWKV-APP/rwkv-mobile':
        raise ValueError('Unexpected release dependency repository')
    if not re.fullmatch(r'v?[0-9][0-9A-Za-z._-]*', release['native']['tag']):
        raise ValueError('Native libraries must use an immutable version tag')
    for key in ('github', 'modelscope', 'huggingface'):
        if type(release['channels'][key]) is not bool:
            raise ValueError(f'Invalid channel flag: {key}')
    return release


def upload_github(release, files):
    repository = 'RWKV-APP/RWKV_APP'
    tag = release.get('tag', release['version'])
    prefix = f"rwkv_chat_{release['version']}_{release['build']}"
    suffixes = ('.apk', '_macos.dmg', '_linux-x64.tar.gz', '_linux-x64.AppImage',
                '_windows-x64.zip', '_windows-arm64.zip',
                '_windows-x64-setup.exe', '_windows-arm64-setup.exe')
    allowed = {prefix + suffix for suffix in suffixes}
    for file in files:
        if file.name not in allowed or file.is_symlink() or not file.is_file() or file.stat().st_size == 0:
            raise ValueError(f'Not an allowed public App package: {file.name}; keep release evidence local')
    for file in files:
        digest = hashlib.sha256()
        with file.open('rb') as stream:
            for chunk in iter(lambda: stream.read(8 * 1024 * 1024), b''):
                digest.update(chunk)
        expected = 'sha256:' + digest.hexdigest()
        def existing():
            published = json.loads(command('gh', 'release', 'view', tag, '--repo', repository, '--json', 'tagName,assets'))
            if published['tagName'] != tag:
                raise ValueError('Unexpected GitHub release tag')
            return next((asset for asset in published['assets'] if asset['name'] == file.name), None)
        asset = existing()
        if asset is None:
            subprocess.run(['gh', 'release', 'upload', tag, str(file), '--repo', repository], check=True)
            asset = existing()
        if asset is None or asset['size'] != file.stat().st_size or asset.get('digest') != expected:
            raise ValueError(f'GitHub asset differs from the release file; refusing replacement: {file.name}')
        print(f'GitHub verified: {file.name} {expected}')


def file_sha256(path):
    digest = hashlib.sha256()
    with path.open('rb') as stream:
        for chunk in iter(lambda: stream.read(8 * 1024 * 1024), b''):
            digest.update(chunk)
    return digest.hexdigest()


def require_clean(root, allow_artwork=False):
    paths = set(command('git', 'ls-files', '--modified', '--deleted', '--others', '--exclude-standard', '-z', cwd=root).split('\0'))
    paths.update(command('git', 'diff', '--cached', '--name-only', '-z', cwd=root).split('\0'))
    paths.discard('')
    if allow_artwork:
        # Keep the same generated-artwork boundary as release_git_staging.rb.
        paths = {p for p in paths if not re.search(r'\.(?:ico|png)$', p, re.I)
                 and not re.fullmatch(r'(?:ios|macos)/Runner/Assets\.xcassets/.+/Contents\.json', p)}
    if paths:
        raise RuntimeError('Preserve local source changes before release:\n' + '\n'.join(str(root / p) for p in sorted(paths)))


def verify_origin(root, repository):
    allowed = {f'https://github.com/{repository}', f'git@github.com:{repository}', f'ssh://git@github.com/{repository}'}
    for options in ((), ('--push',)):
        urls = command('git', 'remote', 'get-url', *options, '--all', 'origin', cwd=root).splitlines()
        if not urls or any(url.removesuffix('/').removesuffix('.git') not in allowed for url in urls):
            # Do not echo a potentially credential-bearing remote URL.
            raise RuntimeError(f'Unexpected origin {"push" if options else "fetch"} repository for {root.name}')


def remote_refs(repository, *refs):
    output = command('git', 'ls-remote', f'https://github.com/{repository}.git', *refs)
    return {ref: sha for sha, ref in (line.split() for line in output.splitlines())}


def peeled_tag(refs, tag):
    return refs.get(f'refs/tags/{tag}^{{}}', refs.get(f'refs/tags/{tag}'))


def check_apple_source(root, release):
    apple = release['apple']
    if 'appleRuntime' in release and (root / 'pubspec_overrides.yaml').exists():
        raise RuntimeError('Apple release cannot use pubspec_overrides.yaml')
    if apple['baseTag'] != release.get('tag', release['version']) or not re.fullmatch(r'[0-9a-f]{40}', apple['baseCommit']):
        raise RuntimeError('Apple base tag/commit does not identify the frozen release')
    for branch in (apple['sourceBranch'], apple['integrationBranch'], release['adapter']['branch'], release['native']['branch']):
        command('git', 'check-ref-format', f'refs/heads/{branch}')
    verify_origin(root, 'RWKV-APP/RWKV_APP')
    if command('git', 'branch', '--show-current', cwd=root) != apple['sourceBranch']:
        raise RuntimeError(f"Check out the Apple source branch {apple['sourceBranch']}")
    require_clean(root)
    head = command('git', 'rev-parse', 'HEAD', cwd=root)
    refs = remote_refs('RWKV-APP/RWKV_APP', f"refs/heads/{apple['sourceBranch']}",
                       f"refs/heads/{apple['integrationBranch']}", f"refs/tags/{apple['baseTag']}", f"refs/tags/{apple['baseTag']}^{{}}")
    if refs.get(f"refs/heads/{apple['sourceBranch']}") != head:
        raise RuntimeError('Apple source HEAD differs from the current official remote branch tip')
    if peeled_tag(refs, apple['baseTag']) != apple['baseCommit']:
        raise RuntimeError('The published base tag moved or is missing')
    integration = refs.get(f"refs/heads/{apple['integrationBranch']}")
    if not integration:
        raise RuntimeError('The official integration branch is missing')
    for label, ancestor in (('integration branch', integration), ('published base', apple['baseCommit'])):
        # Remote comparison also works with a shallow local checkout, without fetching or changing refs.
        comparison = json.loads(command('gh', 'api', f'repos/RWKV-APP/RWKV_APP/compare/{ancestor}...{head}',
                                        '--jq', '{status: .status, merge_base_commit: {sha: .merge_base_commit.sha}}'))
        if comparison.get('status') not in ('identical', 'ahead') or comparison.get('merge_base_commit', {}).get('sha') != ancestor:
            raise RuntimeError(f'The current remote {label} is not contained in Apple source HEAD')
    adapter = root.parent / 'rwkv_mobile_flutter'
    verify_origin(adapter, release['adapter']['repository'])
    check_adapter(adapter, release)
    check_published_apple_runtime(adapter, release)
    for key in ('adapter', 'native'):
        dependency = release[key]
        wanted = [f"refs/heads/{dependency['branch']}"]
        if key == 'native':
            wanted += [f"refs/tags/{dependency['tag']}", f"refs/tags/{dependency['tag']}^{{}}"]
        refs = remote_refs(dependency['repository'], *wanted)
        if refs.get(wanted[0]) != dependency['commit']:
            raise RuntimeError(f'{key} remote release branch differs from the verified pin; refresh and verify the release identity')
        if key == 'native' and peeled_tag(refs, dependency['tag']) != dependency['commit']:
            raise RuntimeError('The pinned native tag moved or is missing')
    return head


def check_apple_environment(release):
    if sys.platform != 'darwin' or platform.machine().lower() != 'arm64':
        raise RuntimeError('Apple release requires an arm64 macOS host')
    for tool in ('flutter', 'xcodebuild', 'xcrun', 'pod', 'gh'):
        if shutil.which(tool) is None:
            raise RuntimeError(f'Apple release prerequisite is missing: {tool}')
    flutter = json.loads(command('flutter', '--version', '--machine'))
    if flutter['frameworkVersion'] != release['flutterVersion']:
        raise RuntimeError(f"Use Flutter {release['flutterVersion']} for this release")
    command('xcodebuild', '-version')
    for sdk in ('iphoneos', 'macosx'):
        if not Path(command('xcrun', '--sdk', sdk, '--show-sdk-path')).is_dir():
            raise RuntimeError(f'Xcode SDK is missing: {sdk}')
    command('pod', '--version')
    command('gh', 'auth', 'status', '--hostname', 'github.com')
    for channel, module in (('huggingface', 'huggingface_hub'), ('modelscope', 'modelscope_hub')):
        if release['channels'][channel] and importlib.util.find_spec(module) is None:
            raise RuntimeError(f'Apple publication prerequisite is missing from this Python interpreter: {module}')


APPLE_TARGETS = ('ios', 'macos')


def check_adapter(adapter, release):
    require_clean(adapter)
    override = adapter / 'native-libraries.local.json'
    if 'appleRuntime' in release and (override.exists() or override.is_symlink()):
        raise RuntimeError('Remove the local native override from the release workspace')


def apple_assets(adapter, release):
    if command('git', 'rev-parse', 'HEAD', cwd=adapter) != release['adapter']['commit']:
        raise RuntimeError('The actual adapter checkout differs from the frozen commit')
    check_adapter(adapter, release)
    native = json.loads((adapter / 'native-libraries.json').read_text(encoding='utf-8'))
    if any(native[key] != release['native'][key] for key in ('repository', 'tag', 'commit')):
        raise RuntimeError('Adapter native libraries differ from the frozen release')
    if 'appleRuntime' not in release:
        return native['platforms']
    runtime = release['appleRuntime']
    if 'draft' in runtime:
        raise RuntimeError('Apple apps must not embed a draft model')
    source = runtime['source']
    if not re.fullmatch('[0-9a-f]{40}', source['baseCommit']) or not re.fullmatch('[0-9a-f]{64}', source['snapshotSha256']):
        raise RuntimeError('Incomplete Apple source identity')
    # Keep installation destinations bound to the adapter Git manifest.
    for target in APPLE_TARGETS:
        pinned = runtime['platforms'][target]['files']
        expected = native['platforms'][target]['files']
        if {k: v['path'] for k, v in pinned.items()} != {k: v['path'] for k, v in expected.items()}:
            raise RuntimeError(f'Apple archive paths differ from adapter: {target}')
    return runtime['platforms']


def check_published_apple_runtime(adapter, release):
    if 'appleRuntime' not in release:
        return
    assets = apple_assets(adapter, release)
    published = json.loads((adapter / 'native-libraries.json').read_text(encoding='utf-8'))['platforms']
    for target in APPLE_TARGETS:
        if any(assets[target][field] != published[target][field] for field in ('sha256', 'files')):
            raise RuntimeError(f'Apple candidate differs from the pinned native release: {target}')


def stage_apple_runtime(adapter, release, directory, verify_only=False):
    if 'appleRuntime' not in release or not directory:
        raise RuntimeError('Pinned Apple runtime and RWKV_APPLE_RUNTIME_DIR required')
    assets = apple_assets(adapter, release)
    sources = Path(directory) / 'sources.json'
    if sources.is_symlink() or not sources.is_file() or file_sha256(sources) != release['appleRuntime']['source']['snapshotSha256']:
        raise RuntimeError('Apple source manifest SHA mismatch or missing')
    archives = [(assets[t], {k: [v['path']] for k, v in assets[t]['files'].items()}) for t in APPLE_TARGETS]
    with contextlib.ExitStack() as stack:
        work = None if verify_only else Path(stack.enter_context(tempfile.TemporaryDirectory(dir=adapter.parent)))
        pending = []
        for asset, destinations in archives:
            if not re.fullmatch(r'[A-Za-z0-9_-]+\.zip', asset['archive']):
                raise RuntimeError('Invalid archive name')
            archive = Path(directory) / asset['archive']
            if archive.is_symlink() or not archive.is_file() or file_sha256(archive) != asset['sha256']:
                raise RuntimeError(f'Apple archive SHA mismatch or missing: {archive.name}')
            with zipfile.ZipFile(archive) as z:
                if sorted(z.namelist()) != sorted(destinations):
                    raise RuntimeError('Unexpected or duplicate Apple archive members')
                for member in z.infolist():
                    info = asset['files'][member.filename]
                    kind = stat.S_IFMT(member.external_attr >> 16)
                    if kind not in (0, stat.S_IFREG) or member.file_size != info['size'] or member.file_size <= 0:
                        raise RuntimeError('Invalid Apple archive member')
                    data = None if verify_only else work / str(len(pending))
                    digest = hashlib.sha256()
                    with z.open(member) as src, (contextlib.nullcontext() if verify_only else data.open('xb')) as out:
                        for chunk in iter(lambda: src.read(1024 * 1024), b''):
                            digest.update(chunk)
                            if out is not None:
                                out.write(chunk)
                    if digest.hexdigest() != info['sha256']:
                        raise RuntimeError('Apple archive member SHA mismatch')
                    if verify_only:
                        continue
                    for relative in destinations[member.filename]:
                        dest = adapter / relative
                        if (Path(relative).is_absolute() or '..' in Path(relative).parts or
                                dest.resolve() != adapter.resolve() / relative or dest.is_symlink()):
                            raise RuntimeError('Unsafe Apple runtime destination')
                        if dest.exists() and (not dest.is_file() or file_sha256(dest) != info['sha256']):
                            raise RuntimeError(f'Use a clean adapter. Different bytes already exist at {relative}')
                        pending.append((data, dest))
        if verify_only:
            return {a['archive']: a['sha256'] for a, _ in archives}
        created = []
        try:
            for data, dest in pending:
                if not dest.exists():
                    dest.parent.mkdir(parents=True, exist_ok=True)
                    with dest.open('xb') as out, data.open('rb') as src:
                        created.append(dest)
                        shutil.copyfileobj(src, out, length=1024 * 1024)
            return apple_native_files(adapter, release)
        except Exception:
            for dest in reversed(created):
                dest.unlink()
            raise


def apple_native_files(adapter, release):
    assets = apple_assets(adapter, release)
    rows = []
    for target in ('ios', 'macos'):
        asset = assets[target]
        if not re.fullmatch(r'[0-9a-f]{64}', asset['sha256']) or not asset['files']:
            raise RuntimeError(f'Incomplete pinned native archive: {target}')
        for info in asset['files'].values():
            relative = info['path']
            if not relative.startswith(target + '/') or any(part in ('', '.', '..') for part in relative.split('/')) or re.search(r'[\\:\x00-\x1f]', relative):
                raise RuntimeError('Invalid relative Apple native path')
            path = adapter / relative
            if path.is_symlink() or not path.resolve().is_relative_to(adapter.resolve()) or not path.is_file() or path.stat().st_size != info['size'] or file_sha256(path) != info['sha256']:
                raise RuntimeError(f'Apple native file differs from the pinned size/SHA: {path}')
            rows.append(dict(platform=target, path=relative, size=info['size'], sha256=info['sha256']))
    # This packaging plist is tracked in the adapter; it is not part of the native iOS ZIP.
    blob = subprocess.check_output(['git', 'show', f"{release['adapter']['commit']}:{IOS_INFO}"], cwd=adapter)
    info_path = adapter / IOS_INFO
    if info_path.is_symlink() or not info_path.is_file() or info_path.read_bytes() != blob:
        raise RuntimeError(f'iOS bundle metadata differs from the pinned adapter Git blob: {info_path}')
    rows.append(dict(platform='ios', path=IOS_INFO, size=len(blob), sha256=hashlib.sha256(blob).hexdigest()))
    allowed = {row['path'] for row in rows}
    packaged = list((adapter / 'ios').glob('*.a')) + list((adapter / 'macos').glob('*.dylib'))
    for target in ('ios', 'macos'):
        packaged += [p for p in (adapter / target / 'mlx-swift_Cmlx.bundle').rglob('*') if p.is_file() or p.is_symlink()]
    extras = sorted(str(p) for p in packaged if p.is_symlink() or p.relative_to(adapter).as_posix() not in allowed)
    if extras:
        raise RuntimeError('Unexpected native files would enter the Apple package; preserve or remove these exact files:\n' + '\n'.join(extras))
    return sorted(rows, key=lambda row: (row['platform'], row['path']))


def apple_identity(root, release):
    adapter = root.parent / 'rwkv_mobile_flutter'
    return dict(sourceCommit=command('git', 'rev-parse', 'HEAD', cwd=root),
                releaseManifestSha256=file_sha256(root / 'release.json'), adapterCommit=release['adapter']['commit'],
                **(dict(appleSource=release['appleRuntime']['source']) if 'appleRuntime' in release else
                   dict(nativeCommit=release['native']['commit'], nativeTag=release['native']['tag'])),
                nativeFiles=apple_native_files(adapter, release), version=release['version'], build=release['build'])


def prepare_apple(root, release):
    check_apple_environment(release)
    source_head = check_apple_source(root, release)
    published = json.loads(command('gh', 'release', 'view', release.get('tag', release['version']), '--repo', 'RWKV-APP/RWKV_APP', '--json', 'isDraft,tagName'))
    if published['isDraft'] or published['tagName'] != release.get('tag', release['version']):
        raise RuntimeError('The base GitHub release must already be published')
    adapter = root.parent / 'rwkv_mobile_flutter'
    sha = release['adapter']['commit']
    if command('git', 'rev-parse', 'HEAD', cwd=adapter) != sha:
        subprocess.run(['git', 'fetch', 'origin', sha], cwd=adapter, check=True)
        subprocess.run(['git', 'checkout', '--detach', sha], cwd=adapter, check=True)
    check_adapter(adapter, release)
    native = json.loads((adapter / 'native-libraries.json').read_text(encoding='utf-8'))
    if any(native[key] != release['native'][key] for key in ('repository', 'tag', 'commit')):
        raise RuntimeError('Adapter native libraries differ from the frozen release')
    if 'appleRuntime' in release:
        check_published_apple_runtime(adapter, release)
        stage_apple_runtime(adapter, release, os.environ.get('RWKV_APPLE_RUNTIME_DIR'))
    else:
        subprocess.run([sys.executable, str(adapter / 'tools/fetch_native_libraries.py'), '--platform', 'ios', '--platform', 'macos'], check=True)
    require_clean(root)
    if command('git', 'rev-parse', 'HEAD', cwd=root) != source_head or command('git', 'branch', '--show-current', cwd=root) != release['apple']['sourceBranch']:
        raise RuntimeError('Apple source changed while preparing native libraries; restart from the source preflight')
    identity = apple_identity(root, release)
    output = root / APPLE_IDENTITY
    output.parent.mkdir(parents=True, exist_ok=True)
    pending = output.with_suffix('.tmp')
    pending.write_text(json.dumps(identity, indent=2, sort_keys=True) + '\n', encoding='utf-8')
    pending.replace(output)
    return identity


def verify_package_bindings(root, target, require_pods=False):
    adapter = (root.parent / 'rwkv_mobile_flutter').resolve()
    config_path = root / '.dart_tool/package_config.json'
    config = json.loads(config_path.read_text(encoding='utf-8'))
    packages = [p for p in config['packages'] if p['name'] == 'rwkv_mobile_flutter']
    if len(packages) != 1:
        raise RuntimeError('package_config must resolve exactly one rwkv_mobile_flutter')
    uri = urlparse(urljoin(config_path.resolve().as_uri(), packages[0]['rootUri']))
    if uri.scheme != 'file' or uri.netloc not in ('', 'localhost') or uri.query or uri.fragment or Path(url2pathname(uri.path)).resolve() != adapter:
        raise RuntimeError('package_config resolves a different adapter than the verified sibling')
    plugins = json.loads((root / '.flutter-plugins-dependencies').read_text(encoding='utf-8'))
    selected = [p for p in plugins['plugins'].get(target, []) if p['name'] == 'rwkv_mobile_flutter']
    if len(selected) != 1 or Path(selected[0]['path']).resolve() != adapter:
        raise RuntimeError('Flutter plugin metadata resolves a different adapter than the verified sibling')
    pod_link = root / ('ios/.symlinks/plugins/rwkv_mobile_flutter' if target == 'ios'
                       else 'macos/Flutter/ephemeral/.symlinks/plugins/rwkv_mobile_flutter')
    present = pod_link.exists() or pod_link.is_symlink()
    if (require_pods and not present) or (present and pod_link.resolve() != adapter):
        raise RuntimeError(f'Apple Pod symlink is missing or resolves a different adapter: {pod_link}')


def verify_apple_build_inputs(root, release, target, require_pods=False):
    verify_origin(root, 'RWKV-APP/RWKV_APP')
    verify_origin(root.parent / 'rwkv_mobile_flutter', release['adapter']['repository'])
    if command('git', 'branch', '--show-current', cwd=root) != release['apple']['sourceBranch']:
        raise RuntimeError('The Apple source branch changed after preparation')
    require_clean(root, allow_artwork=True)
    check_published_apple_runtime(root.parent / 'rwkv_mobile_flutter', release)
    expected = json.loads((root / APPLE_IDENTITY).read_text(encoding='utf-8'))
    if apple_identity(root, release) != expected:
        raise RuntimeError('Apple source/release manifest/adapter/native bytes differ from the prepared identity')
    verify_package_bindings(root, target, require_pods)
    return expected


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--github-output')
    parser.add_argument('--stage-apple-runtime', type=Path)
    parser.add_argument('--verify-apple-archives', type=Path)
    parser.add_argument('--prepare-apple', action='store_true')
    parser.add_argument('--check-apple-source', action='store_true')
    parser.add_argument('--check-apple-environment', action='store_true')
    parser.add_argument('--verify-apple-build-inputs', action='store_true')
    parser.add_argument('--platform', choices=('ios', 'macos'))
    parser.add_argument('--require-pods', action='store_true')
    parser.add_argument('--upload-github', action='append', help='Upload matching files into the existing release without changing publication state')
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    release = load_release(root)
    requested_tag = os.environ.get('RWKV_RELEASE_TAG') or (os.environ.get('GITHUB_REF_NAME') if os.environ.get('GITHUB_REF_TYPE') == 'tag' else '')
    if requested_tag and requested_tag != release.get('tag', release['version']):
        raise ValueError('Requested tag differs from the frozen release tag')
    other_action = any((args.github_output, args.upload_github, args.prepare_apple, args.check_apple_source,
                        args.check_apple_environment, args.verify_apple_build_inputs, args.platform, args.require_pods))
    if args.verify_apple_archives:
        if args.stage_apple_runtime or other_action:
            parser.error('Verify archives separately')
        result = stage_apple_runtime(root.parent / 'rwkv_mobile_flutter', release, args.verify_apple_archives, verify_only=True)
        print(json.dumps(result, sort_keys=True))
        return
    if args.stage_apple_runtime:
        if other_action or (root / 'pubspec_overrides.yaml').exists():
            parser.error('Stage separately in a workspace without pubspec_overrides.yaml')
        rows = stage_apple_runtime(root.parent / 'rwkv_mobile_flutter', release, args.stage_apple_runtime)
        print(json.dumps(rows, sort_keys=True))
        return
    if args.verify_apple_build_inputs and not args.platform:
        parser.error('--verify-apple-build-inputs requires --platform ios or macos')
    if (args.check_apple_source or args.prepare_apple or args.verify_apple_build_inputs) and not release.get('apple'):
        parser.error('Apple continuation requires a published base. Use --stage-apple-runtime for local candidates.')
    if args.check_apple_source:
        check_apple_source(root, release)
    if args.check_apple_environment:
        check_apple_environment(release)
    if args.prepare_apple:
        prepare_apple(root, release)
    if args.verify_apple_build_inputs:
        verify_apple_build_inputs(root, release, args.platform, args.require_pods)
    if args.upload_github:
        batch = []
        for pattern in args.upload_github:
            files = sorted(Path.cwd().glob(pattern))
            if not files or any(not file.is_file() for file in files):
                raise ValueError(f'No release files match {pattern}')
            batch.extend(files)
        upload_github(release, list(dict.fromkeys(batch)))
    if args.github_output:
        with open(args.github_output, 'a', encoding='utf-8') as output:
            output.write(f"adapter_ref={release['adapter']['commit']}\n")
            output.write(f"flutter_version={release['flutterVersion']}\n")
            for key in ('modelscope', 'huggingface'):
                output.write(f"upload_{key}={str(release['channels'][key]).lower()}\n")
    if args.check_apple_source or args.check_apple_environment or args.prepare_apple or args.verify_apple_build_inputs:
        print(json.dumps(dict(status='passed', version=release['version'], build=release['build'],
                              sourceBranch=release.get('apple', {}).get('sourceBranch'),
                              sourceCommit=command('git', 'rev-parse', 'HEAD', cwd=root),
                              **(dict(appleSource=release['appleRuntime']['source']) if 'appleRuntime' in release else
                                 dict(nativeTag=release['native']['tag'])))))
    else:
        print(json.dumps(release))


if __name__ == '__main__':
    main()
