// Dart imports:
import 'dart:io';

// Package imports:
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/func/journal/logi_template.dart';

/// These goldens are the exact strings asserted by tools/logi/test_chat.cpp,
/// which CI compiles and runs against the patched native runtime. If this file
/// and the native test ever disagree, the journal's rendered text no longer
/// matches what Logi was trained on.
void main() {
  const String system = "System: You are Logi, a small robot child. Your mom is M. Answer as Logi.\n\n";
  const String intro = "Hello, I'm Logi, a small robot child.";

  group("native Logi template (unchanged by the journal)", () {
    test("native sources are byte-identical to the glitter-9 baseline", () {
      // Any change to the native template, detection or token handling must be
      // deliberate: update these pins together with the native test.
      // runtime.patch and build_android.sh were re-pinned for the read-only
      // token probability inspector (glitter_probe.h), and runtime.patch again
      // for the read-only layer residual copy (SAE viewer, schema 1.2); the
      // template hunks below are unchanged from the glitter-9 baseline.
      const Map<String, String> pinned = {
        "tools/logi/logi_chat.h": "0fbb628c803a800551b3280138dfacbfb200320ac1b2f2f5c278fdf276588853",
        "tools/logi/runtime.patch": "00def43ddf58a9cfeff2b723de4c9298d1db51c72620e5310f6ad6ac4bc4a0f2",
        "tools/logi/test_chat.cpp": "0c4b524e0d6062706a58593807cb62a4d169335bcfd35c3faba40527bdab5a8f",
        "tools/logi/build_android.sh": "e7a8a4aded6469896be1ccde5bc6822d0fac24357b5f2076226830be59025632",
      };
      for (final MapEntry<String, String> entry in pinned.entries) {
        final List<int> bytes = File(entry.key).readAsBytesSync();
        expect(sha256.convert(bytes).toString(), entry.value, reason: entry.key);
      }
      final String patch = File("tools/logi/runtime.patch").readAsStringSync();
      for (final String line in const [
        "+    loaded.logi_chat = glitter::is_logi_gguf(model_path);",
        "+        set_eos_token(ret_model_id, \"\\x17\");",
        "+        return glitter::logi_template(model->prompt.rfind(\"System:\", 0) == 0 ? model->prompt : std::string(), inputs, resolved_roles, add_generation_prompt);",
        "+        enable_reasoning = force_reasoning = false;",
      ]) {
        expect(patch.contains(line), isTrue, reason: line);
      }
    });

    test("Logi-*.gguf gating matches glitter::is_logi_gguf", () {
      expect(isLogiGguf("/weights/Logi-13r3-Q8_0.gguf"), isTrue);
      expect(isLogiGguf("/Logi-13r3/other.gguf"), isFalse);
      expect(isLogiGguf("Logi-photo.png"), isFalse);
      expect(isLogiGguf(r"C:\models\LOGI-7b-q4.GGUF"), isTrue);
      expect(isLogiGguf("logi-.gguf"), isFalse);
      expect(isLogiGguf("rwkv7-g1k-2.9b-20260930-ctx25600-Q4_K_M.gguf"), isFalse);
    });

    test("prompt strings match the native goldens", () {
      final String first = logiTemplate(system, ["Hi Logi!"], ["User"], addCue: true);
      expect(first, "${system}User: Hi Logi!\n\nAssistant:");
      final String second = logiTemplate(system, ["Hi Logi!", intro, "Who is your mom?"], ["User", "Assistant", "User"], addCue: true);
      expect(second, "$first $intro\x17\n\nUser: Who is your mom?\n\nAssistant:");
      expect(logiTemplate(system, ["Hi", "I love"], ["User", "Assistant"], addCue: false), "${system}User: Hi\n\nAssistant: I love");
      expect(logiTemplate(system, ["One", "Two"], ["System", "User"], addCue: true), "${system}System: One\n\nUser: Two\n\nAssistant:");
    });

    test("snapshot of a sample conversation prompt", () {
      final String prompt = logiTemplate(
        system,
        ["Good morning!", "Good morning, Mom!", "Can you count to three?"],
        ["User", "Assistant", "User"],
        addCue: true,
      );
      expect(
        prompt,
        "System: You are Logi, a small robot child. Your mom is M. Answer as Logi.\n\n"
        "User: Good morning!\n\n"
        "Assistant: Good morning, Mom!\x17\n\n"
        "User: Can you count to three?\n\n"
        "Assistant:",
      );
      expect(prompt.contains("\x16"), isFalse);
      expect("\x17".allMatches(prompt).length, 1);
    });

    test("System line is used only when it starts with 'System:'", () {
      expect(logiEffectiveSystem(system), system);
      expect(logiEffectiveSystem("<EOD>"), "");
      expect(logiEffectiveSystem("You are Logi.\n\n"), "");
      expect(logiEffectiveSystem(null), "");
    });
  });

  group("training render", () {
    test("full text equals the native continuation format plus end-of-turn", () {
      final List<String> contents = ["Hi Logi!", intro, "Who is your mom?"];
      final List<String> roles = ["user", "assistant", "user"];
      const String response = "My mom is Mom!";
      final RenderedTraining r = renderTraining(
        templateId: kLogiTemplateId,
        system: system,
        contextContents: contents,
        contextRoles: roles,
        response: response,
      );
      final String native = logiTemplate(system, [...contents, response], ["User", "Assistant", "User", "Assistant"], addCue: false);
      expect(r.full, "$native\x17");
      expect(r.prompt, logiTemplate(system, contents, ["User", "Assistant", "User"], addCue: true));
      final String spanCp = String.fromCharCodes(r.full.runes.toList().sublist(r.responseSpanCodepoints[0], r.responseSpanCodepoints[1]));
      expect(spanCp, " $response\x17");
      expect(r.full.substring(r.responseSpanUtf16[0], r.responseSpanUtf16[1]), " $response\x17");
      expect(r.exact, isTrue);
    });

    test("non-ASCII spans differ between code points, UTF-16 and bytes but select the same text", () {
      final RenderedTraining r = renderTraining(
        templateId: kLogiTemplateId,
        system: "System: Rüya says hi 🌸\n\n",
        contextContents: ["Ça va? 🌷"],
        contextRoles: ["user"],
        response: "Oui! 💖",
      );
      expect(r.responseSpanUtf16[0], isNot(r.responseSpanCodepoints[0]));
      final List<int> bytes = r.full.codeUnits.isEmpty ? <int>[] : r.full.runes.toList();
      expect(String.fromCharCodes(bytes.sublist(r.responseSpanCodepoints[0], r.responseSpanCodepoints[1])), " Oui! 💖\x17");
    });

    test("empty context still cues an assistant turn", () {
      final RenderedTraining r = renderTraining(
        templateId: kLogiTemplateId,
        system: "",
        contextContents: [],
        contextRoles: [],
        response: "Hello",
      );
      expect(r.full, "Assistant: Hello\x17");
    });
  });
}
