// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `了解 {name}`
  String parameter_help_label(Object name) {
    return Intl.message(
      '了解 $name',
      name: 'parameter_help_label',
      desc: '',
      args: [name],
    );
  }

  /// `控制选词的随机程度。\n\n调低：更倾向常见、稳妥的表达。\n调高：用词和表达更多样，也更容易偏题。\n\n不确定时保留默认值。调低不代表答案一定正确。`
  String get parameter_help_temperature {
    return Intl.message(
      '控制选词的随机程度。\n\n调低：更倾向常见、稳妥的表达。\n调高：用词和表达更多样，也更容易偏题。\n\n不确定时保留默认值。调低不代表答案一定正确。',
      name: 'parameter_help_temperature',
      desc: '',
      args: [],
    );
  }

  /// `控制下一步选词的候选范围。模型按概率从高到低保留候选，直到累计概率达到 Top P。\n\n调低：选择更集中。\n调高：允许更多不同的表达。\n\n例如 0.5 表示候选的累计概率约为 50%，不是只使用一半的词汇。`
  String get parameter_help_top_p {
    return Intl.message(
      '控制下一步选词的候选范围。模型按概率从高到低保留候选，直到累计概率达到 Top P。\n\n调低：选择更集中。\n调高：允许更多不同的表达。\n\n例如 0.5 表示候选的累计概率约为 50%，不是只使用一半的词汇。',
      name: 'parameter_help_top_p',
      desc: '',
      args: [],
    );
  }

  /// `降低再次使用已经出现过的词元（token，也就是文字片段）的倾向。\n\n调高：更倾向换一种用词。\n调低：更容易复用之前的词。\n\n过高可能影响需要重复名称、术语或代码的内容。`
  String get parameter_help_presence_penalty {
    return Intl.message(
      '降低再次使用已经出现过的词元（token，也就是文字片段）的倾向。\n\n调高：更倾向换一种用词。\n调低：更容易复用之前的词。\n\n过高可能影响需要重复名称、术语或代码的内容。',
      name: 'parameter_help_presence_penalty',
      desc: '',
      args: [],
    );
  }

  /// `根据词元（token，也就是文字片段）的出现次数抑制重复。出现越频繁，受到的影响越大。\n\n调高：更强地减少反复使用相同的词。\n调低：更容易保留重复的表达。\n\n过高可能影响表达的连贯性。`
  String get parameter_help_frequency_penalty {
    return Intl.message(
      '根据词元（token，也就是文字片段）的出现次数抑制重复。出现越频繁，受到的影响越大。\n\n调高：更强地减少反复使用相同的词。\n调低：更容易保留重复的表达。\n\n过高可能影响表达的连贯性。',
      name: 'parameter_help_frequency_penalty',
      desc: '',
      args: [],
    );
  }

  /// `控制重复惩罚随生成过程减弱的速度。\n\n调低（如 0.990）：更快减弱，较早出现的词更容易再次使用。\n调高（如 0.999）：更慢减弱，抑制重复的影响持续更久。\n\n它不改变模型的上下文记忆长度。`
  String get parameter_help_penalty_decay {
    return Intl.message(
      '控制重复惩罚随生成过程减弱的速度。\n\n调低（如 0.990）：更快减弱，较早出现的词更容易再次使用。\n调高（如 0.999）：更慢减弱，抑制重复的影响持续更久。\n\n它不改变模型的上下文记忆长度。',
      name: 'parameter_help_penalty_decay',
      desc: '',
      args: [],
    );
  }

  /// `限制单次最多生成多少个 token，包括生成的思考内容。Token 是文字片段，不等同于字数或单词数。\n\n调低：更早到达上限，回答可能被截断。\n调高：允许继续生成更长的内容，可能耗时更多。\n\n这是上限，模型也可能提前结束。`
  String get parameter_help_max_length {
    return Intl.message(
      '限制单次最多生成多少个 token，包括生成的思考内容。Token 是文字片段，不等同于字数或单词数。\n\n调低：更早到达上限，回答可能被截断。\n调高：允许继续生成更长的内容，可能耗时更多。\n\n这是上限，模型也可能提前结束。',
      name: 'parameter_help_max_length',
      desc: '',
      args: [],
    );
  }

  /// `采样设置`
  String get sampler_options {
    return Intl.message('采样设置', name: 'sampler_options', desc: '', args: []);
  }

  /// `采样设置（思考模式）`
  String get sampler_options_reasoning {
    return Intl.message(
      '采样设置（思考模式）',
      name: 'sampler_options_reasoning',
      desc: '',
      args: [],
    );
  }

  /// `生成设置`
  String get completion_options {
    return Intl.message('生成设置', name: 'completion_options', desc: '', args: []);
  }

  /// `生成设置（思考模式）`
  String get completion_options_reasoning {
    return Intl.message(
      '生成设置（思考模式）',
      name: 'completion_options_reasoning',
      desc: '',
      args: [],
    );
  }

  /// `{count} 条消息正在队列中`
  String message_in_queue(Object count) {
    return Intl.message(
      '$count 条消息正在队列中',
      name: 'message_in_queue',
      desc: '',
      args: [count],
    );
  }

  /// `-`
  String get hyphen {
    return Intl.message('-', name: 'hyphen', desc: '', args: []);
  }

  /// `风格`
  String get style {
    return Intl.message('风格', name: 'style', desc: '', args: []);
  }

  /// `管理`
  String get conversation_management {
    return Intl.message(
      '管理',
      name: 'conversation_management',
      desc: '',
      args: [],
    );
  }

  /// `权重文件保存目录`
  String get weights_saving_directory {
    return Intl.message(
      '权重文件保存目录',
      name: 'weights_saving_directory',
      desc: '',
      args: [],
    );
  }

  /// `解压中`
  String get unzipping {
    return Intl.message('解压中', name: 'unzipping', desc: '', args: []);
  }

  /// `我知道了`
  String get got_it {
    return Intl.message('我知道了', name: 'got_it', desc: '', args: []);
  }

  /// `预设`
  String get prebuilt {
    return Intl.message('预设', name: 'prebuilt', desc: '', args: []);
  }

  /// `：`
  String get colon {
    return Intl.message('：', name: 'colon', desc: '', args: []);
  }

  /// `设置全部批量参数`
  String get set_all_batch_params {
    return Intl.message(
      '设置全部批量参数',
      name: 'set_all_batch_params',
      desc: '',
      args: [],
    );
  }

  /// `See`
  String get world {
    return Intl.message('See', name: 'world', desc: '', args: []);
  }

  /// `图像问答`
  String get see {
    return Intl.message('图像问答', name: 'see', desc: '', args: []);
  }

  /// `视觉理解与 OCR`
  String get visual_understanding_and_ocr {
    return Intl.message(
      '视觉理解与 OCR',
      name: 'visual_understanding_and_ocr',
      desc: '',
      args: [],
    );
  }

  /// `请先选择一个图片`
  String get please_select_an_image_first {
    return Intl.message(
      '请先选择一个图片',
      name: 'please_select_an_image_first',
      desc: '',
      args: [],
    );
  }

  /// `更换图片`
  String get change_selected_image {
    return Intl.message(
      '更换图片',
      name: 'change_selected_image',
      desc: '',
      args: [],
    );
  }

  /// `直接渲染换行`
  String get render_newline_directly {
    return Intl.message(
      '直接渲染换行',
      name: 'render_newline_directly',
      desc: '',
      args: [],
    );
  }

  /// `已渲染换行`
  String get line_break_rendered {
    return Intl.message(
      '已渲染换行',
      name: 'line_break_rendered',
      desc: '',
      args: [],
    );
  }

  /// `已渲染换行符`
  String get escape_characters_rendered {
    return Intl.message(
      '已渲染换行符',
      name: 'escape_characters_rendered',
      desc: '',
      args: [],
    );
  }

  /// `渲染空格符号`
  String get render_space_symbol {
    return Intl.message(
      '渲染空格符号',
      name: 'render_space_symbol',
      desc: '',
      args: [],
    );
  }

  /// `已渲染空格`
  String get space_rendered {
    return Intl.message('已渲染空格', name: 'space_rendered', desc: '', args: []);
  }

  /// `已渲染空格符号`
  String get space_symbols_rendered {
    return Intl.message(
      '已渲染空格符号',
      name: 'space_symbols_rendered',
      desc: '',
      args: [],
    );
  }

  /// `空格符设置`
  String get space_symbol_settings {
    return Intl.message(
      '空格符设置',
      name: 'space_symbol_settings',
      desc: '',
      args: [],
    );
  }

  /// `换行符设置`
  String get line_break_symbol_settings {
    return Intl.message(
      '换行符设置',
      name: 'line_break_symbol_settings',
      desc: '',
      args: [],
    );
  }

  /// `空格符样式`
  String get space_symbol_style {
    return Intl.message(
      '空格符样式',
      name: 'space_symbol_style',
      desc: '',
      args: [],
    );
  }

  /// `文本颜色`
  String get text_color {
    return Intl.message('文本颜色', name: 'text_color', desc: '', args: []);
  }

  /// `背景颜色`
  String get background_color {
    return Intl.message('背景颜色', name: 'background_color', desc: '', args: []);
  }

  /// `预览`
  String get preview {
    return Intl.message('预览', name: 'preview', desc: '', args: []);
  }

  /// `仅显示 Prefill 日志`
  String get show_prefill_log_only {
    return Intl.message(
      '仅显示 Prefill 日志',
      name: 'show_prefill_log_only',
      desc: '',
      args: [],
    );
  }

  /// `文本`
  String get text {
    return Intl.message('文本', name: 'text', desc: '', args: []);
  }

  /// `Life Span`
  String get life_span {
    return Intl.message('Life Span', name: 'life_span', desc: '', args: []);
  }

  /// `小于 0.01 GB`
  String get less_than_01_gb {
    return Intl.message(
      '小于 0.01 GB',
      name: 'less_than_01_gb',
      desc: '',
      args: [],
    );
  }

  /// `状态面板`
  String get state_panel {
    return Intl.message('状态面板', name: 'state_panel', desc: '', args: []);
  }

  /// `打开状态面板`
  String get open_state_panel {
    return Intl.message('打开状态面板', name: 'open_state_panel', desc: '', args: []);
  }

  /// `已刷新`
  String get refreshed {
    return Intl.message('已刷新', name: 'refreshed', desc: '', args: []);
  }

  /// `刷新`
  String get refresh {
    return Intl.message('刷新', name: 'refresh', desc: '', args: []);
  }

  /// `关闭`
  String get close {
    return Intl.message('关闭', name: 'close', desc: '', args: []);
  }

  /// `运行日志面板`
  String get runtime_log_panel {
    return Intl.message(
      '运行日志面板',
      name: 'runtime_log_panel',
      desc: '',
      args: [],
    );
  }

  /// `打开调试日志面板`
  String get open_debug_log_panel {
    return Intl.message(
      '打开调试日志面板',
      name: 'open_debug_log_panel',
      desc: '',
      args: [],
    );
  }

  /// `导出调试面板为 .txt`
  String get export_debug_panels_to_txt {
    return Intl.message(
      '导出调试面板为 .txt',
      name: 'export_debug_panels_to_txt',
      desc: '',
      args: [],
    );
  }

  /// `已选择 {count}`
  String selected_count(Object count) {
    return Intl.message(
      '已选择 $count',
      name: 'selected_count',
      desc: '',
      args: [count],
    );
  }

  /// `全选`
  String get select_all {
    return Intl.message('全选', name: 'select_all', desc: '', args: []);
  }

  /// `取消全选`
  String get cancel_all_selection {
    return Intl.message(
      '取消全选',
      name: 'cancel_all_selection',
      desc: '',
      args: [],
    );
  }

  /// `权重文件管理`
  String get weights_mangement {
    return Intl.message(
      '权重文件管理',
      name: 'weights_mangement',
      desc: '',
      args: [],
    );
  }

  /// `存储空间占用量`
  String get total_disk_usage {
    return Intl.message(
      '存储空间占用量',
      name: 'total_disk_usage',
      desc: '',
      args: [],
    );
  }

  /// `模式`
  String get thinking_mode_alert_footer {
    return Intl.message(
      '模式',
      name: 'thinking_mode_alert_footer',
      desc: '',
      args: [],
    );
  }

  /// `请选择推理模式`
  String get think_mode_selector_title {
    return Intl.message(
      '请选择推理模式',
      name: 'think_mode_selector_title',
      desc: '',
      args: [],
    );
  }

  /// `推理模式会影响模型在推理时的表现`
  String get think_mode_selector_message {
    return Intl.message(
      '推理模式会影响模型在推理时的表现',
      name: 'think_mode_selector_message',
      desc: '',
      args: [],
    );
  }

  /// `推荐至少选择【推理-快】`
  String get think_mode_selector_recommendation {
    return Intl.message(
      '推荐至少选择【推理-快】',
      name: 'think_mode_selector_recommendation',
      desc: '',
      args: [],
    );
  }

  /// `推理{footer}-快`
  String think_button_mode_fast(Object footer) {
    return Intl.message(
      '推理$footer-快',
      name: 'think_button_mode_fast',
      desc: '',
      args: [footer],
    );
  }

  /// `推理{footer}-英`
  String think_button_mode_en(Object footer) {
    return Intl.message(
      '推理$footer-英',
      name: 'think_button_mode_en',
      desc: '',
      args: [footer],
    );
  }

  /// `推理{footer}-英短`
  String think_button_mode_en_short(Object footer) {
    return Intl.message(
      '推理$footer-英短',
      name: 'think_button_mode_en_short',
      desc: '',
      args: [footer],
    );
  }

  /// `推理{footer}-英长`
  String think_button_mode_en_long(Object footer) {
    return Intl.message(
      '推理$footer-英长',
      name: 'think_button_mode_en_long',
      desc: '',
      args: [footer],
    );
  }

  /// `none`
  String get thinking_mode_button_off {
    return Intl.message(
      'none',
      name: 'thinking_mode_button_off',
      desc: '',
      args: [],
    );
  }

  /// `中`
  String get thinking_mode_button_auto {
    return Intl.message(
      '中',
      name: 'thinking_mode_button_auto',
      desc: '',
      args: [],
    );
  }

  /// `高`
  String get thinking_mode_button_high {
    return Intl.message(
      '高',
      name: 'thinking_mode_button_high',
      desc: '',
      args: [],
    );
  }

  /// `快`
  String get thinking_mode_button_fast {
    return Intl.message(
      '快',
      name: 'thinking_mode_button_fast',
      desc: '',
      args: [],
    );
  }

  /// `英`
  String get thinking_mode_button_en {
    return Intl.message(
      '英',
      name: 'thinking_mode_button_en',
      desc: '',
      args: [],
    );
  }

  /// `英短`
  String get thinking_mode_button_en_short {
    return Intl.message(
      '英短',
      name: 'thinking_mode_button_en_short',
      desc: '',
      args: [],
    );
  }

  /// `英长`
  String get thinking_mode_button_en_long {
    return Intl.message(
      '英长',
      name: 'thinking_mode_button_en_long',
      desc: '',
      args: [],
    );
  }

  /// `默认使用 '<think>好的', 在 2025-09-21 前发布的模型中, 会自动使用 '<think>嗯'`
  String get hint_chinese_thinking_mode_template {
    return Intl.message(
      '默认使用 \'<think>好的\', 在 2025-09-21 前发布的模型中, 会自动使用 \'<think>嗯\'',
      name: 'hint_chinese_thinking_mode_template',
      desc: '',
      args: [],
    );
  }

  /// `模型大小增加，请打开一个新的对话, 以提升对话质量`
  String get model_size_increased_please_open_a_new_conversation {
    return Intl.message(
      '模型大小增加，请打开一个新的对话, 以提升对话质量',
      name: 'model_size_increased_please_open_a_new_conversation',
      desc: '',
      args: [],
    );
  }

  /// `并行`
  String get batch_inference_short {
    return Intl.message(
      '并行',
      name: 'batch_inference_short',
      desc: '',
      args: [],
    );
  }

  /// `您的声音数据为空，请检查您的麦克风`
  String get your_voice_is_empty {
    return Intl.message(
      '您的声音数据为空，请检查您的麦克风',
      name: 'your_voice_is_empty',
      desc: '',
      args: [],
    );
  }

  /// `选择 RWKV 要模仿的声音`
  String get tts_voice_source_sheet_title {
    return Intl.message(
      '选择 RWKV 要模仿的声音',
      name: 'tts_voice_source_sheet_title',
      desc: '',
      args: [],
    );
  }

  /// `在下列的不同方式中选择录入声音的方式`
  String get tts_voice_source_sheet_subtitle {
    return Intl.message(
      '在下列的不同方式中选择录入声音的方式',
      name: 'tts_voice_source_sheet_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `预设声音`
  String get tts_voice_source_preset_title {
    return Intl.message(
      '预设声音',
      name: 'tts_voice_source_preset_title',
      desc: '',
      args: [],
    );
  }

  /// `在 RWKV 内置的预设声音中选择`
  String get tts_voice_source_preset_subtitle {
    return Intl.message(
      '在 RWKV 内置的预设声音中选择',
      name: 'tts_voice_source_preset_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `我的声音`
  String get tts_voice_source_my_voice_title {
    return Intl.message(
      '我的声音',
      name: 'tts_voice_source_my_voice_title',
      desc: '',
      args: [],
    );
  }

  /// `录制我的声音，让 RWKV 模仿它`
  String get tts_voice_source_my_voice_subtitle {
    return Intl.message(
      '录制我的声音，让 RWKV 模仿它',
      name: 'tts_voice_source_my_voice_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `声音文件`
  String get tts_voice_source_file_title {
    return Intl.message(
      '声音文件',
      name: 'tts_voice_source_file_title',
      desc: '',
      args: [],
    );
  }

  /// `选择一个 WAV 文件让 RWKV 模仿它`
  String get tts_voice_source_file_subtitle {
    return Intl.message(
      '选择一个 WAV 文件让 RWKV 模仿它',
      name: 'tts_voice_source_file_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `使用下方文件的声音来生成语音`
  String get tts_voice_source_file_panel_hint {
    return Intl.message(
      '使用下方文件的声音来生成语音',
      name: 'tts_voice_source_file_panel_hint',
      desc: '',
      args: [],
    );
  }

  /// `并行推理：{count} 条输出`
  String batch_inference_running(Object count) {
    return Intl.message(
      '并行推理：$count 条输出',
      name: 'batch_inference_running',
      desc: '',
      args: [count],
    );
  }

  /// `已选择第 {index} 条输出`
  String batch_inference_selected(Object index) {
    return Intl.message(
      '已选择第 $index 条输出',
      name: 'batch_inference_selected',
      desc: '',
      args: [index],
    );
  }

  /// `这个模型不支持并行推理, 请选择带有 batch 标签的模型`
  String get this_model_does_not_support_batch_inference {
    return Intl.message(
      '这个模型不支持并行推理, 请选择带有 batch 标签的模型',
      name: 'this_model_does_not_support_batch_inference',
      desc: '',
      args: [],
    );
  }

  /// `开启`
  String get enabled {
    return Intl.message('开启', name: 'enabled', desc: '', args: []);
  }

  /// `关闭`
  String get disabled {
    return Intl.message('关闭', name: 'disabled', desc: '', args: []);
  }

  /// `请选择你喜欢的分支以进行接下来的对话`
  String get please_select_a_branch_to_continue_the_conversation {
    return Intl.message(
      '请选择你喜欢的分支以进行接下来的对话',
      name: 'please_select_a_branch_to_continue_the_conversation',
      desc: '',
      args: [],
    );
  }

  /// `已经是第一条消息了`
  String get branch_switcher_tooltip_first {
    return Intl.message(
      '已经是第一条消息了',
      name: 'branch_switcher_tooltip_first',
      desc: '',
      args: [],
    );
  }

  /// `上一条消息`
  String get branch_switcher_tooltip_prev {
    return Intl.message(
      '上一条消息',
      name: 'branch_switcher_tooltip_prev',
      desc: '',
      args: [],
    );
  }

  /// `已经是最后一条消息了`
  String get branch_switcher_tooltip_last {
    return Intl.message(
      '已经是最后一条消息了',
      name: 'branch_switcher_tooltip_last',
      desc: '',
      args: [],
    );
  }

  /// `下一条消息`
  String get branch_switcher_tooltip_next {
    return Intl.message(
      '下一条消息',
      name: 'branch_switcher_tooltip_next',
      desc: '',
      args: [],
    );
  }

  /// `已切换分支`
  String get user_message_branch_switched {
    return Intl.message(
      '已切换分支',
      name: 'user_message_branch_switched',
      desc: '',
      args: [],
    );
  }

  /// `消息操作`
  String get user_message_actions_panel_title {
    return Intl.message(
      '消息操作',
      name: 'user_message_actions_panel_title',
      desc: '',
      args: [],
    );
  }

  /// `当前消息暂无可用操作`
  String get user_message_actions_panel_empty {
    return Intl.message(
      '当前消息暂无可用操作',
      name: 'user_message_actions_panel_empty',
      desc: '',
      args: [],
    );
  }

  /// `切换分支`
  String get user_message_actions_panel_switch_branch_title {
    return Intl.message(
      '切换分支',
      name: 'user_message_actions_panel_switch_branch_title',
      desc: '',
      args: [],
    );
  }

  /// `通过上一条 / 下一条切换相邻分支`
  String get user_message_actions_panel_switch_branch_subtitle {
    return Intl.message(
      '通过上一条 / 下一条切换相邻分支',
      name: 'user_message_actions_panel_switch_branch_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `删除当前消息`
  String get delete_current_branch {
    return Intl.message(
      '删除当前消息',
      name: 'delete_current_branch',
      desc: '',
      args: [],
    );
  }

  /// `删除当前消息`
  String get delete_branch_title {
    return Intl.message(
      '删除当前消息',
      name: 'delete_branch_title',
      desc: '',
      args: [],
    );
  }

  /// `这是危险操作：将永久删除当前消息及其所有子节点，并同步删除数据库中的相关记录。该操作不可恢复，是否继续？`
  String get delete_branch_confirmation_message {
    return Intl.message(
      '这是危险操作：将永久删除当前消息及其所有子节点，并同步删除数据库中的相关记录。该操作不可恢复，是否继续？',
      name: 'delete_branch_confirmation_message',
      desc: '',
      args: [],
    );
  }

  /// `屏幕宽度`
  String get screen_width {
    return Intl.message('屏幕宽度', name: 'screen_width', desc: '', args: []);
  }

  /// `并行 × {count}`
  String batch_inference_button(Object count) {
    return Intl.message(
      '并行 × $count',
      name: 'batch_inference_button',
      desc: '',
      args: [count],
    );
  }

  /// `并行推理`
  String get batch_inference {
    return Intl.message('并行推理', name: 'batch_inference', desc: '', args: []);
  }

  /// `开启并行推理后，RWKV 可以同时生成多个答案`
  String get batch_inference_detail {
    return Intl.message(
      '开启并行推理后，RWKV 可以同时生成多个答案',
      name: 'batch_inference_detail',
      desc: '',
      args: [],
    );
  }

  /// `开启或关闭并行推理`
  String get batch_inference_enable_or_not {
    return Intl.message(
      '开启或关闭并行推理',
      name: 'batch_inference_enable_or_not',
      desc: '',
      args: [],
    );
  }

  /// `并行推理设置`
  String get batch_inference_settings {
    return Intl.message(
      '并行推理设置',
      name: 'batch_inference_settings',
      desc: '',
      args: [],
    );
  }

  /// `并行推理数量`
  String get batch_inference_count {
    return Intl.message(
      '并行推理数量',
      name: 'batch_inference_count',
      desc: '',
      args: [],
    );
  }

  /// `每次推理将生成 {count} 条消息`
  String batch_inference_count_detail(Object count) {
    return Intl.message(
      '每次推理将生成 $count 条消息',
      name: 'batch_inference_count_detail',
      desc: '',
      args: [count],
    );
  }

  /// `单线程`
  String get single_thread {
    return Intl.message('单线程', name: 'single_thread', desc: '', args: []);
  }

  /// `多线程`
  String get multi_thread {
    return Intl.message('多线程', name: 'multi_thread', desc: '', args: []);
  }

  /// `消息显示宽度`
  String get batch_inference_width {
    return Intl.message(
      '消息显示宽度',
      name: 'batch_inference_width',
      desc: '',
      args: [],
    );
  }

  /// `并行推理每条消息宽度`
  String get batch_inference_width_detail {
    return Intl.message(
      '并行推理每条消息宽度',
      name: 'batch_inference_width_detail',
      desc: '',
      args: [],
    );
  }

  /// `回答方式`
  String get response_style {
    return Intl.message('回答方式', name: 'response_style', desc: '', args: []);
  }

  /// `风格`
  String get response_style_button {
    return Intl.message(
      '风格',
      name: 'response_style_button',
      desc: '',
      args: [],
    );
  }

  /// `多种风格`
  String get response_style_many {
    return Intl.message(
      '多种风格',
      name: 'response_style_many',
      desc: '',
      args: [],
    );
  }

  /// `至少保留一种表达风格`
  String get response_style_keep_one {
    return Intl.message(
      '至少保留一种表达风格',
      name: 'response_style_keep_one',
      desc: '',
      args: [],
    );
  }

  /// `已自动切换为「今」风格`
  String get response_style_auto_switched_to_jin {
    return Intl.message(
      '已自动切换为「今」风格',
      name: 'response_style_auto_switched_to_jin',
      desc: '',
      args: [],
    );
  }

  /// `当前模型不支持 {count} 种表达风格`
  String response_style_batch_not_supported(Object count) {
    return Intl.message(
      '当前模型不支持 $count 种表达风格',
      name: 'response_style_batch_not_supported',
      desc: '',
      args: [count],
    );
  }

  /// `同时回答 {count} 个随机问题`
  String response_style_random_questions(Object count) {
    return Intl.message(
      '同时回答 $count 个随机问题',
      name: 'response_style_random_questions',
      desc: '',
      args: [count],
    );
  }

  /// `预制问题不足，无法发起 {count} 个随机问题`
  String response_style_random_questions_not_enough(Object count) {
    return Intl.message(
      '预制问题不足，无法发起 $count 个随机问题',
      name: 'response_style_random_questions_not_enough',
      desc: '',
      args: [count],
    );
  }

  /// `今`
  String get response_style_route_jin {
    return Intl.message(
      '今',
      name: 'response_style_route_jin',
      desc: '',
      args: [],
    );
  }

  /// `自然、直接`
  String get response_style_route_jin_detail {
    return Intl.message(
      '自然、直接',
      name: 'response_style_route_jin_detail',
      desc: '',
      args: [],
    );
  }

  /// `古`
  String get response_style_route_gu {
    return Intl.message(
      '古',
      name: 'response_style_route_gu',
      desc: '',
      args: [],
    );
  }

  /// `使用文言文回答`
  String get response_style_route_gu_detail {
    return Intl.message(
      '使用文言文回答',
      name: 'response_style_route_gu_detail',
      desc: '',
      args: [],
    );
  }

  /// `猫`
  String get response_style_route_mao {
    return Intl.message(
      '猫',
      name: 'response_style_route_mao',
      desc: '',
      args: [],
    );
  }

  /// `模仿猫猫的预期回答`
  String get response_style_route_mao_detail {
    return Intl.message(
      '模仿猫猫的预期回答',
      name: 'response_style_route_mao_detail',
      desc: '',
      args: [],
    );
  }

  /// `英文回答`
  String get response_style_route_en {
    return Intl.message(
      '英文回答',
      name: 'response_style_route_en',
      desc: '',
      args: [],
    );
  }

  /// `最终回答仅使用英文`
  String get response_style_route_en_detail {
    return Intl.message(
      '最终回答仅使用英文',
      name: 'response_style_route_en_detail',
      desc: '',
      args: [],
    );
  }

  /// `用日语直接回答`
  String get response_style_route_ja_detail {
    return Intl.message(
      '用日语直接回答',
      name: 'response_style_route_ja_detail',
      desc: '',
      args: [],
    );
  }

  /// `使用粤语回答`
  String get response_style_route_yue_detail {
    return Intl.message(
      '使用粤语回答',
      name: 'response_style_route_yue_detail',
      desc: '',
      args: [],
    );
  }

  /// `推理{footer}-傻`
  String thinking_mode_off(Object footer) {
    return Intl.message(
      '推理$footer-傻',
      name: 'thinking_mode_off',
      desc: '',
      args: [footer],
    );
  }

  /// `推理{footer}-中`
  String thinking_mode_auto(Object footer) {
    return Intl.message(
      '推理$footer-中',
      name: 'thinking_mode_auto',
      desc: '',
      args: [footer],
    );
  }

  /// `推理{footer}-高`
  String thinking_mode_high(Object footer) {
    return Intl.message(
      '推理$footer-高',
      name: 'thinking_mode_high',
      desc: '',
      args: [footer],
    );
  }

  /// `下载全部缺失文件`
  String get download_all_missing {
    return Intl.message(
      '下载全部缺失文件',
      name: 'download_all_missing',
      desc: '',
      args: [],
    );
  }

  /// `文本转语音`
  String get tts {
    return Intl.message('文本转语音', name: 'tts', desc: '', args: []);
  }

  /// `让 RWKV 输出语音`
  String get tts_detail {
    return Intl.message('让 RWKV 输出语音', name: 'tts_detail', desc: '', args: []);
  }

  /// `离线翻译服务器`
  String get offline_translator_server {
    return Intl.message(
      '离线翻译服务器',
      name: 'offline_translator_server',
      desc: '',
      args: [],
    );
  }

  /// `离线翻译`
  String get offline_translator {
    return Intl.message('离线翻译', name: 'offline_translator', desc: '', args: []);
  }

  /// `离线翻译文本`
  String get offline_translator_detail {
    return Intl.message(
      '离线翻译文本',
      name: 'offline_translator_detail',
      desc: '',
      args: [],
    );
  }

  /// `没有音频文件`
  String get no_audio_file {
    return Intl.message('没有音频文件', name: 'no_audio_file', desc: '', args: []);
  }

  /// `Github 仓库`
  String get github_repository {
    return Intl.message(
      'Github 仓库',
      name: 'github_repository',
      desc: '',
      args: [],
    );
  }

  /// `在 Github 上报告问题`
  String get report_an_issue_on_github {
    return Intl.message(
      '在 Github 上报告问题',
      name: 'report_an_issue_on_github',
      desc: '',
      args: [],
    );
  }

  /// `没有消息可导出`
  String get no_message_to_export {
    return Intl.message(
      '没有消息可导出',
      name: 'no_message_to_export',
      desc: '',
      args: [],
    );
  }

  /// `导出会话为 .txt 文件`
  String get export_conversation_to_txt {
    return Intl.message(
      '导出会话为 .txt 文件',
      name: 'export_conversation_to_txt',
      desc: '',
      args: [],
    );
  }

  /// `创建时间`
  String get created_at {
    return Intl.message('创建时间', name: 'created_at', desc: '', args: []);
  }

  /// `更新时间`
  String get updated_at {
    return Intl.message('更新时间', name: 'updated_at', desc: '', args: []);
  }

  /// `消息内容`
  String get message_content {
    return Intl.message('消息内容', name: 'message_content', desc: '', args: []);
  }

  /// `会话标题:`
  String get export_title {
    return Intl.message('会话标题:', name: 'export_title', desc: '', args: []);
  }

  /// `用户:`
  String get user {
    return Intl.message('用户:', name: 'user', desc: '', args: []);
  }

  /// `RWKV:`
  String get assistant {
    return Intl.message('RWKV:', name: 'assistant', desc: '', args: []);
  }

  /// `导出会话失败`
  String get export_conversation_failed {
    return Intl.message(
      '导出会话失败',
      name: 'export_conversation_failed',
      desc: '',
      args: [],
    );
  }

  /// `未知`
  String get unknown {
    return Intl.message('未知', name: 'unknown', desc: '', args: []);
  }

  /// `重命名`
  String get rename {
    return Intl.message('重命名', name: 'rename', desc: '', args: []);
  }

  /// `请输入会话名称`
  String get please_enter_conversation_name {
    return Intl.message(
      '请输入会话名称',
      name: 'please_enter_conversation_name',
      desc: '',
      args: [],
    );
  }

  /// `会话名称不能为空`
  String get conversation_name_cannot_be_empty {
    return Intl.message(
      '会话名称不能为空',
      name: 'conversation_name_cannot_be_empty',
      desc: '',
      args: [],
    );
  }

  /// `会话名称不能超过 {maxLength} 个字符`
  String conversation_name_cannot_be_longer_than_30_characters(
    Object maxLength,
  ) {
    return Intl.message(
      '会话名称不能超过 $maxLength 个字符',
      name: 'conversation_name_cannot_be_longer_than_30_characters',
      desc: '',
      args: [maxLength],
    );
  }

  /// `删除会话`
  String get delete_conversation {
    return Intl.message(
      '删除会话',
      name: 'delete_conversation',
      desc: '',
      args: [],
    );
  }

  /// `确定要删除会话吗？`
  String get delete_conversation_message {
    return Intl.message(
      '确定要删除会话吗？',
      name: 'delete_conversation_message',
      desc: '',
      args: [],
    );
  }

  /// `确定要删除 {count} 个会话吗？`
  String delete_conversations_message(Object count) {
    return Intl.message(
      '确定要删除 $count 个会话吗？',
      name: 'delete_conversations_message',
      desc: '',
      args: [count],
    );
  }

  /// `删除会话失败`
  String get delete_conversations_failed {
    return Intl.message(
      '删除会话失败',
      name: 'delete_conversations_failed',
      desc: '',
      args: [],
    );
  }

  /// `导出数据`
  String get export_data {
    return Intl.message('导出数据', name: 'export_data', desc: '', args: []);
  }

  /// `导出 SQLite 数据库`
  String get export_sqlite_database {
    return Intl.message(
      '导出 SQLite 数据库',
      name: 'export_sqlite_database',
      desc: '',
      args: [],
    );
  }

  /// `导出 Markdown 归档`
  String get export_markdown_archive {
    return Intl.message(
      '导出 Markdown 归档',
      name: 'export_markdown_archive',
      desc: '',
      args: [],
    );
  }

  /// `RWKV Chat`
  String get chat_title {
    return Intl.message('RWKV Chat', name: 'chat_title', desc: '', args: []);
  }

  /// `RWKV 黑白棋`
  String get othello_title {
    return Intl.message('RWKV 黑白棋', name: 'othello_title', desc: '', args: []);
  }

  /// `发送消息给 RWKV`
  String get send_message_to_rwkv {
    return Intl.message(
      '发送消息给 RWKV',
      name: 'send_message_to_rwkv',
      desc: '',
      args: [],
    );
  }

  /// `已复制到剪贴板`
  String get chat_copied_to_clipboard {
    return Intl.message(
      '已复制到剪贴板',
      name: 'chat_copied_to_clipboard',
      desc: '',
      args: [],
    );
  }

  /// `代码已复制到剪贴板`
  String get code_copied_to_clipboard {
    return Intl.message(
      '代码已复制到剪贴板',
      name: 'code_copied_to_clipboard',
      desc: '',
      args: [],
    );
  }

  /// `请输入消息内容`
  String get chat_empty_message {
    return Intl.message(
      '请输入消息内容',
      name: 'chat_empty_message',
      desc: '',
      args: [],
    );
  }

  /// `欢迎探索 {demoName}`
  String chat_welcome_to_use(Object demoName) {
    return Intl.message(
      '欢迎探索 $demoName',
      name: 'chat_welcome_to_use',
      desc: '',
      args: [demoName],
    );
  }

  /// `请选择一个模型`
  String get chat_please_select_a_model {
    return Intl.message(
      '请选择一个模型',
      name: 'chat_please_select_a_model',
      desc: '',
      args: [],
    );
  }

  /// `您需要先下载模型才能使用`
  String get chat_you_need_download_model_if_you_want_to_use_it {
    return Intl.message(
      '您需要先下载模型才能使用',
      name: 'chat_you_need_download_model_if_you_want_to_use_it',
      desc: '',
      args: [],
    );
  }

  /// `下载模型`
  String get download_model {
    return Intl.message('下载模型', name: 'download_model', desc: '', args: []);
  }

  /// `立即使用`
  String get use_it_now {
    return Intl.message('立即使用', name: 'use_it_now', desc: '', args: []);
  }

  /// `选择预设角色`
  String get choose_prebuilt_character {
    return Intl.message(
      '选择预设角色',
      name: 'choose_prebuilt_character',
      desc: '',
      args: [],
    );
  }

  /// `开始聊天`
  String get start_to_chat {
    return Intl.message('开始聊天', name: 'start_to_chat', desc: '', args: []);
  }

  /// `模型名称`
  String get chat_model_name {
    return Intl.message('模型名称', name: 'chat_model_name', desc: '', args: []);
  }

  /// `foo bar`
  String get foo_bar {
    return Intl.message('foo bar', name: 'foo_bar', desc: '', args: []);
  }

  /// `聊天中`
  String get chatting {
    return Intl.message('聊天中', name: 'chatting', desc: '', args: []);
  }

  /// `欢迎使用 RWKV`
  String get welcome_to_use_rwkv {
    return Intl.message(
      '欢迎使用 RWKV',
      name: 'welcome_to_use_rwkv',
      desc: '',
      args: [],
    );
  }

  /// `RWKV 黑白棋`
  String get rwkv_othello {
    return Intl.message('RWKV 黑白棋', name: 'rwkv_othello', desc: '', args: []);
  }

  /// `RWKV 聊天`
  String get rwkv_chat {
    return Intl.message('RWKV 聊天', name: 'rwkv_chat', desc: '', args: []);
  }

  /// `点击下方按钮开始新聊天`
  String get start_a_new_chat_by_clicking_the_button_below {
    return Intl.message(
      '点击下方按钮开始新聊天',
      name: 'start_a_new_chat_by_clicking_the_button_below',
      desc: '',
      args: [],
    );
  }

  /// `欢迎探索 RWKV v7 系列大语言模型，包含 0.1B/0.4B/1.5B/2.9B 参数版本，专为移动设备优化，加载后可完全离线运行，无需服务器通信`
  String get intro {
    return Intl.message(
      '欢迎探索 RWKV v7 系列大语言模型，包含 0.1B/0.4B/1.5B/2.9B 参数版本，专为移动设备优化，加载后可完全离线运行，无需服务器通信',
      name: 'intro',
      desc: '',
      args: [],
    );
  }

  /// `选择模型`
  String get select_a_model {
    return Intl.message('选择模型', name: 'select_a_model', desc: '', args: []);
  }

  /// `您当前正在使用 {modelName}`
  String you_are_now_using(Object modelName) {
    return Intl.message(
      '您当前正在使用 $modelName',
      name: 'you_are_now_using',
      desc: '',
      args: [modelName],
    );
  }

  /// `点击此处开始新聊天`
  String get click_here_to_start_a_new_chat {
    return Intl.message(
      '点击此处开始新聊天',
      name: 'click_here_to_start_a_new_chat',
      desc: '',
      args: [],
    );
  }

  /// `点击此处选择新模型`
  String get click_here_to_select_a_new_model {
    return Intl.message(
      '点击此处选择新模型',
      name: 'click_here_to_select_a_new_model',
      desc: '',
      args: [],
    );
  }

  /// `请确保设备内存充足，否则可能导致应用崩溃`
  String get ensure_you_have_enough_memory_to_load_the_model {
    return Intl.message(
      '请确保设备内存充足，否则可能导致应用崩溃',
      name: 'ensure_you_have_enough_memory_to_load_the_model',
      desc: '',
      args: [],
    );
  }

  /// `已用内存：{memUsed}，剩余内存：{memFree}`
  String memory_used(Object memUsed, Object memFree) {
    return Intl.message(
      '已用内存：$memUsed，剩余内存：$memFree',
      name: 'memory_used',
      desc: '',
      args: [memUsed, memFree],
    );
  }

  /// `您可以选择角色进行聊天`
  String get you_can_select_a_role_to_chat {
    return Intl.message(
      '您可以选择角色进行聊天',
      name: 'you_can_select_a_role_to_chat',
      desc: '',
      args: [],
    );
  }

  /// `新聊天`
  String get new_chat {
    return Intl.message('新聊天', name: 'new_chat', desc: '', args: []);
  }

  /// `或开始一个空白聊天`
  String get or_you_can_start_a_new_empty_chat {
    return Intl.message(
      '或开始一个空白聊天',
      name: 'or_you_can_start_a_new_empty_chat',
      desc: '',
      args: [],
    );
  }

  /// `开始新聊天`
  String get start_a_new_chat {
    return Intl.message('开始新聊天', name: 'start_a_new_chat', desc: '', args: []);
  }

  /// `现在可以开始与 RWKV 聊天了`
  String get you_can_now_start_to_chat_with_rwkv {
    return Intl.message(
      '现在可以开始与 RWKV 聊天了',
      name: 'you_can_now_start_to_chat_with_rwkv',
      desc: '',
      args: [],
    );
  }

  /// `机器人消息已编辑，现在可以发送新消息`
  String get bot_message_edited {
    return Intl.message(
      '机器人消息已编辑，现在可以发送新消息',
      name: 'bot_message_edited',
      desc: '',
      args: [],
    );
  }

  /// `下载源`
  String get download_source {
    return Intl.message('下载源', name: 'download_source', desc: '', args: []);
  }

  /// `选择任务类型`
  String get select_a_world_type {
    return Intl.message(
      '选择任务类型',
      name: 'select_a_world_type',
      desc: '',
      args: [],
    );
  }

  /// `请选择任务类型`
  String get please_select_a_world_type {
    return Intl.message(
      '请选择任务类型',
      name: 'please_select_a_world_type',
      desc: '',
      args: [],
    );
  }

  /// `加载中...`
  String get loading {
    return Intl.message('加载中...', name: 'loading', desc: '', args: []);
  }

  /// `加载{percent}%`
  String loading_progress_percent(Object percent) {
    return Intl.message(
      '加载$percent%',
      name: 'loading_progress_percent',
      desc: '',
      args: [percent],
    );
  }

  /// `取消`
  String get cancel {
    return Intl.message('取消', name: 'cancel', desc: '', args: []);
  }

  /// `会话配置`
  String get session_configuration {
    return Intl.message(
      '会话配置',
      name: 'session_configuration',
      desc: '',
      args: [],
    );
  }

  /// `应用`
  String get apply {
    return Intl.message('应用', name: 'apply', desc: '', args: []);
  }

  /// `重置`
  String get reset {
    return Intl.message('重置', name: 'reset', desc: '', args: []);
  }

  /// `自动`
  String get auto {
    return Intl.message('自动', name: 'auto', desc: '', args: []);
  }

  /// `点击上方按钮创建新会话`
  String get create_a_new_one_by_clicking_the_button_above {
    return Intl.message(
      '点击上方按钮创建新会话',
      name: 'create_a_new_one_by_clicking_the_button_above',
      desc: '',
      args: [],
    );
  }

  /// `下载速度：`
  String get speed {
    return Intl.message('下载速度：', name: 'speed', desc: '', args: []);
  }

  /// `剩余时间：`
  String get remaining {
    return Intl.message('剩余时间：', name: 'remaining', desc: '', args: []);
  }

  /// `使用中文推理`
  String get prefer_chinese {
    return Intl.message('使用中文推理', name: 'prefer_chinese', desc: '', args: []);
  }

  /// `推理模式`
  String get reasoning_enabled {
    return Intl.message('推理模式', name: 'reasoning_enabled', desc: '', args: []);
  }

  /// `请等待模型加载`
  String get please_wait_for_the_model_to_load {
    return Intl.message(
      '请等待模型加载',
      name: 'please_wait_for_the_model_to_load',
      desc: '',
      args: [],
    );
  }

  /// `请等待模型生成完成`
  String get please_wait_for_the_model_to_finish_generating {
    return Intl.message(
      '请等待模型生成完成',
      name: 'please_wait_for_the_model_to_finish_generating',
      desc: '',
      args: [],
    );
  }

  /// `推理`
  String get reason {
    return Intl.message('推理', name: 'reason', desc: '', args: []);
  }

  /// `点击选择模型`
  String get click_to_select_model {
    return Intl.message(
      '点击选择模型',
      name: 'click_to_select_model',
      desc: '',
      args: [],
    );
  }

  /// `确定要删除这个模型吗？`
  String get are_you_sure_you_want_to_delete_this_model {
    return Intl.message(
      '确定要删除这个模型吗？',
      name: 'are_you_sure_you_want_to_delete_this_model',
      desc: '',
      args: [],
    );
  }

  /// `删除`
  String get delete {
    return Intl.message('删除', name: 'delete', desc: '', args: []);
  }

  /// `使用`
  String get prefer {
    return Intl.message('使用', name: 'prefer', desc: '', args: []);
  }

  /// `中文`
  String get chinese {
    return Intl.message('中文', name: 'chinese', desc: '', args: []);
  }

  /// `思考中...`
  String get thinking {
    return Intl.message('思考中...', name: 'thinking', desc: '', args: []);
  }

  /// `思考结果`
  String get thought_result {
    return Intl.message('思考结果', name: 'thought_result', desc: '', args: []);
  }

  /// `继续`
  String get chat_resume {
    return Intl.message('继续', name: 'chat_resume', desc: '', args: []);
  }

  /// `回答已暂停。如果刚才的问题需要调整，修改原问题后重新生成会更准确。`
  String get paused_reply_edit_hint {
    return Intl.message(
      '回答已暂停。如果刚才的问题需要调整，修改原问题后重新生成会更准确。',
      name: 'paused_reply_edit_hint',
      desc: '',
      args: [],
    );
  }

  /// `修改原问题`
  String get edit_original_question {
    return Intl.message(
      '修改原问题',
      name: 'edit_original_question',
      desc: '',
      args: [],
    );
  }

  /// `实验性功能`
  String get experimental_features {
    return Intl.message(
      '实验性功能',
      name: 'experimental_features',
      desc: '',
      args: [],
    );
  }

  /// `这些功能仍在测试，体验和行为可能会调整。`
  String get experimental_features_description {
    return Intl.message(
      '这些功能仍在测试，体验和行为可能会调整。',
      name: 'experimental_features_description',
      desc: '',
      args: [],
    );
  }

  /// `暂停回答后的提问修正提示`
  String get paused_reply_guidance_feature {
    return Intl.message(
      '暂停回答后的提问修正提示',
      name: 'paused_reply_guidance_feature',
      desc: '',
      args: [],
    );
  }

  /// `回答暂停后，提示修改原问题并重新生成。`
  String get paused_reply_guidance_feature_description {
    return Intl.message(
      '回答暂停后，提示修改原问题并重新生成。',
      name: 'paused_reply_guidance_feature_description',
      desc: '',
      args: [],
    );
  }

  /// `网络错误`
  String get network_error {
    return Intl.message('网络错误', name: 'network_error', desc: '', args: []);
  }

  /// `服务器错误`
  String get server_error {
    return Intl.message('服务器错误', name: 'server_error', desc: '', args: []);
  }

  /// `发现新版本`
  String get new_version_found {
    return Intl.message('发现新版本', name: 'new_version_found', desc: '', args: []);
  }

  /// `新版本可用`
  String get new_version_available {
    return Intl.message(
      '新版本可用',
      name: 'new_version_available',
      desc: '',
      args: [],
    );
  }

  /// `发现新版本可用`
  String get found_new_version_available {
    return Intl.message(
      '发现新版本可用',
      name: 'found_new_version_available',
      desc: '',
      args: [],
    );
  }

  /// `没有最新版本信息`
  String get no_latest_version_info {
    return Intl.message(
      '没有最新版本信息',
      name: 'no_latest_version_info',
      desc: '',
      args: [],
    );
  }

  /// `暂不更新`
  String get cancel_update {
    return Intl.message('暂不更新', name: 'cancel_update', desc: '', args: []);
  }

  /// `立即更新`
  String get update_now {
    return Intl.message('立即更新', name: 'update_now', desc: '', args: []);
  }

  /// `立即下载`
  String get download_now {
    return Intl.message('立即下载', name: 'download_now', desc: '', args: []);
  }

  /// `跳过此版本`
  String get skip_this_version {
    return Intl.message('跳过此版本', name: 'skip_this_version', desc: '', args: []);
  }

  /// `最新版本`
  String get latest_version {
    return Intl.message('最新版本', name: 'latest_version', desc: '', args: []);
  }

  /// `当前版本`
  String get current_version {
    return Intl.message('当前版本', name: 'current_version', desc: '', args: []);
  }

  /// `返回聊天`
  String get back_to_chat {
    return Intl.message('返回聊天', name: 'back_to_chat', desc: '', args: []);
  }

  /// `全部删除`
  String get delete_all {
    return Intl.message('全部删除', name: 'delete_all', desc: '', args: []);
  }

  /// `下载缺失文件`
  String get download_missing {
    return Intl.message('下载缺失文件', name: 'download_missing', desc: '', args: []);
  }

  /// `探索中...`
  String get exploring {
    return Intl.message('探索中...', name: 'exploring', desc: '', args: []);
  }

  /// `我想让 RWKV 说...`
  String get i_want_rwkv_to_say {
    return Intl.message(
      '我想让 RWKV 说...',
      name: 'i_want_rwkv_to_say',
      desc: '',
      args: [],
    );
  }

  /// `声音克隆`
  String get voice_cloning {
    return Intl.message('声音克隆', name: 'voice_cloning', desc: '', args: []);
  }

  /// `预设声音`
  String get prebuilt_voices {
    return Intl.message('预设声音', name: 'prebuilt_voices', desc: '', args: []);
  }

  /// `语气词`
  String get intonations {
    return Intl.message('语气词', name: 'intonations', desc: '', args: []);
  }

  /// `跟随系统`
  String get follow_system {
    return Intl.message('跟随系统', name: 'follow_system', desc: '', args: []);
  }

  /// `字体大小跟随系统`
  String get font_size_follow_system {
    return Intl.message(
      '字体大小跟随系统',
      name: 'font_size_follow_system',
      desc: '',
      args: [],
    );
  }

  /// `应用语言`
  String get application_language {
    return Intl.message(
      '应用语言',
      name: 'application_language',
      desc: '',
      args: [],
    );
  }

  /// `请选择应用语言`
  String get please_select_application_language {
    return Intl.message(
      '请选择应用语言',
      name: 'please_select_application_language',
      desc: '',
      args: [],
    );
  }

  /// `请选择字体大小`
  String get please_select_font_size {
    return Intl.message(
      '请选择字体大小',
      name: 'please_select_font_size',
      desc: '',
      args: [],
    );
  }

  /// `字体大小`
  String get font_size {
    return Intl.message('字体大小', name: 'font_size', desc: '', args: []);
  }

  /// `消息行距`
  String get message_line_height {
    return Intl.message(
      '消息行距',
      name: 'message_line_height',
      desc: '',
      args: [],
    );
  }

  /// `使用默认行距`
  String get use_default_line_height {
    return Intl.message(
      '使用默认行距',
      name: 'use_default_line_height',
      desc: '',
      args: [],
    );
  }

  /// `默认会使用字体和渲染器本身的行高，不是固定 1.0x。这里的自定义范围是 1.0x 到 2.0x。`
  String get message_line_height_default_hint {
    return Intl.message(
      '默认会使用字体和渲染器本身的行高，不是固定 1.0x。这里的自定义范围是 1.0x 到 2.0x。',
      name: 'message_line_height_default_hint',
      desc: '',
      args: [],
    );
  }

  /// `字体设置`
  String get font_setting {
    return Intl.message('字体设置', name: 'font_setting', desc: '', args: []);
  }

  /// `UI 字体设置`
  String get ui_font_setting {
    return Intl.message('UI 字体设置', name: 'ui_font_setting', desc: '', args: []);
  }

  /// `等宽字体设置`
  String get monospace_font_setting {
    return Intl.message(
      '等宽字体设置',
      name: 'monospace_font_setting',
      desc: '',
      args: [],
    );
  }

  /// `默认`
  String get default_font {
    return Intl.message('默认', name: 'default_font', desc: '', args: []);
  }

  /// `恢复默认`
  String get restore_default {
    return Intl.message('恢复默认', name: 'restore_default', desc: '', args: []);
  }

  /// `非常小 (80%)`
  String get very_small {
    return Intl.message('非常小 (80%)', name: 'very_small', desc: '', args: []);
  }

  /// `小 (90%)`
  String get small {
    return Intl.message('小 (90%)', name: 'small', desc: '', args: []);
  }

  /// `默认 (100%)`
  String get font_size_default {
    return Intl.message(
      '默认 (100%)',
      name: 'font_size_default',
      desc: '',
      args: [],
    );
  }

  /// `中 (110%)`
  String get medium {
    return Intl.message('中 (110%)', name: 'medium', desc: '', args: []);
  }

  /// `大 (120%)`
  String get large {
    return Intl.message('大 (120%)', name: 'large', desc: '', args: []);
  }

  /// `特大 (130%)`
  String get extra_large {
    return Intl.message('特大 (130%)', name: 'extra_large', desc: '', args: []);
  }

  /// `超大 (140%)`
  String get ultra_large {
    return Intl.message('超大 (140%)', name: 'ultra_large', desc: '', args: []);
  }

  /// `开源许可证`
  String get license {
    return Intl.message('开源许可证', name: 'license', desc: '', args: []);
  }

  /// `应用设置`
  String get application_settings {
    return Intl.message(
      '应用设置',
      name: 'application_settings',
      desc: '',
      args: [],
    );
  }

  /// `加入社区`
  String get join_the_community {
    return Intl.message('加入社区', name: 'join_the_community', desc: '', args: []);
  }

  /// `关于`
  String get about {
    return Intl.message('关于', name: 'about', desc: '', args: []);
  }

  /// `使用`
  String get imitate_target {
    return Intl.message('使用', name: 'imitate_target', desc: '', args: []);
  }

  /// `你好，这个问题我暂时无法回答，让我们换个话题再聊聊吧。`
  String get filter {
    return Intl.message(
      '你好，这个问题我暂时无法回答，让我们换个话题再聊聊吧。',
      name: 'filter',
      desc: '',
      args: [],
    );
  }

  /// `游戏结束！`
  String get game_over {
    return Intl.message('游戏结束！', name: 'game_over', desc: '', args: []);
  }

  /// `黑方获胜！`
  String get black_wins {
    return Intl.message('黑方获胜！', name: 'black_wins', desc: '', args: []);
  }

  /// `白方获胜！`
  String get white_wins {
    return Intl.message('白方获胜！', name: 'white_wins', desc: '', args: []);
  }

  /// `平局！`
  String get draw {
    return Intl.message('平局！', name: 'draw', desc: '', args: []);
  }

  /// `黑方得分`
  String get black_score {
    return Intl.message('黑方得分', name: 'black_score', desc: '', args: []);
  }

  /// `白方得分`
  String get white_score {
    return Intl.message('白方得分', name: 'white_score', desc: '', args: []);
  }

  /// `搜索深度`
  String get search_depth {
    return Intl.message('搜索深度', name: 'search_depth', desc: '', args: []);
  }

  /// `搜索宽度`
  String get search_breadth {
    return Intl.message('搜索宽度', name: 'search_breadth', desc: '', args: []);
  }

  /// `白方`
  String get white {
    return Intl.message('白方', name: 'white', desc: '', args: []);
  }

  /// `黑方`
  String get black {
    return Intl.message('黑方', name: 'black', desc: '', args: []);
  }

  /// `人类`
  String get human {
    return Intl.message('人类', name: 'human', desc: '', args: []);
  }

  /// `玩家`
  String get players {
    return Intl.message('玩家', name: 'players', desc: '', args: []);
  }

  /// `模型设置`
  String get model_settings {
    return Intl.message('模型设置', name: 'model_settings', desc: '', args: []);
  }

  /// `当搜索深度和宽度都大于 2 时，将激活上下文搜索`
  String
  get in_context_search_will_be_activated_when_both_breadth_and_depth_are_greater_than_2 {
    return Intl.message(
      '当搜索深度和宽度都大于 2 时，将激活上下文搜索',
      name:
          'in_context_search_will_be_activated_when_both_breadth_and_depth_are_greater_than_2',
      desc: '',
      args: [],
    );
  }

  /// `新游戏`
  String get new_game {
    return Intl.message('新游戏', name: 'new_game', desc: '', args: []);
  }

  /// `RWKV`
  String get rwkv {
    return Intl.message('RWKV', name: 'rwkv', desc: '', args: []);
  }

  /// `预填充`
  String get prefill {
    return Intl.message('预填充', name: 'prefill', desc: '', args: []);
  }

  /// `预填充进度 {percent}`
  String prefill_progress_percent(Object percent) {
    return Intl.message(
      '预填充进度 $percent',
      name: 'prefill_progress_percent',
      desc: '',
      args: [percent],
    );
  }

  /// `解码`
  String get decode {
    return Intl.message('解码', name: 'decode', desc: '', args: []);
  }

  /// `单条消息 Token 数量`
  String get message_token_count {
    return Intl.message(
      '单条消息 Token 数量',
      name: 'message_token_count',
      desc: '',
      args: [],
    );
  }

  /// `当前对话 Token 数量`
  String get conversation_token_count {
    return Intl.message(
      '当前对话 Token 数量',
      name: 'conversation_token_count',
      desc: '',
      args: [],
    );
  }

  /// `建议开启新对话`
  String get conversation_token_limit_hint_short {
    return Intl.message(
      '建议开启新对话',
      name: 'conversation_token_limit_hint_short',
      desc: '',
      args: [],
    );
  }

  /// `当前对话已超过 8,000 tokens，建议开启新对话`
  String get conversation_token_limit_recommend_new_chat {
    return Intl.message(
      '当前对话已超过 8,000 tokens，建议开启新对话',
      name: 'conversation_token_limit_recommend_new_chat',
      desc: '',
      args: [],
    );
  }

  /// `预填充速度（tokens 每秒）`
  String get prefill_speed_tokens_per_second {
    return Intl.message(
      '预填充速度（tokens 每秒）',
      name: 'prefill_speed_tokens_per_second',
      desc: '',
      args: [],
    );
  }

  /// `解码速度（tokens 每秒）`
  String get decode_speed_tokens_per_second {
    return Intl.message(
      '解码速度（tokens 每秒）',
      name: 'decode_speed_tokens_per_second',
      desc: '',
      args: [],
    );
  }

  /// `当前回合`
  String get current_turn {
    return Intl.message('当前回合', name: 'current_turn', desc: '', args: []);
  }

  /// `开始对局`
  String get start_a_new_game {
    return Intl.message('开始对局', name: 'start_a_new_game', desc: '', args: []);
  }

  /// `请等待模型生成`
  String get please_wait_for_the_model_to_generate {
    return Intl.message(
      '请等待模型生成',
      name: 'please_wait_for_the_model_to_generate',
      desc: '',
      args: [],
    );
  }

  /// `取消下载`
  String get cancel_download {
    return Intl.message('取消下载', name: 'cancel_download', desc: '', args: []);
  }

  /// `继续下载`
  String get continue_download {
    return Intl.message('继续下载', name: 'continue_download', desc: '', args: []);
  }

  /// `生成`
  String get generate {
    return Intl.message('生成', name: 'generate', desc: '', args: []);
  }

  /// `推理中`
  String get inference_is_running {
    return Intl.message(
      '推理中',
      name: 'inference_is_running',
      desc: '',
      args: [],
    );
  }

  /// `请等待推理完成`
  String get please_wait_for_it_to_finish {
    return Intl.message(
      '请等待推理完成',
      name: 'please_wait_for_it_to_finish',
      desc: '',
      args: [],
    );
  }

  /// `😎 看我表演！`
  String get just_watch_me {
    return Intl.message('😎 看我表演！', name: 'just_watch_me', desc: '', args: []);
  }

  /// `这是世界上最难的数独`
  String get this_is_the_hardest_sudoku_in_the_world {
    return Intl.message(
      '这是世界上最难的数独',
      name: 'this_is_the_hardest_sudoku_in_the_world',
      desc: '',
      args: [],
    );
  }

  /// `轮到你了~`
  String get its_your_turn {
    return Intl.message('轮到你了~', name: 'its_your_turn', desc: '', args: []);
  }

  /// `生成世界上最难的数独`
  String get generate_hardest_sudoku_in_the_world {
    return Intl.message(
      '生成世界上最难的数独',
      name: 'generate_hardest_sudoku_in_the_world',
      desc: '',
      args: [],
    );
  }

  /// `开始推理`
  String get start_to_inference {
    return Intl.message('开始推理', name: 'start_to_inference', desc: '', args: []);
  }

  /// `没有数独`
  String get no_puzzle {
    return Intl.message('没有数独', name: 'no_puzzle', desc: '', args: []);
  }

  /// `隐藏思维链堆栈`
  String get hide_stack {
    return Intl.message('隐藏思维链堆栈', name: 'hide_stack', desc: '', args: []);
  }

  /// `显示思维链堆栈`
  String get show_stack {
    return Intl.message('显示思维链堆栈', name: 'show_stack', desc: '', args: []);
  }

  /// `清除`
  String get clear {
    return Intl.message('清除', name: 'clear', desc: '', args: []);
  }

  /// `设置网格值`
  String get set_the_value_of_grid {
    return Intl.message(
      '设置网格值',
      name: 'set_the_value_of_grid',
      desc: '',
      args: [],
    );
  }

  /// `请输入一个数字。0 表示空。`
  String get please_enter_a_number_0_means_empty {
    return Intl.message(
      '请输入一个数字。0 表示空。',
      name: 'please_enter_a_number_0_means_empty',
      desc: '',
      args: [],
    );
  }

  /// `无效值`
  String get invalid_value {
    return Intl.message('无效值', name: 'invalid_value', desc: '', args: []);
  }

  /// `值必须在 0 和 9 之间`
  String get value_must_be_between_0_and_9 {
    return Intl.message(
      '值必须在 0 和 9 之间',
      name: 'value_must_be_between_0_and_9',
      desc: '',
      args: [],
    );
  }

  /// `无效数独`
  String get invalid_puzzle {
    return Intl.message('无效数独', name: 'invalid_puzzle', desc: '', args: []);
  }

  /// `数独无效`
  String get the_puzzle_is_not_valid {
    return Intl.message(
      '数独无效',
      name: 'the_puzzle_is_not_valid',
      desc: '',
      args: [],
    );
  }

  /// `难度`
  String get difficulty {
    return Intl.message('难度', name: 'difficulty', desc: '', args: []);
  }

  /// `无法生成`
  String get can_not_generate {
    return Intl.message('无法生成', name: 'can_not_generate', desc: '', args: []);
  }

  /// `难度必须大于 0`
  String get difficulty_must_be_greater_than_0 {
    return Intl.message(
      '难度必须大于 0',
      name: 'difficulty_must_be_greater_than_0',
      desc: '',
      args: [],
    );
  }

  /// `生成随机数独`
  String get generate_random_sudoku_puzzle {
    return Intl.message(
      '生成随机数独',
      name: 'generate_random_sudoku_puzzle',
      desc: '',
      args: [],
    );
  }

  /// `请选择难度`
  String get please_select_the_difficulty {
    return Intl.message(
      '请选择难度',
      name: 'please_select_the_difficulty',
      desc: '',
      args: [],
    );
  }

  /// `难度必须小于 81`
  String get difficulty_must_be_less_than_81 {
    return Intl.message(
      '难度必须小于 81',
      name: 'difficulty_must_be_less_than_81',
      desc: '',
      args: [],
    );
  }

  /// `数字`
  String get number {
    return Intl.message('数字', name: 'number', desc: '', args: []);
  }

  /// `确定`
  String get ok {
    return Intl.message('确定', name: 'ok', desc: '', args: []);
  }

  /// `根据: `
  String get according_to_the_following_audio_file {
    return Intl.message(
      '根据: ',
      name: 'according_to_the_following_audio_file',
      desc: '',
      args: [],
    );
  }

  /// `QQ 群 1`
  String get qq_group_1 {
    return Intl.message('QQ 群 1', name: 'qq_group_1', desc: '', args: []);
  }

  /// `QQ 群 2`
  String get qq_group_2 {
    return Intl.message('QQ 群 2', name: 'qq_group_2', desc: '', args: []);
  }

  /// `Discord`
  String get discord {
    return Intl.message('Discord', name: 'discord', desc: '', args: []);
  }

  /// `Twitter`
  String get twitter {
    return Intl.message('Twitter', name: 'twitter', desc: '', args: []);
  }

  /// `应用内测群`
  String get application_internal_test_group {
    return Intl.message(
      '应用内测群',
      name: 'application_internal_test_group',
      desc: '',
      args: [],
    );
  }

  /// `技术研发群`
  String get technical_research_group {
    return Intl.message(
      '技术研发群',
      name: 'technical_research_group',
      desc: '',
      args: [],
    );
  }

  /// `加入我们的 Discord 服务器`
  String get join_our_discord_server {
    return Intl.message(
      '加入我们的 Discord 服务器',
      name: 'join_our_discord_server',
      desc: '',
      args: [],
    );
  }

  /// `在 Twitter 上关注我们`
  String get follow_us_on_twitter {
    return Intl.message(
      '在 Twitter 上关注我们',
      name: 'follow_us_on_twitter',
      desc: '',
      args: [],
    );
  }

  /// `请先加载模型`
  String get please_load_model_first {
    return Intl.message(
      '请先加载模型',
      name: 'please_load_model_first',
      desc: '',
      args: [],
    );
  }

  /// `🎉 推理完成`
  String get inference_is_done {
    return Intl.message(
      '🎉 推理完成',
      name: 'inference_is_done',
      desc: '',
      args: [],
    );
  }

  /// `请检查结果`
  String get please_check_the_result {
    return Intl.message(
      '请检查结果',
      name: 'please_check_the_result',
      desc: '',
      args: [],
    );
  }

  /// `生成中...`
  String get generating {
    return Intl.message('生成中...', name: 'generating', desc: '', args: []);
  }

  /// `全部完成`
  String get all_done {
    return Intl.message('全部完成', name: 'all_done', desc: '', args: []);
  }

  /// `正在播放部分已生成的语音`
  String get playing_partial_generated_audio {
    return Intl.message(
      '正在播放部分已生成的语音',
      name: 'playing_partial_generated_audio',
      desc: '',
      args: [],
    );
  }

  /// `无子可下`
  String get no_cell_available {
    return Intl.message('无子可下', name: 'no_cell_available', desc: '', args: []);
  }

  /// `落子权转移`
  String get turn_transfer {
    return Intl.message('落子权转移', name: 'turn_transfer', desc: '', args: []);
  }

  /// `继续使用较小模型`
  String get continue_using_smaller_model {
    return Intl.message(
      '继续使用较小模型',
      name: 'continue_using_smaller_model',
      desc: '',
      args: [],
    );
  }

  /// `重新选择模型`
  String get reselect_model {
    return Intl.message('重新选择模型', name: 'reselect_model', desc: '', args: []);
  }

  /// `推荐至少选择 1.5B 模型，效果更好`
  String get size_recommendation {
    return Intl.message(
      '推荐至少选择 1.5B 模型，效果更好',
      name: 'size_recommendation',
      desc: '',
      args: [],
    );
  }

  /// `您可以录制您的声音，然后让 RWKV 模仿它。`
  String get you_can_record_your_voice_and_let_rwkv_to_copy_it {
    return Intl.message(
      '您可以录制您的声音，然后让 RWKV 模仿它。',
      name: 'you_can_record_your_voice_and_let_rwkv_to_copy_it',
      desc: '',
      args: [],
    );
  }

  /// `或者选择一个 wav 文件，让 RWKV 模仿它。`
  String get or_select_a_wav_file_to_let_rwkv_to_copy_it {
    return Intl.message(
      '或者选择一个 wav 文件，让 RWKV 模仿它。',
      name: 'or_select_a_wav_file_to_let_rwkv_to_copy_it',
      desc: '',
      args: [],
    );
  }

  /// `按住录音，松开发送`
  String get hold_to_record_release_to_send {
    return Intl.message(
      '按住录音，松开发送',
      name: 'hold_to_record_release_to_send',
      desc: '',
      args: [],
    );
  }

  /// `正在录音...`
  String get recording_your_voice {
    return Intl.message(
      '正在录音...',
      name: 'recording_your_voice',
      desc: '',
      args: [],
    );
  }

  /// `录音完成`
  String get finish_recording {
    return Intl.message('录音完成', name: 'finish_recording', desc: '', args: []);
  }

  /// `请授予使用麦克风的权限`
  String get please_grant_permission_to_use_microphone {
    return Intl.message(
      '请授予使用麦克风的权限',
      name: 'please_grant_permission_to_use_microphone',
      desc: '',
      args: [],
    );
  }

  /// `您的声音太短，请长按按钮更久以获取您的声音。`
  String get your_voice_is_too_short {
    return Intl.message(
      '您的声音太短，请长按按钮更久以获取您的声音。',
      name: 'your_voice_is_too_short',
      desc: '',
      args: [],
    );
  }

  /// `我的声音`
  String get my_voice {
    return Intl.message('我的声音', name: 'my_voice', desc: '', args: []);
  }

  /// `下载全部`
  String get download_all {
    return Intl.message('下载全部', name: 'download_all', desc: '', args: []);
  }

  /// `开始新聊天`
  String get new_chat_started {
    return Intl.message('开始新聊天', name: 'new_chat_started', desc: '', args: []);
  }

  /// `模仿 {flag} {nameCN}({nameEN}) 的声音`
  String imitate(Object flag, Object nameCN, Object nameEN) {
    return Intl.message(
      '模仿 $flag $nameCN($nameEN) 的声音',
      name: 'imitate',
      desc: '',
      args: [flag, nameCN, nameEN],
    );
  }

  /// `模仿 {fileName}`
  String imitate_fle(Object fileName) {
    return Intl.message(
      '模仿 $fileName',
      name: 'imitate_fle',
      desc: '',
      args: [fileName],
    );
  }

  /// `选择图片`
  String get select_image {
    return Intl.message('选择图片', name: 'select_image', desc: '', args: []);
  }

  /// `从相册选择`
  String get select_from_library {
    return Intl.message(
      '从相册选择',
      name: 'select_from_library',
      desc: '',
      args: [],
    );
  }

  /// `选择图片文件`
  String get select_from_file {
    return Intl.message('选择图片文件', name: 'select_from_file', desc: '', args: []);
  }

  /// `拍照`
  String get take_photo {
    return Intl.message('拍照', name: 'take_photo', desc: '', args: []);
  }

  /// `正在处理图片...`
  String get processing_image {
    return Intl.message(
      '正在处理图片...',
      name: 'processing_image',
      desc: '',
      args: [],
    );
  }

  /// `请从以下选项中选择一个图片`
  String get please_select_an_image_from_the_following_options {
    return Intl.message(
      '请从以下选项中选择一个图片',
      name: 'please_select_an_image_from_the_following_options',
      desc: '',
      args: [],
    );
  }

  /// `点击加载图片`
  String get click_to_load_image {
    return Intl.message(
      '点击加载图片',
      name: 'click_to_load_image',
      desc: '',
      args: [],
    );
  }

  /// `然后您就可以开始与 RWKV 对话了`
  String get then_you_can_start_to_chat_with_rwkv {
    return Intl.message(
      '然后您就可以开始与 RWKV 对话了',
      name: 'then_you_can_start_to_chat_with_rwkv',
      desc: '',
      args: [],
    );
  }

  /// `选择图片`
  String get select_new_image {
    return Intl.message('选择图片', name: 'select_new_image', desc: '', args: []);
  }

  /// `存储权限未授予`
  String get storage_permission_not_granted {
    return Intl.message(
      '存储权限未授予',
      name: 'storage_permission_not_granted',
      desc: '',
      args: [],
    );
  }

  /// `自动 dump 已开启`
  String get dump_started {
    return Intl.message(
      '自动 dump 已开启',
      name: 'dump_started',
      desc: '',
      args: [],
    );
  }

  /// `自动 dump 已关闭`
  String get dump_stopped {
    return Intl.message(
      '自动 dump 已关闭',
      name: 'dump_stopped',
      desc: '',
      args: [],
    );
  }

  /// `自动 Dump 消息记录`
  String get dump_see_files {
    return Intl.message(
      '自动 Dump 消息记录',
      name: 'dump_see_files',
      desc: '',
      args: [],
    );
  }

  /// `协助我们改进算法`
  String get dump_see_files_subtitle {
    return Intl.message(
      '协助我们改进算法',
      name: 'dump_see_files_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `消息记录会存储在该文件夹下\n {path}`
  String dump_see_files_alert_message(Object path) {
    return Intl.message(
      '消息记录会存储在该文件夹下\n $path',
      name: 'dump_see_files_alert_message',
      desc: '',
      args: [path],
    );
  }

  /// `全部`
  String get all {
    return Intl.message('全部', name: 'all', desc: '', args: []);
  }

  /// `全部提示词`
  String get all_prompt {
    return Intl.message('全部提示词', name: 'all_prompt', desc: '', args: []);
  }

  /// `无数据`
  String get no_data {
    return Intl.message('无数据', name: 'no_data', desc: '', args: []);
  }

  /// `分享聊天`
  String get share_chat {
    return Intl.message('分享聊天', name: 'share_chat', desc: '', args: []);
  }

  /// `快思考`
  String get quick_thinking {
    return Intl.message('快思考', name: 'quick_thinking', desc: '', args: []);
  }

  /// `快思考已经开启`
  String get quick_thinking_enabled {
    return Intl.message(
      '快思考已经开启',
      name: 'quick_thinking_enabled',
      desc: '',
      args: [],
    );
  }

  /// `从浏览器下载`
  String get download_from_browser {
    return Intl.message(
      '从浏览器下载',
      name: 'download_from_browser',
      desc: '',
      args: [],
    );
  }

  /// `下载中`
  String get downloading {
    return Intl.message('下载中', name: 'downloading', desc: '', args: []);
  }

  /// `下载服务器(请试试哪个快)`
  String get download_server_ {
    return Intl.message(
      '下载服务器(请试试哪个快)',
      name: 'download_server_',
      desc: '',
      args: [],
    );
  }

  /// `(境外)`
  String get overseas {
    return Intl.message('(境外)', name: 'overseas', desc: '', args: []);
  }

  /// `已选 %d 条消息`
  String get x_message_selected {
    return Intl.message(
      '已选 %d 条消息',
      name: 'x_message_selected',
      desc: '',
      args: [],
    );
  }

  /// `外观`
  String get appearance {
    return Intl.message('外观', name: 'appearance', desc: '', args: []);
  }

  /// `显示设置`
  String get display {
    return Intl.message('显示设置', name: 'display', desc: '', args: []);
  }

  /// `外观模式`
  String get appearance_mode {
    return Intl.message('外观模式', name: 'appearance_mode', desc: '', args: []);
  }

  /// `深色模式`
  String get dark_mode {
    return Intl.message('深色模式', name: 'dark_mode', desc: '', args: []);
  }

  /// `强制使用深色模式`
  String get force_dark_mode {
    return Intl.message(
      '强制使用深色模式',
      name: 'force_dark_mode',
      desc: '',
      args: [],
    );
  }

  /// `浅色模式`
  String get light_mode {
    return Intl.message('浅色模式', name: 'light_mode', desc: '', args: []);
  }

  /// `跟随系统`
  String get system_mode {
    return Intl.message('跟随系统', name: 'system_mode', desc: '', args: []);
  }

  /// `色彩模式跟随系统`
  String get color_theme_follow_system {
    return Intl.message(
      '色彩模式跟随系统',
      name: 'color_theme_follow_system',
      desc: '',
      args: [],
    );
  }

  /// `屏幕旋转`
  String get screen_rotation {
    return Intl.message('屏幕旋转', name: 'screen_rotation', desc: '', args: []);
  }

  /// `允许竖屏和横屏布局`
  String get screen_rotation_subtitle {
    return Intl.message(
      '允许竖屏和横屏布局',
      name: 'screen_rotation_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `屏幕方向`
  String get screen_orientation {
    return Intl.message('屏幕方向', name: 'screen_orientation', desc: '', args: []);
  }

  /// `深色模式主题`
  String get dark_mode_theme {
    return Intl.message('深色模式主题', name: 'dark_mode_theme', desc: '', args: []);
  }

  /// `深色`
  String get theme_dim {
    return Intl.message('深色', name: 'theme_dim', desc: '', args: []);
  }

  /// `黑色`
  String get theme_lights_out {
    return Intl.message('黑色', name: 'theme_lights_out', desc: '', args: []);
  }

  /// `思考标签`
  String get thinking_tag_rendering {
    return Intl.message(
      '思考标签',
      name: 'thinking_tag_rendering',
      desc: '',
      args: [],
    );
  }

  /// `压缩展示思考过程`
  String get thinking_tag_preview {
    return Intl.message(
      '压缩展示思考过程',
      name: 'thinking_tag_preview',
      desc: '',
      args: [],
    );
  }

  /// `用 5 行预览框展示思考内容，可展开查看全部`
  String get thinking_tag_preview_subtitle {
    return Intl.message(
      '用 5 行预览框展示思考内容，可展开查看全部',
      name: 'thinking_tag_preview_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `浅色`
  String get theme_light {
    return Intl.message('浅色', name: 'theme_light', desc: '', args: []);
  }

  /// `本地模型`
  String get model_picker_local {
    return Intl.message('本地模型', name: 'model_picker_local', desc: '', args: []);
  }

  /// `预量化模型`
  String get model_picker_prebuilt {
    return Intl.message(
      '预量化模型',
      name: 'model_picker_prebuilt',
      desc: '',
      args: [],
    );
  }

  /// `创作与探索`
  String get workspace_create {
    return Intl.message('创作与探索', name: 'workspace_create', desc: '', args: []);
  }

  /// `数据与存储`
  String get workspace_data {
    return Intl.message('数据与存储', name: 'workspace_data', desc: '', args: []);
  }

  /// `实用工具`
  String get workspace_tools {
    return Intl.message('实用工具', name: 'workspace_tools', desc: '', args: []);
  }

  /// `主题`
  String get theme_styles {
    return Intl.message('主题', name: 'theme_styles', desc: '', args: []);
  }

  /// `经典`
  String get theme_classic {
    return Intl.message('经典', name: 'theme_classic', desc: '', args: []);
  }

  /// `为整个应用选择一种风格。浅色或深色可在显示设置中切换。`
  String get theme_styles_hint {
    return Intl.message(
      '为整个应用选择一种风格。浅色或深色可在显示设置中切换。',
      name: 'theme_styles_hint',
      desc: '',
      args: [],
    );
  }

  /// `纸白`
  String get theme_paper {
    return Intl.message('纸白', name: 'theme_paper', desc: '', args: []);
  }

  /// `冰川`
  String get theme_glacier {
    return Intl.message('冰川', name: 'theme_glacier', desc: '', args: []);
  }

  /// `午夜蓝`
  String get theme_midnight {
    return Intl.message('午夜蓝', name: 'theme_midnight', desc: '', args: []);
  }

  /// `松林`
  String get theme_forest {
    return Intl.message('松林', name: 'theme_forest', desc: '', args: []);
  }

  /// `无法保存主题，请重新选择。`
  String get theme_save_failed {
    return Intl.message(
      '无法保存主题，请重新选择。',
      name: 'theme_save_failed',
      desc: '',
      args: [],
    );
  }

  /// `懒`
  String get lazy {
    return Intl.message('懒', name: 'lazy', desc: '', args: []);
  }

  /// `入门`
  String get sudoku_easy {
    return Intl.message('入门', name: 'sudoku_easy', desc: '', args: []);
  }

  /// `普通`
  String get sudoku_medium {
    return Intl.message('普通', name: 'sudoku_medium', desc: '', args: []);
  }

  /// `专家`
  String get sudoku_hard {
    return Intl.message('专家', name: 'sudoku_hard', desc: '', args: []);
  }

  /// `自定义难度`
  String get custom_difficulty {
    return Intl.message('自定义难度', name: 'custom_difficulty', desc: '', args: []);
  }

  /// `请输入难度`
  String get please_enter_the_difficulty {
    return Intl.message(
      '请输入难度',
      name: 'please_enter_the_difficulty',
      desc: '',
      args: [],
    );
  }

  /// `分享`
  String get share {
    return Intl.message('分享', name: 'share', desc: '', args: []);
  }

  /// `保存`
  String get save {
    return Intl.message('保存', name: 'save', desc: '', args: []);
  }

  /// `确认`
  String get confirm {
    return Intl.message('确认', name: 'confirm', desc: '', args: []);
  }

  /// `扫描二维码`
  String get scan_qrcode {
    return Intl.message('扫描二维码', name: 'scan_qrcode', desc: '', args: []);
  }

  /// `下载App`
  String get download_app {
    return Intl.message('下载App', name: 'download_app', desc: '', args: []);
  }

  /// `完`
  String get end {
    return Intl.message('完', name: 'end', desc: '', args: []);
  }

  /// `来自模型: %s`
  String get from_model {
    return Intl.message('来自模型: %s', name: 'from_model', desc: '', args: []);
  }

  /// `探索RWKV`
  String get explore_rwkv {
    return Intl.message('探索RWKV', name: 'explore_rwkv', desc: '', args: []);
  }

  /// `续写模式`
  String get completion_mode {
    return Intl.message('续写模式', name: 'completion_mode', desc: '', args: []);
  }

  /// `对话模式`
  String get chat_mode {
    return Intl.message('对话模式', name: 'chat_mode', desc: '', args: []);
  }

  /// `提示词`
  String get prompt {
    return Intl.message('提示词', name: 'prompt', desc: '', args: []);
  }

  /// `输出`
  String get output {
    return Intl.message('输出', name: 'output', desc: '', args: []);
  }

  /// `模型输出: {text}`
  String model_output(Object text) {
    return Intl.message(
      '模型输出: $text',
      name: 'model_output',
      desc: '',
      args: [text],
    );
  }

  /// `提交`
  String get submit {
    return Intl.message('提交', name: 'submit', desc: '', args: []);
  }

  /// `重新生成`
  String get regenerate {
    return Intl.message('重新生成', name: 'regenerate', desc: '', args: []);
  }

  /// `恢复`
  String get resume {
    return Intl.message('恢复', name: 'resume', desc: '', args: []);
  }

  /// `停止`
  String get stop {
    return Intl.message('停止', name: 'stop', desc: '', args: []);
  }

  /// `暂停`
  String get pause {
    return Intl.message('暂停', name: 'pause', desc: '', args: []);
  }

  /// `更多`
  String get more {
    return Intl.message('更多', name: 'more', desc: '', args: []);
  }

  /// `推荐至少选择1.5B模型，更大的2.9B模型更好`
  String get str_model_selection_dialog_hint {
    return Intl.message(
      '推荐至少选择1.5B模型，更大的2.9B模型更好',
      name: 'str_model_selection_dialog_hint',
      desc: '',
      args: [],
    );
  }

  /// `推荐选择上方 NPU 模型`
  String get npu_recommendation_divider {
    return Intl.message(
      '推荐选择上方 NPU 模型',
      name: 'npu_recommendation_divider',
      desc: '',
      args: [],
    );
  }

  /// `设置`
  String get settings {
    return Intl.message('设置', name: 'settings', desc: '', args: []);
  }

  /// `聊天记录`
  String get chat_history {
    return Intl.message('聊天记录', name: 'chat_history', desc: '', args: []);
  }

  /// `源代码`
  String get source_code {
    return Intl.message('源代码', name: 'source_code', desc: '', args: []);
  }

  /// `搜索`
  String get search {
    return Intl.message('搜索', name: 'search', desc: '', args: []);
  }

  /// `搜索来源`
  String get reference_source {
    return Intl.message('搜索来源', name: 'reference_source', desc: '', args: []);
  }

  /// `正在分析搜索结果`
  String get analysing_result {
    return Intl.message(
      '正在分析搜索结果',
      name: 'analysing_result',
      desc: '',
      args: [],
    );
  }

  /// `%d 个来源`
  String get x_pages_found {
    return Intl.message('%d 个来源', name: 'x_pages_found', desc: '', args: []);
  }

  /// `关闭`
  String get off {
    return Intl.message('关闭', name: 'off', desc: '', args: []);
  }

  /// `联网搜索`
  String get web_search {
    return Intl.message('联网搜索', name: 'web_search', desc: '', args: []);
  }

  /// `下载失败`
  String get download_failed {
    return Intl.message('下载失败', name: 'download_failed', desc: '', args: []);
  }

  /// `允许后台下载`
  String get allow_background_downloads {
    return Intl.message(
      '允许后台下载',
      name: 'allow_background_downloads',
      desc: '',
      args: [],
    );
  }

  /// `请关闭电池优化已允许后台下载，否则切换到其他应用时下载可能会被暂停`
  String get str_please_disable_battery_opt_ {
    return Intl.message(
      '请关闭电池优化已允许后台下载，否则切换到其他应用时下载可能会被暂停',
      name: 'str_please_disable_battery_opt_',
      desc: '',
      args: [],
    );
  }

  /// `去设置`
  String get go_to_settings {
    return Intl.message('去设置', name: 'go_to_settings', desc: '', args: []);
  }

  /// `不再询问`
  String get dont_ask_again {
    return Intl.message('不再询问', name: 'dont_ask_again', desc: '', args: []);
  }

  /// `搜索中...`
  String get searching {
    return Intl.message('搜索中...', name: 'searching', desc: '', args: []);
  }

  /// `搜索失败`
  String get search_failed {
    return Intl.message('搜索失败', name: 'search_failed', desc: '', args: []);
  }

  /// `欢迎探索 RWKV Chat`
  String get welcome_to_rwkv_chat {
    return Intl.message(
      '欢迎探索 RWKV Chat',
      name: 'welcome_to_rwkv_chat',
      desc: '',
      args: [],
    );
  }

  /// `开始对话`
  String get chat {
    return Intl.message('开始对话', name: 'chat', desc: '', args: []);
  }

  /// `Neko`
  String get neko {
    return Intl.message('Neko', name: 'neko', desc: '', args: []);
  }

  /// `续写模式`
  String get completion {
    return Intl.message('续写模式', name: 'completion', desc: '', args: []);
  }

  /// `与 RWKV 模型对话`
  String get chat_with_rwkv_model {
    return Intl.message(
      '与 RWKV 模型对话',
      name: 'chat_with_rwkv_model',
      desc: '',
      args: [],
    );
  }

  /// `文本补全模式`
  String get text_completion_mode {
    return Intl.message(
      '文本补全模式',
      name: 'text_completion_mode',
      desc: '',
      args: [],
    );
  }

  /// `主页`
  String get home {
    return Intl.message('主页', name: 'home', desc: '', args: []);
  }

  /// `会话`
  String get conversations {
    return Intl.message('会话', name: 'conversations', desc: '', args: []);
  }

  /// `Hello, 请随意 \n向我提问...`
  String get hello_ask_me_anything {
    return Intl.message(
      'Hello, 请随意 \n向我提问...',
      name: 'hello_ask_me_anything',
      desc: '',
      args: [],
    );
  }

  /// `目前还没有对话`
  String get no_conversation_yet {
    return Intl.message(
      '目前还没有对话',
      name: 'no_conversation_yet',
      desc: '',
      args: [],
    );
  }

  /// `Nyan~~,Nyan~~`
  String get nyan_nyan {
    return Intl.message('Nyan~~,Nyan~~', name: 'nyan_nyan', desc: '', args: []);
  }

  /// `随意向我提问...`
  String get ask_me_anything {
    return Intl.message(
      '随意向我提问...',
      name: 'ask_me_anything',
      desc: '',
      args: [],
    );
  }

  /// `应用模式`
  String get application_mode {
    return Intl.message('应用模式', name: 'application_mode', desc: '', args: []);
  }

  /// `请根据你对 AI 和 LLM 的了解程度选择应用模式.`
  String get str_please_select_app_mode_ {
    return Intl.message(
      '请根据你对 AI 和 LLM 的了解程度选择应用模式.',
      name: 'str_please_select_app_mode_',
      desc: '',
      args: [],
    );
  }

  /// `新手模式`
  String get beginner {
    return Intl.message('新手模式', name: 'beginner', desc: '', args: []);
  }

  /// `高级模式`
  String get power_user {
    return Intl.message('高级模式', name: 'power_user', desc: '', args: []);
  }

  /// `专家模式`
  String get expert {
    return Intl.message('专家模式', name: 'expert', desc: '', args: []);
  }

  /// `更多问题`
  String get more_questions {
    return Intl.message('更多问题', name: 'more_questions', desc: '', args: []);
  }

  /// `模型加载中...`
  String get model_loading {
    return Intl.message('模型加载中...', name: 'model_loading', desc: '', args: []);
  }

  /// `暂时还没有任何对话`
  String get no_conversations_yet {
    return Intl.message(
      '暂时还没有任何对话',
      name: 'no_conversations_yet',
      desc: '',
      args: [],
    );
  }

  /// `开始新对话`
  String get new_conversation {
    return Intl.message('开始新对话', name: 'new_conversation', desc: '', args: []);
  }

  /// `高级设置`
  String get advance_settings {
    return Intl.message('高级设置', name: 'advance_settings', desc: '', args: []);
  }

  /// `Prompt 模板`
  String get prompt_template {
    return Intl.message(
      'Prompt 模板',
      name: 'prompt_template',
      desc: '',
      args: [],
    );
  }

  /// `系统提示词`
  String get system_prompt {
    return Intl.message('系统提示词', name: 'system_prompt', desc: '', args: []);
  }

  /// `联网搜索模板`
  String get web_search_template {
    return Intl.message(
      '联网搜索模板',
      name: 'web_search_template',
      desc: '',
      args: [],
    );
  }

  /// `中文联网搜索模板`
  String get chinese_web_search_template {
    return Intl.message(
      '中文联网搜索模板',
      name: 'chinese_web_search_template',
      desc: '',
      args: [],
    );
  }

  /// `思考模式模板`
  String get thinking_mode_template {
    return Intl.message(
      '思考模式模板',
      name: 'thinking_mode_template',
      desc: '',
      args: [],
    );
  }

  /// `中文思考模板`
  String get chinese_thinking_mode_template {
    return Intl.message(
      '中文思考模板',
      name: 'chinese_thinking_mode_template',
      desc: '',
      args: [],
    );
  }

  /// `懒思考模板`
  String get lazy_thinking_mode_template {
    return Intl.message(
      '懒思考模板',
      name: 'lazy_thinking_mode_template',
      desc: '',
      args: [],
    );
  }

  /// `新对话模板`
  String get new_chat_template {
    return Intl.message('新对话模板', name: 'new_chat_template', desc: '', args: []);
  }

  /// `每次新对话将插入此内容, 用两个换行分隔, 例子:\n你好，你是谁？\n\n你好，我是RWKV，有什么我可以帮助你的吗`
  String get new_chat_template_helper_text {
    return Intl.message(
      '每次新对话将插入此内容, 用两个换行分隔, 例子:\n你好，你是谁？\n\n你好，我是RWKV，有什么我可以帮助你的吗',
      name: 'new_chat_template_helper_text',
      desc: '',
      args: [],
    );
  }

  /// `检查更新`
  String get check_for_updates {
    return Intl.message('检查更新', name: 'check_for_updates', desc: '', args: []);
  }

  /// `已经是最新版本`
  String get app_is_already_up_to_date {
    return Intl.message(
      '已经是最新版本',
      name: 'app_is_already_up_to_date',
      desc: '',
      args: [],
    );
  }

  /// `检查更新失败`
  String get failed_to_check_for_updates {
    return Intl.message(
      '检查更新失败',
      name: 'failed_to_check_for_updates',
      desc: '',
      args: [],
    );
  }

  /// `翻译`
  String get translate {
    return Intl.message('翻译', name: 'translate', desc: '', args: []);
  }

  /// `自动检测`
  String get auto_detect {
    return Intl.message('自动检测', name: 'auto_detect', desc: '', args: []);
  }

  /// `输入英文文本`
  String get input_english_text_here {
    return Intl.message(
      '输入英文文本',
      name: 'input_english_text_here',
      desc: '',
      args: [],
    );
  }

  /// `输入中文文本`
  String get input_chinese_text_here {
    return Intl.message(
      '输入中文文本',
      name: 'input_chinese_text_here',
      desc: '',
      args: [],
    );
  }

  /// `清除文本`
  String get clear_text {
    return Intl.message('清除文本', name: 'clear_text', desc: '', args: []);
  }

  /// `输入要翻译的文本...`
  String get enter_text_to_translate {
    return Intl.message(
      '输入要翻译的文本...',
      name: 'enter_text_to_translate',
      desc: '',
      args: [],
    );
  }

  /// `翻译结果`
  String get translation {
    return Intl.message('翻译结果', name: 'translation', desc: '', args: []);
  }

  /// `中文翻译结果`
  String get chinese_translation_result {
    return Intl.message(
      '中文翻译结果',
      name: 'chinese_translation_result',
      desc: '',
      args: [],
    );
  }

  /// `英文翻译结果`
  String get english_translation_result {
    return Intl.message(
      '英文翻译结果',
      name: 'english_translation_result',
      desc: '',
      args: [],
    );
  }

  /// `复制文本`
  String get copy_text {
    return Intl.message('复制文本', name: 'copy_text', desc: '', args: []);
  }

  /// `复制代码`
  String get copy_code {
    return Intl.message('复制代码', name: 'copy_code', desc: '', args: []);
  }

  /// `推理引擎`
  String get inference_engine {
    return Intl.message('推理引擎', name: 'inference_engine', desc: '', args: []);
  }

  /// `推理引擎版本：{commitId}`
  String inference_engine_version(Object commitId) {
    return Intl.message(
      '推理引擎版本：$commitId',
      name: 'inference_engine_version',
      desc: '',
      args: [commitId],
    );
  }

  /// `模型`
  String get model {
    return Intl.message('模型', name: 'model', desc: '', args: []);
  }

  /// `未选择模型`
  String get no_model_selected {
    return Intl.message('未选择模型', name: 'no_model_selected', desc: '', args: []);
  }

  /// `更改`
  String get change {
    return Intl.message('更改', name: 'change', desc: '', args: []);
  }

  /// `编辑`
  String get edit {
    return Intl.message('编辑', name: 'edit', desc: '', args: []);
  }

  /// `编辑中`
  String get editing {
    return Intl.message('编辑中', name: 'editing', desc: '', args: []);
  }

  /// `退出编辑`
  String get exit_editing {
    return Intl.message('退出编辑', name: 'exit_editing', desc: '', args: []);
  }

  /// `状态`
  String get status {
    return Intl.message('状态', name: 'status', desc: '', args: []);
  }

  /// `翻译中...`
  String get translating {
    return Intl.message('翻译中...', name: 'translating', desc: '', args: []);
  }

  /// `空闲`
  String get idle {
    return Intl.message('空闲', name: 'idle', desc: '', args: []);
  }

  /// `启动中...`
  String get starting {
    return Intl.message('启动中...', name: 'starting', desc: '', args: []);
  }

  /// `停止服务`
  String get stop_service {
    return Intl.message('停止服务', name: 'stop_service', desc: '', args: []);
  }

  /// `停止中...`
  String get stopping {
    return Intl.message('停止中...', name: 'stopping', desc: '', args: []);
  }

  /// `启动服务`
  String get start_service {
    return Intl.message('启动服务', name: 'start_service', desc: '', args: []);
  }

  /// `局域网服务器`
  String get lan_server {
    return Intl.message('局域网服务器', name: 'lan_server', desc: '', args: []);
  }

  /// `HTTP 服务 (端口: {port})`
  String http_service_port(Object port) {
    return Intl.message(
      'HTTP 服务 (端口: $port)',
      name: 'http_service_port',
      desc: '',
      args: [port],
    );
  }

  /// `WebSocket 服务 (端口: {port})`
  String websocket_service_port(Object port) {
    return Intl.message(
      'WebSocket 服务 (端口: $port)',
      name: 'websocket_service_port',
      desc: '',
      args: [port],
    );
  }

  /// `浏览器状态`
  String get browser_status {
    return Intl.message('浏览器状态', name: 'browser_status', desc: '', args: []);
  }

  /// `没有连接的浏览器窗口`
  String get no_browser_windows_connected {
    return Intl.message(
      '没有连接的浏览器窗口',
      name: 'no_browser_windows_connected',
      desc: '',
      args: [],
    );
  }

  /// `启动服务并打开支持的浏览器页面。`
  String get start_service_and_open_browser {
    return Intl.message(
      '启动服务并打开支持的浏览器页面。',
      name: 'start_service_and_open_browser',
      desc: '',
      args: [],
    );
  }

  /// `窗口 {id}`
  String window_id(Object id) {
    return Intl.message('窗口 $id', name: 'window_id', desc: '', args: [id]);
  }

  /// `{count} 个标签页`
  String x_tabs(Object count) {
    return Intl.message('$count 个标签页', name: 'x_tabs', desc: '', args: [count]);
  }

  /// `排队中: {count}`
  String queued_x(Object count) {
    return Intl.message(
      '排队中: $count',
      name: 'queued_x',
      desc: '',
      args: [count],
    );
  }

  /// `翻译器调试信息`
  String get translator_debug_info {
    return Intl.message(
      '翻译器调试信息',
      name: 'translator_debug_info',
      desc: '',
      args: [],
    );
  }

  /// `缓存的翻译 (内存)`
  String get cached_translations_memory {
    return Intl.message(
      '缓存的翻译 (内存)',
      name: 'cached_translations_memory',
      desc: '',
      args: [],
    );
  }

  /// `缓存的翻译 (磁盘)`
  String get cached_translations_disk {
    return Intl.message(
      '缓存的翻译 (磁盘)',
      name: 'cached_translations_disk',
      desc: '',
      args: [],
    );
  }

  /// `当前任务文本长度`
  String get current_task_text_length {
    return Intl.message(
      '当前任务文本长度',
      name: 'current_task_text_length',
      desc: '',
      args: [],
    );
  }

  /// `当前任务 URL`
  String get current_task_url {
    return Intl.message(
      '当前任务 URL',
      name: 'current_task_url',
      desc: '',
      args: [],
    );
  }

  /// `当前任务标签页 ID`
  String get current_task_tab_id {
    return Intl.message(
      '当前任务标签页 ID',
      name: 'current_task_tab_id',
      desc: '',
      args: [],
    );
  }

  /// `清除内存缓存`
  String get clear_memory_cache {
    return Intl.message(
      '清除内存缓存',
      name: 'clear_memory_cache',
      desc: '',
      args: [],
    );
  }

  /// `例子: System: 你是秦始皇，使用文言文，以居高临下的态度与人沟通.`
  String get hint_system_prompt {
    return Intl.message(
      '例子: System: 你是秦始皇，使用文言文，以居高临下的态度与人沟通.',
      name: 'hint_system_prompt',
      desc: '',
      args: [],
    );
  }

  /// `加载`
  String get load_ {
    return Intl.message('加载', name: 'load_', desc: '', args: []);
  }

  /// `已加载`
  String get loaded {
    return Intl.message('已加载', name: 'loaded', desc: '', args: []);
  }

  /// `基准测试`
  String get benchmark {
    return Intl.message('基准测试', name: 'benchmark', desc: '', args: []);
  }

  /// `选择模型`
  String get select_model {
    return Intl.message('选择模型', name: 'select_model', desc: '', args: []);
  }

  /// `开始`
  String get start {
    return Intl.message('开始', name: 'start', desc: '', args: []);
  }

  /// `开始测试`
  String get start_testing {
    return Intl.message('开始测试', name: 'start_testing', desc: '', args: []);
  }

  /// `结果`
  String get result {
    return Intl.message('结果', name: 'result', desc: '', args: []);
  }

  /// `测试结果`
  String get test_result {
    return Intl.message('测试结果', name: 'test_result', desc: '', args: []);
  }

  /// `基准测试结果`
  String get benchmark_result {
    return Intl.message('基准测试结果', name: 'benchmark_result', desc: '', args: []);
  }

  /// `应用版本`
  String get benchmark_info_app_version {
    return Intl.message(
      '应用版本',
      name: 'benchmark_info_app_version',
      desc: '',
      args: [],
    );
  }

  /// `构建模式`
  String get benchmark_info_build_mode {
    return Intl.message(
      '构建模式',
      name: 'benchmark_info_build_mode',
      desc: '',
      args: [],
    );
  }

  /// `操作系统`
  String get benchmark_info_os {
    return Intl.message('操作系统', name: 'benchmark_info_os', desc: '', args: []);
  }

  /// `系统版本`
  String get benchmark_info_os_version {
    return Intl.message(
      '系统版本',
      name: 'benchmark_info_os_version',
      desc: '',
      args: [],
    );
  }

  /// `设备型号`
  String get benchmark_info_device_model {
    return Intl.message(
      '设备型号',
      name: 'benchmark_info_device_model',
      desc: '',
      args: [],
    );
  }

  /// `SoC 名称`
  String get benchmark_info_soc_name {
    return Intl.message(
      'SoC 名称',
      name: 'benchmark_info_soc_name',
      desc: '',
      args: [],
    );
  }

  /// `SoC 品牌`
  String get benchmark_info_soc_brand {
    return Intl.message(
      'SoC 品牌',
      name: 'benchmark_info_soc_brand',
      desc: '',
      args: [],
    );
  }

  /// `CPU`
  String get benchmark_info_cpu_name {
    return Intl.message(
      'CPU',
      name: 'benchmark_info_cpu_name',
      desc: '',
      args: [],
    );
  }

  /// `GPU`
  String get benchmark_info_gpu_name {
    return Intl.message(
      'GPU',
      name: 'benchmark_info_gpu_name',
      desc: '',
      args: [],
    );
  }

  /// `总内存`
  String get benchmark_info_total_memory {
    return Intl.message(
      '总内存',
      name: 'benchmark_info_total_memory',
      desc: '',
      args: [],
    );
  }

  /// `总显存`
  String get benchmark_info_total_vram {
    return Intl.message(
      '总显存',
      name: 'benchmark_info_total_vram',
      desc: '',
      args: [],
    );
  }

  /// `文件大小`
  String get benchmark_info_file_size {
    return Intl.message(
      '文件大小',
      name: 'benchmark_info_file_size',
      desc: '',
      args: [],
    );
  }

  /// `后端`
  String get benchmark_info_backend {
    return Intl.message(
      '后端',
      name: 'benchmark_info_backend',
      desc: '',
      args: [],
    );
  }

  /// `量化`
  String get quantization {
    return Intl.message('量化', name: 'quantization', desc: '', args: []);
  }

  /// `模型不支持`
  String get benchmark_batch_not_supported_by_model {
    return Intl.message(
      '模型不支持',
      name: 'benchmark_batch_not_supported_by_model',
      desc: '',
      args: [],
    );
  }

  /// `等待后端能力信息`
  String get benchmark_batch_waiting_for_backend {
    return Intl.message(
      '等待后端能力信息',
      name: 'benchmark_batch_waiting_for_backend',
      desc: '',
      args: [],
    );
  }

  /// `最高支持 Batch {count}`
  String benchmark_batch_supported_up_to(Object count) {
    return Intl.message(
      '最高支持 Batch $count',
      name: 'benchmark_batch_supported_up_to',
      desc: '',
      args: [count],
    );
  }

  /// `Batch 1`
  String get benchmark_batch_plan_single {
    return Intl.message(
      'Batch 1',
      name: 'benchmark_batch_plan_single',
      desc: '',
      args: [],
    );
  }

  /// `Batch {first}-{last}（共 {count} 次）`
  String benchmark_batch_plan_range(Object first, Object last, Object count) {
    return Intl.message(
      'Batch $first-$last（共 $count 次）',
      name: 'benchmark_batch_plan_range',
      desc: '',
      args: [first, last, count],
    );
  }

  /// `支持情况`
  String get benchmark_support {
    return Intl.message('支持情况', name: 'benchmark_support', desc: '', args: []);
  }

  /// `测试计划`
  String get benchmark_plan {
    return Intl.message('测试计划', name: 'benchmark_plan', desc: '', args: []);
  }

  /// `当前测试`
  String get benchmark_current {
    return Intl.message('当前测试', name: 'benchmark_current', desc: '', args: []);
  }

  /// `Batch {batch} · {current}/{total}`
  String benchmark_current_batch(Object batch, Object current, Object total) {
    return Intl.message(
      'Batch $batch · $current/$total',
      name: 'benchmark_current_batch',
      desc: '',
      args: [batch, current, total],
    );
  }

  /// `基准测试进度`
  String get benchmark_progress {
    return Intl.message(
      '基准测试进度',
      name: 'benchmark_progress',
      desc: '',
      args: [],
    );
  }

  /// `Batch {batch}`
  String benchmark_batch(Object batch) {
    return Intl.message(
      'Batch $batch',
      name: 'benchmark_batch',
      desc: '',
      args: [batch],
    );
  }

  /// `轮次`
  String get benchmark_run {
    return Intl.message('轮次', name: 'benchmark_run', desc: '', args: []);
  }

  /// `{current}/{total} · {phase}`
  String benchmark_run_status(Object current, Object total, Object phase) {
    return Intl.message(
      '$current/$total · $phase',
      name: 'benchmark_run_status',
      desc: '',
      args: [current, total, phase],
    );
  }

  /// `Decode 峰值: {speed} t/s`
  String benchmark_peak_decode(Object speed) {
    return Intl.message(
      'Decode 峰值: $speed t/s',
      name: 'benchmark_peak_decode',
      desc: '',
      args: [speed],
    );
  }

  /// `{progress}% · {speed} t/s`
  String benchmark_progress_speed(Object progress, Object speed) {
    return Intl.message(
      '$progress% · $speed t/s',
      name: 'benchmark_progress_speed',
      desc: '',
      args: [progress, speed],
    );
  }

  /// `{current}/{total} · {speed} t/s`
  String benchmark_decode_progress_speed(
    Object current,
    Object total,
    Object speed,
  ) {
    return Intl.message(
      '$current/$total · $speed t/s',
      name: 'benchmark_decode_progress_speed',
      desc: '',
      args: [current, total, speed],
    );
  }

  /// `Batch {batch}`
  String benchmark_batch_result(Object batch) {
    return Intl.message(
      'Batch $batch',
      name: 'benchmark_batch_result',
      desc: '',
      args: [batch],
    );
  }

  /// `Prefill {prefillSpeed} t/s · Decode {decodeSpeed} t/s`
  String benchmark_result_speed_line(Object prefillSpeed, Object decodeSpeed) {
    return Intl.message(
      'Prefill $prefillSpeed t/s · Decode $decodeSpeed t/s',
      name: 'benchmark_result_speed_line',
      desc: '',
      args: [prefillSpeed, decodeSpeed],
    );
  }

  /// `总 Decode`
  String get benchmark_total_decode {
    return Intl.message(
      '总 Decode',
      name: 'benchmark_total_decode',
      desc: '',
      args: [],
    );
  }

  /// `Decode / Batch`
  String get benchmark_decode_per_batch {
    return Intl.message(
      'Decode / Batch',
      name: 'benchmark_decode_per_batch',
      desc: '',
      args: [],
    );
  }

  /// `最佳 Decode`
  String get benchmark_best_decode {
    return Intl.message(
      '最佳 Decode',
      name: 'benchmark_best_decode',
      desc: '',
      args: [],
    );
  }

  /// `最佳 Decode / Batch`
  String get benchmark_best_decode_per_batch {
    return Intl.message(
      '最佳 Decode / Batch',
      name: 'benchmark_best_decode_per_batch',
      desc: '',
      args: [],
    );
  }

  /// `最佳带宽`
  String get benchmark_best_bw {
    return Intl.message('最佳带宽', name: 'benchmark_best_bw', desc: '', args: []);
  }

  /// `最佳 FLOPS`
  String get benchmark_best_flops {
    return Intl.message(
      '最佳 FLOPS',
      name: 'benchmark_best_flops',
      desc: '',
      args: [],
    );
  }

  /// `性能测试`
  String get performance_test {
    return Intl.message('性能测试', name: 'performance_test', desc: '', args: []);
  }

  /// `解码参数`
  String get decode_param {
    return Intl.message('解码参数', name: 'decode_param', desc: '', args: []);
  }

  /// `固定（最保守）`
  String get decode_param_fixed {
    return Intl.message(
      '固定（最保守）',
      name: 'decode_param_fixed',
      desc: '',
      args: [],
    );
  }

  /// `固定`
  String get decode_param_fixed_short {
    return Intl.message(
      '固定',
      name: 'decode_param_fixed_short',
      desc: '',
      args: [],
    );
  }

  /// `固定模式会让模型输出非常保守，缺乏多样性。请确认这符合你的意图。`
  String get decode_param_fixed_warning {
    return Intl.message(
      '固定模式会让模型输出非常保守，缺乏多样性。请确认这符合你的意图。',
      name: 'decode_param_fixed_warning',
      desc: '',
      args: [],
    );
  }

  /// `创意（适合写作，减少重复）`
  String get decode_param_creative {
    return Intl.message(
      '创意（适合写作，减少重复）',
      name: 'decode_param_creative',
      desc: '',
      args: [],
    );
  }

  /// `创意`
  String get decode_param_creative_short {
    return Intl.message(
      '创意',
      name: 'decode_param_creative_short',
      desc: '',
      args: [],
    );
  }

  /// `创意 (推荐)`
  String get creative_recommended {
    return Intl.message(
      '创意 (推荐)',
      name: 'creative_recommended',
      desc: '',
      args: [],
    );
  }

  /// `创意`
  String get creative_recommended_short {
    return Intl.message(
      '创意',
      name: 'creative_recommended_short',
      desc: '',
      args: [],
    );
  }

  /// `保守（适合数学和代码）`
  String get decode_param_conservative {
    return Intl.message(
      '保守（适合数学和代码）',
      name: 'decode_param_conservative',
      desc: '',
      args: [],
    );
  }

  /// `保守`
  String get decode_param_conservative_short {
    return Intl.message(
      '保守',
      name: 'decode_param_conservative_short',
      desc: '',
      args: [],
    );
  }

  /// `默认（默认参数）`
  String get decode_param_default_ {
    return Intl.message(
      '默认（默认参数）',
      name: 'decode_param_default_',
      desc: '',
      args: [],
    );
  }

  /// `默认`
  String get decode_param_default_short {
    return Intl.message(
      '默认',
      name: 'decode_param_default_short',
      desc: '',
      args: [],
    );
  }

  /// `均衡`
  String get balanced {
    return Intl.message('均衡', name: 'balanced', desc: '', args: []);
  }

  /// `自定义（自己设定）`
  String get decode_param_custom {
    return Intl.message(
      '自定义（自己设定）',
      name: 'decode_param_custom',
      desc: '',
      args: [],
    );
  }

  /// `自定义`
  String get decode_param_custom_short {
    return Intl.message(
      '自定义',
      name: 'decode_param_custom_short',
      desc: '',
      args: [],
    );
  }

  /// `模式`
  String get mode {
    return Intl.message('模式', name: 'mode', desc: '', args: []);
  }

  /// `推荐`
  String get suggest {
    return Intl.message('推荐', name: 'suggest', desc: '', args: []);
  }

  /// `综合（也值得试试）`
  String get decode_param_comprehensive {
    return Intl.message(
      '综合（也值得试试）',
      name: 'decode_param_comprehensive',
      desc: '',
      args: [],
    );
  }

  /// `综合`
  String get decode_param_comprehensive_short {
    return Intl.message(
      '综合',
      name: 'decode_param_comprehensive_short',
      desc: '',
      args: [],
    );
  }

  /// `请选择解码参数`
  String get decode_param_select_title {
    return Intl.message(
      '请选择解码参数',
      name: 'decode_param_select_title',
      desc: '',
      args: [],
    );
  }

  /// `我们可以通过解码参数控制 RWKV 的输出风格`
  String get decode_param_select_message {
    return Intl.message(
      '我们可以通过解码参数控制 RWKV 的输出风格',
      name: 'decode_param_select_message',
      desc: '',
      args: [],
    );
  }

  /// `下载%.1f% 速度%.1fMB/s 剩余%s`
  String get str_downloading_info {
    return Intl.message(
      '下载%.1f% 速度%.1fMB/s 剩余%s',
      name: 'str_downloading_info',
      desc: '',
      args: [],
    );
  }

  /// `State 列表`
  String get state_list {
    return Intl.message('State 列表', name: 'state_list', desc: '', args: []);
  }

  /// `角色扮演`
  String get role_play {
    return Intl.message('角色扮演', name: 'role_play', desc: '', args: []);
  }

  /// `扮演你喜欢的角色`
  String get role_play_intro {
    return Intl.message(
      '扮演你喜欢的角色',
      name: 'role_play_intro',
      desc: '',
      args: [],
    );
  }

  /// `并行续写`
  String get batch_completion {
    return Intl.message('并行续写', name: 'batch_completion', desc: '', args: []);
  }

  /// `并行续写设置`
  String get batch_completion_settings {
    return Intl.message(
      '并行续写设置',
      name: 'batch_completion_settings',
      desc: '',
      args: [],
    );
  }

  /// `结果显示宽度`
  String get batch_inference_width_2 {
    return Intl.message(
      '结果显示宽度',
      name: 'batch_inference_width_2',
      desc: '',
      args: [],
    );
  }

  /// `每次生成 {count} 条结果`
  String batch_inference_count_detail_2(Object count) {
    return Intl.message(
      '每次生成 $count 条结果',
      name: 'batch_inference_count_detail_2',
      desc: '',
      args: [count],
    );
  }

  /// `每条结果的宽度`
  String get batch_inference_width_detail_2 {
    return Intl.message(
      '每条结果的宽度',
      name: 'batch_inference_width_detail_2',
      desc: '',
      args: [],
    );
  }

  /// `LAMBADA 测试`
  String get lambada_test {
    return Intl.message('LAMBADA 测试', name: 'lambada_test', desc: '', args: []);
  }

  /// `测试中...`
  String get testing {
    return Intl.message('测试中...', name: 'testing', desc: '', args: []);
  }

  /// `开始测试`
  String get start_test {
    return Intl.message('开始测试', name: 'start_test', desc: '', args: []);
  }

  /// `停止测试`
  String get stop_test {
    return Intl.message('停止测试', name: 'stop_test', desc: '', args: []);
  }

  /// `加载数据`
  String get load_data {
    return Intl.message('加载数据', name: 'load_data', desc: '', args: []);
  }

  /// `当前模型: {modelName}`
  String current_model(Object modelName) {
    return Intl.message(
      '当前模型: $modelName',
      name: 'current_model',
      desc: '',
      args: [modelName],
    );
  }

  /// `请选择模型`
  String get please_select_model {
    return Intl.message(
      '请选择模型',
      name: 'please_select_model',
      desc: '',
      args: [],
    );
  }

  /// `测试数据`
  String get test_data {
    return Intl.message('测试数据', name: 'test_data', desc: '', args: []);
  }

  /// `总测试项: {count}`
  String total_test_items(Object count) {
    return Intl.message(
      '总测试项: $count',
      name: 'total_test_items',
      desc: '',
      args: [count],
    );
  }

  /// `当前进度: {current}/{total}`
  String current_progress(Object current, Object total) {
    return Intl.message(
      '当前进度: $current/$total',
      name: 'current_progress',
      desc: '',
      args: [current, total],
    );
  }

  /// `测试结果`
  String get test_results {
    return Intl.message('测试结果', name: 'test_results', desc: '', args: []);
  }

  /// `实时更新`
  String get real_time_update {
    return Intl.message('实时更新', name: 'real_time_update', desc: '', args: []);
  }

  /// `准确率`
  String get accuracy {
    return Intl.message('准确率', name: 'accuracy', desc: '', args: []);
  }

  /// `困惑度`
  String get perplexity {
    return Intl.message('困惑度', name: 'perplexity', desc: '', args: []);
  }

  /// `正确数`
  String get correct_count {
    return Intl.message('正确数', name: 'correct_count', desc: '', args: []);
  }

  /// `总数`
  String get total_count {
    return Intl.message('总数', name: 'total_count', desc: '', args: []);
  }

  /// `当前测试项 ({current}/{total})`
  String current_test_item(Object current, Object total) {
    return Intl.message(
      '当前测试项 ($current/$total)',
      name: 'current_test_item',
      desc: '',
      args: [current, total],
    );
  }

  /// `源文本: {text}`
  String source_text(Object text) {
    return Intl.message(
      '源文本: $text',
      name: 'source_text',
      desc: '',
      args: [text],
    );
  }

  /// `目标文本: {text}`
  String target_text(Object text) {
    return Intl.message(
      '目标文本: $text',
      name: 'target_text',
      desc: '',
      args: [text],
    );
  }

  /// `测试速度和准确率`
  String get performance_test_description {
    return Intl.message(
      '测试速度和准确率',
      name: 'performance_test_description',
      desc: '',
      args: [],
    );
  }

  /// `开始后台下载更新...`
  String get start_download_updates_ {
    return Intl.message(
      '开始后台下载更新...',
      name: 'start_download_updates_',
      desc: '',
      args: [],
    );
  }

  /// `解码参数建议选择 “创意”, 以便获得更好的体验`
  String get switch_to_creative_mode_for_better_exp {
    return Intl.message(
      '解码参数建议选择 “创意”, 以便获得更好的体验',
      name: 'switch_to_creative_mode_for_better_exp',
      desc: '',
      args: [],
    );
  }

  /// `参数说明`
  String get parameter_description {
    return Intl.message(
      '参数说明',
      name: 'parameter_description',
      desc: '',
      args: [],
    );
  }

  /// `Temperature: 控制输出的随机性。较高的值（如 0.8）使输出更具创意和随机性；较低的值（如 0.2）使输出更集中和确定。\n\nTop P: 控制输出的多样性。模型仅考虑累积概率达到 Top P 的 token。较低的值（如 0.5）会忽略低概率的词，使输出更相关。\n\nPresence Penalty: 根据 token 是否已在文本中出现来惩罚它们。正值会增加模型谈论新主题的可能性。\n\nFrequency Penalty: 根据 token 在文本中出现的频率来惩罚它们。正值会减少模型逐字重复同一行的可能性。\n\nPenalty Decay: 控制惩罚随距离的衰减程度。`
  String get parameter_description_detail {
    return Intl.message(
      'Temperature: 控制输出的随机性。较高的值（如 0.8）使输出更具创意和随机性；较低的值（如 0.2）使输出更集中和确定。\n\nTop P: 控制输出的多样性。模型仅考虑累积概率达到 Top P 的 token。较低的值（如 0.5）会忽略低概率的词，使输出更相关。\n\nPresence Penalty: 根据 token 是否已在文本中出现来惩罚它们。正值会增加模型谈论新主题的可能性。\n\nFrequency Penalty: 根据 token 在文本中出现的频率来惩罚它们。正值会减少模型逐字重复同一行的可能性。\n\nPenalty Decay: 控制惩罚随距离的衰减程度。',
      name: 'parameter_description_detail',
      desc: '',
      args: [],
    );
  }

  /// `每条消息的解码参数`
  String get decode_params_for_each_message {
    return Intl.message(
      '每条消息的解码参数',
      name: 'decode_params_for_each_message',
      desc: '',
      args: [],
    );
  }

  /// `批量推理中每条消息的解码参数。点击编辑每条消息的解码参数。`
  String get decode_params_for_each_message_detail {
    return Intl.message(
      '批量推理中每条消息的解码参数。点击编辑每条消息的解码参数。',
      name: 'decode_params_for_each_message_detail',
      desc: '',
      args: [],
    );
  }

  /// `全部相同`
  String get all_the_same {
    return Intl.message('全部相同', name: 'all_the_same', desc: '', args: []);
  }

  /// `不完全相同`
  String get not_all_the_same {
    return Intl.message('不完全相同', name: 'not_all_the_same', desc: '', args: []);
  }

  /// `同步中`
  String get syncing {
    return Intl.message('同步中', name: 'syncing', desc: '', args: []);
  }

  /// `未同步`
  String get not_syncing {
    return Intl.message('未同步', name: 'not_syncing', desc: '', args: []);
  }

  /// `全部设置为 ???`
  String get set_all_to_question_mark {
    return Intl.message(
      '全部设置为 ???',
      name: 'set_all_to_question_mark',
      desc: '',
      args: [],
    );
  }

  /// `请选择要为第 {index} 条消息设置的采样和惩罚参数`
  String
  please_select_the_sampler_and_penalty_parameters_to_set_all_to_for_index(
    Object index,
  ) {
    return Intl.message(
      '请选择要为第 $index 条消息设置的采样和惩罚参数',
      name:
          'please_select_the_sampler_and_penalty_parameters_to_set_all_to_for_index',
      desc: '',
      args: [index],
    );
  }

  /// `请选择要为所有消息设置的采样和惩罚参数`
  String
  get please_select_the_sampler_and_penalty_parameters_to_set_for_all_messages {
    return Intl.message(
      '请选择要为所有消息设置的采样和惩罚参数',
      name:
          'please_select_the_sampler_and_penalty_parameters_to_set_for_all_messages',
      desc: '',
      args: [],
    );
  }

  /// `请从下方选择预设参数，或点击“自定义”进行手动配置`
  String get select_the_decode_parameters_to_set_all_to_for_index {
    return Intl.message(
      '请从下方选择预设参数，或点击“自定义”进行手动配置',
      name: 'select_the_decode_parameters_to_set_all_to_for_index',
      desc: '',
      args: [],
    );
  }

  /// `Temperature: {value}`
  String temperature_with_value(Object value) {
    return Intl.message(
      'Temperature: $value',
      name: 'temperature_with_value',
      desc: '',
      args: [value],
    );
  }

  /// `Top P: {value}`
  String top_p_with_value(Object value) {
    return Intl.message(
      'Top P: $value',
      name: 'top_p_with_value',
      desc: '',
      args: [value],
    );
  }

  /// `Presence Penalty: {value}`
  String presence_penalty_with_value(Object value) {
    return Intl.message(
      'Presence Penalty: $value',
      name: 'presence_penalty_with_value',
      desc: '',
      args: [value],
    );
  }

  /// `Frequency Penalty: {value}`
  String frequency_penalty_with_value(Object value) {
    return Intl.message(
      'Frequency Penalty: $value',
      name: 'frequency_penalty_with_value',
      desc: '',
      args: [value],
    );
  }

  /// `Penalty Decay: {value}`
  String penalty_decay_with_value(Object value) {
    return Intl.message(
      'Penalty Decay: $value',
      name: 'penalty_decay_with_value',
      desc: '',
      args: [value],
    );
  }

  /// `Hello! 你好！这是用户消息的预览。\n第二行会跟着你调节的行距一起变化。`
  String get font_preview_user_message {
    return Intl.message(
      'Hello! 你好！这是用户消息的预览。\n第二行会跟着你调节的行距一起变化。',
      name: 'font_preview_user_message',
      desc: '',
      args: [],
    );
  }

  /// `assets/lib/font_preview/font_preview_zh_Hans.md`
  String get font_preview_markdown_asset {
    return Intl.message(
      'assets/lib/font_preview/font_preview_zh_Hans.md',
      name: 'font_preview_markdown_asset',
      desc: '',
      args: [],
    );
  }

  /// `日期`
  String get tag_date {
    return Intl.message('日期', name: 'tag_date', desc: '', args: []);
  }

  /// `时间`
  String get tag_time {
    return Intl.message('时间', name: 'tag_time', desc: '', args: []);
  }

  /// `星期`
  String get tag_day_of_week {
    return Intl.message('星期', name: 'tag_day_of_week', desc: '', args: []);
  }

  /// `OCR`
  String get ocr_title {
    return Intl.message('OCR', name: 'ocr_title', desc: '', args: []);
  }

  /// `隐藏翻译`
  String get hide_translations {
    return Intl.message('隐藏翻译', name: 'hide_translations', desc: '', args: []);
  }

  /// `显示翻译`
  String get show_translations {
    return Intl.message('显示翻译', name: 'show_translations', desc: '', args: []);
  }

  /// `英->中`
  String get en_to_zh {
    return Intl.message('英->中', name: 'en_to_zh', desc: '', args: []);
  }

  /// `中->英`
  String get zh_to_en {
    return Intl.message('中->英', name: 'zh_to_en', desc: '', args: []);
  }

  /// `相机`
  String get camera {
    return Intl.message('相机', name: 'camera', desc: '', args: []);
  }

  /// `相册`
  String get gallery {
    return Intl.message('相册', name: 'gallery', desc: '', args: []);
  }

  /// `点击 {takePhoto}。RWKV 将翻译图片中的文本。`
  String ocr_guide_text(Object takePhoto) {
    return Intl.message(
      '点击 $takePhoto。RWKV 将翻译图片中的文本。',
      name: 'ocr_guide_text',
      desc: '',
      args: [takePhoto],
    );
  }

  /// `输入要续写的段落`
  String get enter_text_to_expand {
    return Intl.message(
      '输入要续写的段落',
      name: 'enter_text_to_expand',
      desc: '',
      args: [],
    );
  }

  /// `续写`
  String get continue2 {
    return Intl.message('续写', name: 'continue2', desc: '', args: []);
  }

  /// `请先输入要续写的段落`
  String get please_entry_some_text_to_continue {
    return Intl.message(
      '请先输入要续写的段落',
      name: 'please_entry_some_text_to_continue',
      desc: '',
      args: [],
    );
  }

  /// `敬请期待`
  String get reached_bottom {
    return Intl.message('敬请期待', name: 'reached_bottom', desc: '', args: []);
  }

  /// `打开数据库文件夹`
  String get open_database_folder {
    return Intl.message(
      '打开数据库文件夹',
      name: 'open_database_folder',
      desc: '',
      args: [],
    );
  }

  /// `暂未支持您的芯片 {socName} 的 NPU 加速`
  String npu_not_supported_title(Object socName) {
    return Intl.message(
      '暂未支持您的芯片 $socName 的 NPU 加速',
      name: 'npu_not_supported_title',
      desc: '',
      args: [socName],
    );
  }

  /// `我们正在持续适配更多的推理芯片，敬请期待。`
  String get adapting_more_inference_chips {
    return Intl.message(
      '我们正在持续适配更多的推理芯片，敬请期待。',
      name: 'adapting_more_inference_chips',
      desc: '',
      args: [],
    );
  }

  /// `其他文件 (这些文件可能是已经过期或不再支持的权重 RWKV Chat 无需再使用它们)`
  String get other_files {
    return Intl.message(
      '其他文件 (这些文件可能是已经过期或不再支持的权重 RWKV Chat 无需再使用它们)',
      name: 'other_files',
      desc: '',
      args: [],
    );
  }

  /// `MLX/CoreML 缓存`
  String get mlx_cache {
    return Intl.message('MLX/CoreML 缓存', name: 'mlx_cache', desc: '', args: []);
  }

  /// `删除 MLX/CoreML 缓存可释放磁盘空间，但下次加载对应的 MLX/CoreML 模型会更慢。`
  String get mlx_cache_notice {
    return Intl.message(
      '删除 MLX/CoreML 缓存可释放磁盘空间，但下次加载对应的 MLX/CoreML 模型会更慢。',
      name: 'mlx_cache_notice',
      desc: '',
      args: [],
    );
  }

  /// `确定要删除这个 MLX/CoreML 缓存吗？`
  String get delete_mlx_cache_confirmation {
    return Intl.message(
      '确定要删除这个 MLX/CoreML 缓存吗？',
      name: 'delete_mlx_cache_confirmation',
      desc: '',
      args: [],
    );
  }

  /// `清除缓存`
  String get clear_application_cache {
    return Intl.message(
      '清除缓存',
      name: 'clear_application_cache',
      desc: '',
      args: [],
    );
  }

  /// `确定要清除应用偏好和本地配置缓存吗？聊天记录、导出文件和权重文件不会被删除。自定义模型目录会保留。`
  String get clear_application_cache_confirmation {
    return Intl.message(
      '确定要清除应用偏好和本地配置缓存吗？聊天记录、导出文件和权重文件不会被删除。自定义模型目录会保留。',
      name: 'clear_application_cache_confirmation',
      desc: '',
      args: [],
    );
  }

  /// `缓存已清除，重启应用后完全生效`
  String get application_cache_cleared {
    return Intl.message(
      '缓存已清除，重启应用后完全生效',
      name: 'application_cache_cleared',
      desc: '',
      args: [],
    );
  }

  /// `导入权重文件`
  String get import_weight_file {
    return Intl.message(
      '导入权重文件',
      name: 'import_weight_file',
      desc: '',
      args: [],
    );
  }

  /// `导入成功`
  String get import_success {
    return Intl.message('导入成功', name: 'import_success', desc: '', args: []);
  }

  /// `导入失败`
  String get import_failed {
    return Intl.message('导入失败', name: 'import_failed', desc: '', args: []);
  }

  /// `文件路径未找到`
  String get file_path_not_found {
    return Intl.message(
      '文件路径未找到',
      name: 'file_path_not_found',
      desc: '',
      args: [],
    );
  }

  /// `文件未找到`
  String get file_not_found {
    return Intl.message('文件未找到', name: 'file_not_found', desc: '', args: []);
  }

  /// `当前文件尚未支持，请检查文件名是否正确`
  String get file_not_supported {
    return Intl.message(
      '当前文件尚未支持，请检查文件名是否正确',
      name: 'file_not_supported',
      desc: '',
      args: [],
    );
  }

  /// `文件已存在`
  String get file_already_exists {
    return Intl.message(
      '文件已存在',
      name: 'file_already_exists',
      desc: '',
      args: [],
    );
  }

  /// `文件已存在，是否要覆盖？`
  String get overwrite_file_confirmation {
    return Intl.message(
      '文件已存在，是否要覆盖？',
      name: 'overwrite_file_confirmation',
      desc: '',
      args: [],
    );
  }

  /// `覆盖`
  String get overwrite {
    return Intl.message('覆盖', name: 'overwrite', desc: '', args: []);
  }

  /// `导出权重文件`
  String get export_weight_file {
    return Intl.message(
      '导出权重文件',
      name: 'export_weight_file',
      desc: '',
      args: [],
    );
  }

  /// `导出全部权重文件`
  String get export_all_weight_files {
    return Intl.message(
      '导出全部权重文件',
      name: 'export_all_weight_files',
      desc: '',
      args: [],
    );
  }

  /// `导出成功`
  String get export_success {
    return Intl.message('导出成功', name: 'export_success', desc: '', args: []);
  }

  /// `导出失败`
  String get export_failed {
    return Intl.message('导出失败', name: 'export_failed', desc: '', args: []);
  }

  /// `个文件`
  String get files {
    return Intl.message('个文件', name: 'files', desc: '', args: []);
  }

  /// `没有可导出的权重文件`
  String get no_weight_files_to_export {
    return Intl.message(
      '没有可导出的权重文件',
      name: 'no_weight_files_to_export',
      desc: '',
      args: [],
    );
  }

  /// `所有已下载的权重文件将作为单独文件导出到所选目录。同名文件将被跳过。`
  String get export_all_weight_files_description {
    return Intl.message(
      '所有已下载的权重文件将作为单独文件导出到所选目录。同名文件将被跳过。',
      name: 'export_all_weight_files_description',
      desc: '',
      args: [],
    );
  }

  /// `暂无权重文件`
  String get no_weight_files_guide_title {
    return Intl.message(
      '暂无权重文件',
      name: 'no_weight_files_guide_title',
      desc: '',
      args: [],
    );
  }

  /// `您还没有下载任何权重文件。前往首页下载并体验应用。`
  String get no_weight_files_guide_message {
    return Intl.message(
      '您还没有下载任何权重文件。前往首页下载并体验应用。',
      name: 'no_weight_files_guide_message',
      desc: '',
      args: [],
    );
  }

  /// `前往首页`
  String get go_to_home_page {
    return Intl.message('前往首页', name: 'go_to_home_page', desc: '', args: []);
  }

  /// `导入全部权重文件`
  String get import_all_weight_files {
    return Intl.message(
      '导入全部权重文件',
      name: 'import_all_weight_files',
      desc: '',
      args: [],
    );
  }

  /// `选择从此应用导出的 ZIP 文件。ZIP 文件中的所有权重文件将被导入。如果文件名相同，现有文件将被覆盖。`
  String get import_all_weight_files_description {
    return Intl.message(
      '选择从此应用导出的 ZIP 文件。ZIP 文件中的所有权重文件将被导入。如果文件名相同，现有文件将被覆盖。',
      name: 'import_all_weight_files_description',
      desc: '',
      args: [],
    );
  }

  /// `导入成功：已导入 {count} 个文件`
  String import_all_weight_files_success(Object count) {
    return Intl.message(
      '导入成功：已导入 $count 个文件',
      name: 'import_all_weight_files_success',
      desc: '',
      args: [count],
    );
  }

  /// `无效的 ZIP 文件或文件格式无法识别`
  String get invalid_zip_file {
    return Intl.message(
      '无效的 ZIP 文件或文件格式无法识别',
      name: 'invalid_zip_file',
      desc: '',
      args: [],
    );
  }

  /// `ZIP 文件中未找到有效的权重文件`
  String get no_files_in_zip {
    return Intl.message(
      'ZIP 文件中未找到有效的权重文件',
      name: 'no_files_in_zip',
      desc: '',
      args: [],
    );
  }

  /// `当前模型来自 latest.json 配置，未加载本地模型文件`
  String get current_model_from_latest_json_not_pth {
    return Intl.message(
      '当前模型来自 latest.json 配置，未加载本地模型文件',
      name: 'current_model_from_latest_json_not_pth',
      desc: '',
      args: [],
    );
  }

  /// `暂无已加载的本地模型文件`
  String get no_local_pth_loaded_yet {
    return Intl.message(
      '暂无已加载的本地模型文件',
      name: 'no_local_pth_loaded_yet',
      desc: '',
      args: [],
    );
  }

  /// `ctx {length}`
  String ctx_length_label(Object length) {
    return Intl.message(
      'ctx $length',
      name: 'ctx_length_label',
      desc: '',
      args: [length],
    );
  }

  /// `配置文件中的权重`
  String get local_pth_option_files_in_config {
    return Intl.message(
      '配置文件中的权重',
      name: 'local_pth_option_files_in_config',
      desc: '',
      args: [],
    );
  }

  /// `本地模型文件`
  String get local_pth_option_local_pth_files {
    return Intl.message(
      '本地模型文件',
      name: 'local_pth_option_local_pth_files',
      desc: '',
      args: [],
    );
  }

  /// `选择配置文件中的权重或者本地模型文件`
  String get select_weights_or_local_pth_hint {
    return Intl.message(
      '选择配置文件中的权重或者本地模型文件',
      name: 'select_weights_or_local_pth_hint',
      desc: '',
      args: [],
    );
  }

  /// `本地模型文件`
  String get local_pth_files_section_title {
    return Intl.message(
      '本地模型文件',
      name: 'local_pth_files_section_title',
      desc: '',
      args: [],
    );
  }

  /// `你可以选择本地 .pth 文件或 RWKV .gguf 文件进行加载`
  String get local_pth_you_can_select {
    return Intl.message(
      '你可以选择本地 .pth 文件或 RWKV .gguf 文件进行加载',
      name: 'local_pth_you_can_select',
      desc: '',
      args: [],
    );
  }

  /// `什么是本地模型文件？`
  String get what_is_pth_file_title {
    return Intl.message(
      '什么是本地模型文件？',
      name: 'what_is_pth_file_title',
      desc: '',
      args: [],
    );
  }

  /// `本地模型文件是直接从本地文件系统中加载的权重文件，不需要通过下载服务器下载。\n\nRWKV Chat 支持本地 .pth 文件和 RWKV GGUF 文件。其他模型家族的 GGUF 文件不会显示为可加载模型。`
  String get what_is_pth_file_message {
    return Intl.message(
      '本地模型文件是直接从本地文件系统中加载的权重文件，不需要通过下载服务器下载。\n\nRWKV Chat 支持本地 .pth 文件和 RWKV GGUF 文件。其他模型家族的 GGUF 文件不会显示为可加载模型。',
      name: 'what_is_pth_file_message',
      desc: '',
      args: [],
    );
  }

  /// `选择本地模型文件`
  String get select_local_pth_file_button {
    return Intl.message(
      '选择本地模型文件',
      name: 'select_local_pth_file_button',
      desc: '',
      args: [],
    );
  }

  /// `打开所在文件夹`
  String get open_containing_folder {
    return Intl.message(
      '打开所在文件夹',
      name: 'open_containing_folder',
      desc: '',
      args: [],
    );
  }

  /// `该文件夹已添加`
  String get folder_already_added {
    return Intl.message(
      '该文件夹已添加',
      name: 'folder_already_added',
      desc: '',
      args: [],
    );
  }

  /// `确定要忘记该位置吗？`
  String get confirm_forget_location_title {
    return Intl.message(
      '确定要忘记该位置吗？',
      name: 'confirm_forget_location_title',
      desc: '',
      args: [],
    );
  }

  /// `忘记该位置后，该文件夹将不再显示在本地文件夹列表中`
  String get confirm_forget_location_message {
    return Intl.message(
      '忘记该位置后，该文件夹将不再显示在本地文件夹列表中',
      name: 'confirm_forget_location_message',
      desc: '',
      args: [],
    );
  }

  /// `忘记该位置成功`
  String get forget_location_success {
    return Intl.message(
      '忘记该位置成功',
      name: 'forget_location_success',
      desc: '',
      args: [],
    );
  }

  /// `刷新完成`
  String get refresh_complete {
    return Intl.message('刷新完成', name: 'refresh_complete', desc: '', args: []);
  }

  /// `确定要删除该文件吗？`
  String get confirm_delete_file_title {
    return Intl.message(
      '确定要删除该文件吗？',
      name: 'confirm_delete_file_title',
      desc: '',
      args: [],
    );
  }

  /// `该文件将在您的本地硬盘中被永久删除`
  String get confirm_delete_file_message {
    return Intl.message(
      '该文件将在您的本地硬盘中被永久删除',
      name: 'confirm_delete_file_message',
      desc: '',
      args: [],
    );
  }

  /// `您的设备：`
  String get your_device {
    return Intl.message('您的设备：', name: 'your_device', desc: '', args: []);
  }

  /// `我们目前支持以下 SoC 芯片中的 NPU：`
  String get we_support_npu_socs {
    return Intl.message(
      '我们目前支持以下 SoC 芯片中的 NPU：',
      name: 'we_support_npu_socs',
      desc: '',
      args: [],
    );
  }

  /// `以下是 RWKV Chat 预先量化好的模型`
  String get prebuilt_models_intro {
    return Intl.message(
      '以下是 RWKV Chat 预先量化好的模型',
      name: 'prebuilt_models_intro',
      desc: '',
      args: [],
    );
  }

  /// `下面是您本地的文件夹`
  String get below_are_your_local_folders {
    return Intl.message(
      '下面是您本地的文件夹',
      name: 'below_are_your_local_folders',
      desc: '',
      args: [],
    );
  }

  /// `点击 + 号添加更多本地文件夹`
  String get click_plus_to_add_more_folders {
    return Intl.message(
      '点击 + 号添加更多本地文件夹',
      name: 'click_plus_to_add_more_folders',
      desc: '',
      args: [],
    );
  }

  /// `添加本地文件夹`
  String get add_local_folder {
    return Intl.message(
      '添加本地文件夹',
      name: 'add_local_folder',
      desc: '',
      args: [],
    );
  }

  /// `你还没有添加包含模型文件的本地文件夹`
  String get no_local_folders {
    return Intl.message(
      '你还没有添加包含模型文件的本地文件夹',
      name: 'no_local_folders',
      desc: '',
      args: [],
    );
  }

  /// `点击 + 添加本地文件夹，RWKV Chat 会扫描该文件夹下的 .pth 文件和 RWKV .gguf 文件，并将其作为可加载的权重`
  String get click_plus_add_local_folder {
    return Intl.message(
      '点击 + 添加本地文件夹，RWKV Chat 会扫描该文件夹下的 .pth 文件和 RWKV .gguf 文件，并将其作为可加载的权重',
      name: 'click_plus_add_local_folder',
      desc: '',
      args: [],
    );
  }

  /// `也可以把 .pth 文件、RWKV .gguf 文件或文件夹拖到这里，应用会把对应文件夹加入扫描路径`
  String get drag_local_model_file_to_add_folder {
    return Intl.message(
      '也可以把 .pth 文件、RWKV .gguf 文件或文件夹拖到这里，应用会把对应文件夹加入扫描路径',
      name: 'drag_local_model_file_to_add_folder',
      desc: '',
      args: [],
    );
  }

  /// `打开文件夹`
  String get open_folder {
    return Intl.message('打开文件夹', name: 'open_folder', desc: '', args: []);
  }

  /// `忘记该位置`
  String get forget_this_location {
    return Intl.message(
      '忘记该位置',
      name: 'forget_this_location',
      desc: '',
      args: [],
    );
  }

  /// `正在扫描该文件夹中的 .pth 文件和 RWKV .gguf 文件`
  String get scanning_folder_for_pth {
    return Intl.message(
      '正在扫描该文件夹中的 .pth 文件和 RWKV .gguf 文件',
      name: 'scanning_folder_for_pth',
      desc: '',
      args: [],
    );
  }

  /// `当前文件夹没有可用于 Chat 的本地模型`
  String get current_folder_has_no_local_models {
    return Intl.message(
      '当前文件夹没有可用于 Chat 的本地模型',
      name: 'current_folder_has_no_local_models',
      desc: '',
      args: [],
    );
  }

  /// `未在您的电脑上发现该文件夹`
  String get folder_not_found_on_device {
    return Intl.message(
      '未在您的电脑上发现该文件夹',
      name: 'folder_not_found_on_device',
      desc: '',
      args: [],
    );
  }

  /// `该文件夹无法访问，请检查文件夹权限`
  String get folder_not_accessible_check_permission {
    return Intl.message(
      '该文件夹无法访问，请检查文件夹权限',
      name: 'folder_not_accessible_check_permission',
      desc: '',
      args: [],
    );
  }

  /// `路径：{path}`
  String path_label(Object path) {
    return Intl.message('路径：$path', name: 'path_label', desc: '', args: [path]);
  }

  /// `本地文件夹：{folderName}`
  String local_folder_name(Object folderName) {
    return Intl.message(
      '本地文件夹：$folderName',
      name: 'local_folder_name',
      desc: '',
      args: [folderName],
    );
  }

  /// `自定义目录已设置`
  String get custom_directory_set {
    return Intl.message(
      '自定义目录已设置',
      name: 'custom_directory_set',
      desc: '',
      args: [],
    );
  }

  /// `已恢复默认目录`
  String get reset_to_default_directory {
    return Intl.message(
      '已恢复默认目录',
      name: 'reset_to_default_directory',
      desc: '',
      args: [],
    );
  }

  /// `创建目录失败`
  String get failed_to_create_directory {
    return Intl.message(
      '创建目录失败',
      name: 'failed_to_create_directory',
      desc: '',
      args: [],
    );
  }

  /// `设置自定义目录`
  String get set_custom_directory {
    return Intl.message(
      '设置自定义目录',
      name: 'set_custom_directory',
      desc: '',
      args: [],
    );
  }

  /// `恢复默认`
  String get reset_to_default {
    return Intl.message('恢复默认', name: 'reset_to_default', desc: '', args: []);
  }

  /// `正在使用自定义目录`
  String get using_custom_directory {
    return Intl.message(
      '正在使用自定义目录',
      name: 'using_custom_directory',
      desc: '',
      args: [],
    );
  }

  /// `正在使用默认目录`
  String get using_default_directory {
    return Intl.message(
      '正在使用默认目录',
      name: 'using_default_directory',
      desc: '',
      args: [],
    );
  }

  /// `正在移动文件...`
  String get moving_files {
    return Intl.message('正在移动文件...', name: 'moving_files', desc: '', args: []);
  }

  /// `已在使用此目录`
  String get already_using_this_directory {
    return Intl.message(
      '已在使用此目录',
      name: 'already_using_this_directory',
      desc: '',
      args: [],
    );
  }

  /// `{successCount} 个文件已移动，{failCount} 个失败`
  String files_moved_with_failures(Object successCount, Object failCount) {
    return Intl.message(
      '$successCount 个文件已移动，$failCount 个失败',
      name: 'files_moved_with_failures',
      desc: '',
      args: [successCount, failCount],
    );
  }

  /// `路径已更新，如需迁移文件请手动选择并移动。`
  String get please_manually_migrate_files {
    return Intl.message(
      '路径已更新，如需迁移文件请手动选择并移动。',
      name: 'please_manually_migrate_files',
      desc: '',
      args: [],
    );
  }

  /// `当前操作系统({os})不支持打开文件夹的操作。`
  String open_folder_unsupported_on_platform(Object os) {
    return Intl.message(
      '当前操作系统($os)不支持打开文件夹的操作。',
      name: 'open_folder_unsupported_on_platform',
      desc: '',
      args: [os],
    );
  }

  /// `删除完成`
  String get delete_finished {
    return Intl.message('删除完成', name: 'delete_finished', desc: '', args: []);
  }

  /// `删除文件失败：{error}`
  String failed_to_delete_file(Object error) {
    return Intl.message(
      '删除文件失败：$error',
      name: 'failed_to_delete_file',
      desc: '',
      args: [error],
    );
  }

  /// `文件夹路径为空。`
  String get open_folder_path_is_null {
    return Intl.message(
      '文件夹路径为空。',
      name: 'open_folder_path_is_null',
      desc: '',
      args: [],
    );
  }

  /// `文件夹不存在，正在创建空文件夹。`
  String get open_folder_creating_empty {
    return Intl.message(
      '文件夹不存在，正在创建空文件夹。',
      name: 'open_folder_creating_empty',
      desc: '',
      args: [],
    );
  }

  /// `空文件夹创建成功。`
  String get open_folder_created_success {
    return Intl.message(
      '空文件夹创建成功。',
      name: 'open_folder_created_success',
      desc: '',
      args: [],
    );
  }

  /// `空文件夹创建失败：{error}`
  String open_folder_create_failed(Object error) {
    return Intl.message(
      '空文件夹创建失败：$error',
      name: 'open_folder_create_failed',
      desc: '',
      args: [error],
    );
  }

  /// `升级 iOS 18+ 可使用这款权重，更快更省电`
  String get model_item_ios18_weight_hint {
    return Intl.message(
      '升级 iOS 18+ 可使用这款权重，更快更省电',
      name: 'model_item_ios18_weight_hint',
      desc: '',
      args: [],
    );
  }

  /// `TTS 正在运行，请等待其完成`
  String get tts_is_running_please_wait {
    return Intl.message(
      'TTS 正在运行，请等待其完成',
      name: 'tts_is_running_please_wait',
      desc: '',
      args: [],
    );
  }

  /// `请选择一个预设声音或录制您的声音`
  String get please_select_a_spk_or_a_wav_file {
    return Intl.message(
      '请选择一个预设声音或录制您的声音',
      name: 'please_select_a_spk_or_a_wav_file',
      desc: '',
      args: [],
    );
  }

  /// `请输入文本以生成语音`
  String get please_enter_text_to_generate_tts {
    return Intl.message(
      '请输入文本以生成语音',
      name: 'please_enter_text_to_generate_tts',
      desc: '',
      args: [],
    );
  }

  /// `检测到架构不匹配：当前应用 Build Architecture 为 {buildArchitecture}，但 Windows Operating System 为 {operatingSystemArchitecture}。请前往官方下载页下载匹配版本：{url}`
  String windows_architecture_mismatch_warning(
    Object buildArchitecture,
    Object operatingSystemArchitecture,
    Object url,
  ) {
    return Intl.message(
      '检测到架构不匹配：当前应用 Build Architecture 为 $buildArchitecture，但 Windows Operating System 为 $operatingSystemArchitecture。请前往官方下载页下载匹配版本：$url',
      name: 'windows_architecture_mismatch_warning',
      desc: '',
      args: [buildArchitecture, operatingSystemArchitecture, url],
    );
  }

  /// `架构不匹配`
  String get windows_architecture_mismatch_dialog_title {
    return Intl.message(
      '架构不匹配',
      name: 'windows_architecture_mismatch_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `当前应用 Build Architecture 为 {buildArchitecture}，但 Windows Operating System 为 {operatingSystemArchitecture}。\n\n请前往官方下载页下载匹配架构的可执行文件：\n{url}`
  String windows_architecture_mismatch_dialog_message(
    Object buildArchitecture,
    Object operatingSystemArchitecture,
    Object url,
  ) {
    return Intl.message(
      '当前应用 Build Architecture 为 $buildArchitecture，但 Windows Operating System 为 $operatingSystemArchitecture。\n\n请前往官方下载页下载匹配架构的可执行文件：\n$url',
      name: 'windows_architecture_mismatch_dialog_message',
      desc: '',
      args: [buildArchitecture, operatingSystemArchitecture, url],
    );
  }

  /// `打开官方下载页`
  String get open_official_download_page {
    return Intl.message(
      '打开官方下载页',
      name: 'open_official_download_page',
      desc: '',
      args: [],
    );
  }

  /// `模仿`
  String get mimic {
    return Intl.message('模仿', name: 'mimic', desc: '', args: []);
  }

  /// `提问`
  String get ask {
    return Intl.message('提问', name: 'ask', desc: '', args: []);
  }

  /// `RWKV 帮你问`
  String get question_generator {
    return Intl.message(
      'RWKV 帮你问',
      name: 'question_generator',
      desc: '',
      args: [],
    );
  }

  /// `不知道怎么开口更合适？让 RWKV 先帮你想一个吧。`
  String get question_generator_mock_description {
    return Intl.message(
      '不知道怎么开口更合适？让 RWKV 先帮你想一个吧。',
      name: 'question_generator_mock_description',
      desc: '',
      args: [],
    );
  }

  /// `一时想不到怎么问？让 RWKV 多帮你想几个问题吧。`
  String get question_generator_mock_batch_description {
    return Intl.message(
      '一时想不到怎么问？让 RWKV 多帮你想几个问题吧。',
      name: 'question_generator_mock_batch_description',
      desc: '',
      args: [],
    );
  }

  /// `选好上面的问题开头后，点一下生成，RWKV 会先帮你想一个可以直接提问的问题。`
  String get question_generator_empty_chat_hint {
    return Intl.message(
      '选好上面的问题开头后，点一下生成，RWKV 会先帮你想一个可以直接提问的问题。',
      name: 'question_generator_empty_chat_hint',
      desc: '',
      args: [],
    );
  }

  /// `选好上面的问题开头后，点一下生成，RWKV 会先帮你想几个可以直接提问的问题。`
  String get question_generator_empty_chat_batch_hint {
    return Intl.message(
      '选好上面的问题开头后，点一下生成，RWKV 会先帮你想几个可以直接提问的问题。',
      name: 'question_generator_empty_chat_batch_hint',
      desc: '',
      args: [],
    );
  }

  /// `点一下生成，RWKV 会顺着你选好的开头，帮你想出最多 {count} 个问题。`
  String question_generator_tap_generate_hint(Object count) {
    return Intl.message(
      '点一下生成，RWKV 会顺着你选好的开头，帮你想出最多 $count 个问题。',
      name: 'question_generator_tap_generate_hint',
      desc: '',
      args: [count],
    );
  }

  /// `切换语言后，上面可选的问题开头也会一起变化。挑一个顺手的开头，再让 RWKV 接着往下想就好。`
  String get question_generator_language_switched_hint {
    return Intl.message(
      '切换语言后，上面可选的问题开头也会一起变化。挑一个顺手的开头，再让 RWKV 接着往下想就好。',
      name: 'question_generator_language_switched_hint',
      desc: '',
      args: [],
    );
  }

  /// `点一点不同的问题开头，RWKV 会顺着这个开头继续帮你生成问题。你也可以直接改下面的输入框，写一个更符合你想法的开头。`
  String get question_generator_prefix_guide {
    return Intl.message(
      '点一点不同的问题开头，RWKV 会顺着这个开头继续帮你生成问题。你也可以直接改下面的输入框，写一个更符合你想法的开头。',
      name: 'question_generator_prefix_guide',
      desc: '',
      args: [],
    );
  }

  /// `问题前缀`
  String get question_generator_prefixes {
    return Intl.message(
      '问题前缀',
      name: 'question_generator_prefixes',
      desc: '',
      args: [],
    );
  }

  /// `生成数量`
  String get question_generator_count {
    return Intl.message(
      '生成数量',
      name: 'question_generator_count',
      desc: '',
      args: [],
    );
  }

  /// `在这里写下你想要的问题开头...`
  String get question_generator_prefix_input_placeholder {
    return Intl.message(
      '在这里写下你想要的问题开头...',
      name: 'question_generator_prefix_input_placeholder',
      desc: '',
      args: [],
    );
  }

  /// `如果留空，RWKV 会根据上下文生成问题`
  String get question_generator_context_prefix_input_placeholder {
    return Intl.message(
      '如果留空，RWKV 会根据上下文生成问题',
      name: 'question_generator_context_prefix_input_placeholder',
      desc: '',
      args: [],
    );
  }

  /// `请先输入一个问题前缀`
  String get question_generator_prefix_required {
    return Intl.message(
      '请先输入一个问题前缀',
      name: 'question_generator_prefix_required',
      desc: '',
      args: [],
    );
  }

  /// `点击已生成的问题，即可粘贴到对话输入框。`
  String get question_generator_question_action_guide {
    return Intl.message(
      '点击已生成的问题，即可粘贴到对话输入框。',
      name: 'question_generator_question_action_guide',
      desc: '',
      args: [],
    );
  }

  /// `我想让 RWKV 以这种语言提问...`
  String get question_language {
    return Intl.message(
      '我想让 RWKV 以这种语言提问...',
      name: 'question_language',
      desc: '',
      args: [],
    );
  }

  /// `前缀组`
  String get prefix_bank {
    return Intl.message('前缀组', name: 'prefix_bank', desc: '', args: []);
  }

  /// `前缀示例`
  String get prefix_examples {
    return Intl.message('前缀示例', name: 'prefix_examples', desc: '', args: []);
  }

  /// `生成的问题`
  String get generated_questions {
    return Intl.message(
      '生成的问题',
      name: 'generated_questions',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get english {
    return Intl.message('English', name: 'english', desc: '', args: []);
  }

  /// `日本語`
  String get japanese {
    return Intl.message('日本語', name: 'japanese', desc: '', args: []);
  }

  /// `한국어`
  String get korean {
    return Intl.message('한국어', name: 'korean', desc: '', args: []);
  }

  /// `Русский`
  String get russian {
    return Intl.message('Русский', name: 'russian', desc: '', args: []);
  }

  /// `API 服务器`
  String get api_server {
    return Intl.message('API 服务器', name: 'api_server', desc: '', args: []);
  }

  /// `启动 OpenAI 兼容的本地服务器`
  String get api_server_description {
    return Intl.message(
      '启动 OpenAI 兼容的本地服务器',
      name: 'api_server_description',
      desc: '',
      args: [],
    );
  }

  /// `端口`
  String get api_server_port {
    return Intl.message('端口', name: 'api_server_port', desc: '', args: []);
  }

  /// `启动服务器`
  String get api_server_start {
    return Intl.message('启动服务器', name: 'api_server_start', desc: '', args: []);
  }

  /// `停止服务器`
  String get api_server_stop {
    return Intl.message('停止服务器', name: 'api_server_stop', desc: '', args: []);
  }

  /// `服务器运行中`
  String get api_server_running {
    return Intl.message(
      '服务器运行中',
      name: 'api_server_running',
      desc: '',
      args: [],
    );
  }

  /// `服务器已停止`
  String get api_server_stopped {
    return Intl.message(
      '服务器已停止',
      name: 'api_server_stopped',
      desc: '',
      args: [],
    );
  }

  /// `服务器启动中`
  String get api_server_starting {
    return Intl.message(
      '服务器启动中',
      name: 'api_server_starting',
      desc: '',
      args: [],
    );
  }

  /// `服务器地址`
  String get api_server_url {
    return Intl.message('服务器地址', name: 'api_server_url', desc: '', args: []);
  }

  /// `请保持 App 在前台，并让电脑与手机连接同一 Wi-Fi`
  String get api_server_android_foreground_hint {
    return Intl.message(
      '请保持 App 在前台，并让电脑与手机连接同一 Wi-Fi',
      name: 'api_server_android_foreground_hint',
      desc: '',
      args: [],
    );
  }

  /// `未检测到可供电脑访问的局域网地址`
  String get api_server_no_lan_address {
    return Intl.message(
      '未检测到可供电脑访问的局域网地址',
      name: 'api_server_no_lan_address',
      desc: '',
      args: [],
    );
  }

  /// `请先选择一个聊天模型`
  String get api_server_select_model_first {
    return Intl.message(
      '请先选择一个聊天模型',
      name: 'api_server_select_model_first',
      desc: '',
      args: [],
    );
  }

  /// `请求数`
  String get api_server_request_count {
    return Intl.message(
      '请求数',
      name: 'api_server_request_count',
      desc: '',
      args: [],
    );
  }

  /// `打开控制面板`
  String get api_server_open_dashboard {
    return Intl.message(
      '打开控制面板',
      name: 'api_server_open_dashboard',
      desc: '',
      args: [],
    );
  }

  /// `使用示例`
  String get api_server_curl_hint {
    return Intl.message(
      '使用示例',
      name: 'api_server_curl_hint',
      desc: '',
      args: [],
    );
  }

  /// `未加载模型`
  String get api_server_no_model {
    return Intl.message(
      '未加载模型',
      name: 'api_server_no_model',
      desc: '',
      args: [],
    );
  }

  /// `请求日志`
  String get api_server_logs {
    return Intl.message('请求日志', name: 'api_server_logs', desc: '', args: []);
  }

  /// `当前请求: 有`
  String get api_server_active_request_yes {
    return Intl.message(
      '当前请求: 有',
      name: 'api_server_active_request_yes',
      desc: '',
      args: [],
    );
  }

  /// `当前请求: 无`
  String get api_server_active_request_no {
    return Intl.message(
      '当前请求: 无',
      name: 'api_server_active_request_no',
      desc: '',
      args: [],
    );
  }

  /// `对话测试`
  String get api_server_chat_test {
    return Intl.message(
      '对话测试',
      name: 'api_server_chat_test',
      desc: '',
      args: [],
    );
  }

  /// `发送一条消息来测试 API`
  String get api_server_chat_empty_hint {
    return Intl.message(
      '发送一条消息来测试 API',
      name: 'api_server_chat_empty_hint',
      desc: '',
      args: [],
    );
  }

  /// `输入消息...`
  String get api_server_chat_input_hint {
    return Intl.message(
      '输入消息...',
      name: 'api_server_chat_input_hint',
      desc: '',
      args: [],
    );
  }

  /// `发送`
  String get api_server_send {
    return Intl.message('发送', name: 'api_server_send', desc: '', args: []);
  }

  /// `API 文档`
  String get api_server_docs {
    return Intl.message('API 文档', name: 'api_server_docs', desc: '', args: []);
  }

  /// `错误: {error}`
  String api_server_chat_error(Object error) {
    return Intl.message(
      '错误: $error',
      name: 'api_server_chat_error',
      desc: '',
      args: [error],
    );
  }

  /// `API 服务器已在端口 {port} 启动`
  String api_server_started_on_port(Object port) {
    return Intl.message(
      'API 服务器已在端口 $port 启动',
      name: 'api_server_started_on_port',
      desc: '',
      args: [port],
    );
  }

  /// `API 服务器启动失败: {error}`
  String api_server_failed_to_start(Object error) {
    return Intl.message(
      'API 服务器启动失败: $error',
      name: 'api_server_failed_to_start',
      desc: '',
      args: [error],
    );
  }

  /// `已停止当前请求`
  String get api_server_active_request_stopped {
    return Intl.message(
      '已停止当前请求',
      name: 'api_server_active_request_stopped',
      desc: '',
      args: [],
    );
  }

  /// `当前没有进行中的请求`
  String get api_server_no_active_request {
    return Intl.message(
      '当前没有进行中的请求',
      name: 'api_server_no_active_request',
      desc: '',
      args: [],
    );
  }

  /// `问题`
  String get question {
    return Intl.message('问题', name: 'question', desc: '', args: []);
  }

  /// `多问题并行`
  String get multi_question_title {
    return Intl.message(
      '多问题并行',
      name: 'multi_question_title',
      desc: '',
      args: [],
    );
  }

  /// `同时提问多个问题，并行获取回答`
  String get multi_question_entry_detail {
    return Intl.message(
      '同时提问多个问题，并行获取回答',
      name: 'multi_question_entry_detail',
      desc: '',
      args: [],
    );
  }

  /// `输入你的问题...`
  String get multi_question_input_hint {
    return Intl.message(
      '输入你的问题...',
      name: 'multi_question_input_hint',
      desc: '',
      args: [],
    );
  }

  /// `暂无回答`
  String get multi_question_no_answer {
    return Intl.message(
      '暂无回答',
      name: 'multi_question_no_answer',
      desc: '',
      args: [],
    );
  }

  /// `继续对话`
  String get multi_question_continue {
    return Intl.message(
      '继续对话',
      name: 'multi_question_continue',
      desc: '',
      args: [],
    );
  }

  /// `全部发送`
  String get multi_question_send_all {
    return Intl.message(
      '全部发送',
      name: 'multi_question_send_all',
      desc: '',
      args: [],
    );
  }

  /// `启用系统代理`
  String get enable_system_proxy {
    return Intl.message(
      '启用系统代理',
      name: 'enable_system_proxy',
      desc: '',
      args: [],
    );
  }

  /// `其他设置`
  String get other_settings {
    return Intl.message('其他设置', name: 'other_settings', desc: '', args: []);
  }

  /// `并行推理 UI Benchmark`
  String get fake_batch_inference_benchmark {
    return Intl.message(
      '并行推理 UI Benchmark',
      name: 'fake_batch_inference_benchmark',
      desc: '',
      args: [],
    );
  }

  /// `Albatross Chat`
  String get albatross_chat {
    return Intl.message(
      'Albatross Chat',
      name: 'albatross_chat',
      desc: '',
      args: [],
    );
  }

  /// `使用本地 Albatross CUDA 后端聊天`
  String get albatross_chat_description {
    return Intl.message(
      '使用本地 Albatross CUDA 后端聊天',
      name: 'albatross_chat_description',
      desc: '',
      args: [],
    );
  }

  /// `Host`
  String get albatross_host {
    return Intl.message('Host', name: 'albatross_host', desc: '', args: []);
  }

  /// `端口`
  String get albatross_port {
    return Intl.message('端口', name: 'albatross_port', desc: '', args: []);
  }

  /// `程序`
  String get albatross_binary {
    return Intl.message('程序', name: 'albatross_binary', desc: '', args: []);
  }

  /// `模型`
  String get albatross_model {
    return Intl.message('模型', name: 'albatross_model', desc: '', args: []);
  }

  /// `词表`
  String get albatross_tokenizer {
    return Intl.message('词表', name: 'albatross_tokenizer', desc: '', args: []);
  }

  /// `拖入 exe、PTH、词表或模型文件夹`
  String get albatross_drop_files {
    return Intl.message(
      '拖入 exe、PTH、词表或模型文件夹',
      name: 'albatross_drop_files',
      desc: '',
      args: [],
    );
  }

  /// `下载程序`
  String get albatross_download_binary {
    return Intl.message(
      '下载程序',
      name: 'albatross_download_binary',
      desc: '',
      args: [],
    );
  }

  /// `选择程序`
  String get albatross_pick_binary {
    return Intl.message(
      '选择程序',
      name: 'albatross_pick_binary',
      desc: '',
      args: [],
    );
  }

  /// `使用已下载 PTH`
  String get albatross_use_downloaded_pth {
    return Intl.message(
      '使用已下载 PTH',
      name: 'albatross_use_downloaded_pth',
      desc: '',
      args: [],
    );
  }

  /// `选择 PTH`
  String get albatross_pick_pth {
    return Intl.message(
      '选择 PTH',
      name: 'albatross_pick_pth',
      desc: '',
      args: [],
    );
  }

  /// `选择模型文件夹`
  String get albatross_pick_model_folder {
    return Intl.message(
      '选择模型文件夹',
      name: 'albatross_pick_model_folder',
      desc: '',
      args: [],
    );
  }

  /// `下载词表`
  String get albatross_download_tokenizer {
    return Intl.message(
      '下载词表',
      name: 'albatross_download_tokenizer',
      desc: '',
      args: [],
    );
  }

  /// `选择词表`
  String get albatross_pick_tokenizer {
    return Intl.message(
      '选择词表',
      name: 'albatross_pick_tokenizer',
      desc: '',
      args: [],
    );
  }

  /// `启动并进入聊天`
  String get albatross_start_chat {
    return Intl.message(
      '启动并进入聊天',
      name: 'albatross_start_chat',
      desc: '',
      args: [],
    );
  }

  /// `连接中`
  String get albatross_connecting {
    return Intl.message(
      '连接中',
      name: 'albatross_connecting',
      desc: '',
      args: [],
    );
  }

  /// `已连接 Albatross`
  String get albatross_connected {
    return Intl.message(
      '已连接 Albatross',
      name: 'albatross_connected',
      desc: '',
      args: [],
    );
  }

  /// `未连接 Albatross`
  String get albatross_not_connected {
    return Intl.message(
      '未连接 Albatross',
      name: 'albatross_not_connected',
      desc: '',
      args: [],
    );
  }

  /// `未选择`
  String get albatross_not_selected {
    return Intl.message(
      '未选择',
      name: 'albatross_not_selected',
      desc: '',
      args: [],
    );
  }

  /// `没有已下载的 PTH 模型`
  String get albatross_no_downloaded_pth {
    return Intl.message(
      '没有已下载的 PTH 模型',
      name: 'albatross_no_downloaded_pth',
      desc: '',
      args: [],
    );
  }

  /// `选择已下载 PTH`
  String get albatross_select_downloaded_pth {
    return Intl.message(
      '选择已下载 PTH',
      name: 'albatross_select_downloaded_pth',
      desc: '',
      args: [],
    );
  }

  /// `缺少 Albatross 程序下载配置`
  String get albatross_binary_config_missing {
    return Intl.message(
      '缺少 Albatross 程序下载配置',
      name: 'albatross_binary_config_missing',
      desc: '',
      args: [],
    );
  }

  /// `缺少 Albatross 词表下载配置`
  String get albatross_tokenizer_config_missing {
    return Intl.message(
      '缺少 Albatross 词表下载配置',
      name: 'albatross_tokenizer_config_missing',
      desc: '',
      args: [],
    );
  }

  /// `请先选择 Albatross 程序`
  String get albatross_binary_required {
    return Intl.message(
      '请先选择 Albatross 程序',
      name: 'albatross_binary_required',
      desc: '',
      args: [],
    );
  }

  /// `请先选择 PTH 模型`
  String get albatross_model_required {
    return Intl.message(
      '请先选择 PTH 模型',
      name: 'albatross_model_required',
      desc: '',
      args: [],
    );
  }

  /// `请先选择词表`
  String get albatross_tokenizer_required {
    return Intl.message(
      '请先选择词表',
      name: 'albatross_tokenizer_required',
      desc: '',
      args: [],
    );
  }

  /// `Albatross 服务未运行`
  String get albatross_service_not_running {
    return Intl.message(
      'Albatross 服务未运行',
      name: 'albatross_service_not_running',
      desc: '',
      args: [],
    );
  }

  /// `Runtime 管理`
  String get albatross_runtime_management {
    return Intl.message(
      'Runtime 管理',
      name: 'albatross_runtime_management',
      desc: '',
      args: [],
    );
  }

  /// `由 RWKV Chat 启动`
  String get albatross_launched_by_app {
    return Intl.message(
      '由 RWKV Chat 启动',
      name: 'albatross_launched_by_app',
      desc: '',
      args: [],
    );
  }

  /// `外部服务`
  String get albatross_external_service {
    return Intl.message(
      '外部服务',
      name: 'albatross_external_service',
      desc: '',
      args: [],
    );
  }

  /// `退出码`
  String get albatross_exit_code {
    return Intl.message('退出码', name: 'albatross_exit_code', desc: '', args: []);
  }

  /// `服务地址`
  String get albatross_endpoint {
    return Intl.message('服务地址', name: 'albatross_endpoint', desc: '', args: []);
  }

  /// `最近错误`
  String get albatross_last_error {
    return Intl.message(
      '最近错误',
      name: 'albatross_last_error',
      desc: '',
      args: [],
    );
  }

  /// `进入聊天`
  String get albatross_enter_chat {
    return Intl.message(
      '进入聊天',
      name: 'albatross_enter_chat',
      desc: '',
      args: [],
    );
  }

  /// `检查服务`
  String get albatross_probe_service {
    return Intl.message(
      '检查服务',
      name: 'albatross_probe_service',
      desc: '',
      args: [],
    );
  }

  /// `重启 Runtime`
  String get albatross_restart_runtime {
    return Intl.message(
      '重启 Runtime',
      name: 'albatross_restart_runtime',
      desc: '',
      args: [],
    );
  }

  /// `停止 Runtime`
  String get albatross_stop_runtime {
    return Intl.message(
      '停止 Runtime',
      name: 'albatross_stop_runtime',
      desc: '',
      args: [],
    );
  }

  /// `当前电脑`
  String get albatross_system_info {
    return Intl.message(
      '当前电脑',
      name: 'albatross_system_info',
      desc: '',
      args: [],
    );
  }

  /// `CUDA 后端可用`
  String get albatross_compatibility_ok {
    return Intl.message(
      'CUDA 后端可用',
      name: 'albatross_compatibility_ok',
      desc: '',
      args: [],
    );
  }

  /// `未确认 CUDA 兼容性`
  String get albatross_compatibility_warning {
    return Intl.message(
      '未确认 CUDA 兼容性',
      name: 'albatross_compatibility_warning',
      desc: '',
      args: [],
    );
  }

  /// `刷新 CUDA 信息`
  String get albatross_refresh_cuda_info {
    return Intl.message(
      '刷新 CUDA 信息',
      name: 'albatross_refresh_cuda_info',
      desc: '',
      args: [],
    );
  }

  /// `暂未检测到 CUDA 信息`
  String get albatross_cuda_not_detected {
    return Intl.message(
      '暂未检测到 CUDA 信息',
      name: 'albatross_cuda_not_detected',
      desc: '',
      args: [],
    );
  }

  /// `启动配置`
  String get albatross_launch_config {
    return Intl.message(
      '启动配置',
      name: 'albatross_launch_config',
      desc: '',
      args: [],
    );
  }

  /// `Host 和端口会用于连接本地 Albatross 服务，运行中不可修改`
  String get albatross_launch_config_hint {
    return Intl.message(
      'Host 和端口会用于连接本地 Albatross 服务，运行中不可修改',
      name: 'albatross_launch_config_hint',
      desc: '',
      args: [],
    );
  }

  /// `Runtime、词表与 PTH 模型`
  String get albatross_runtime_assets {
    return Intl.message(
      'Runtime、词表与 PTH 模型',
      name: 'albatross_runtime_assets',
      desc: '',
      args: [],
    );
  }

  /// `请从本地选择程序、词表和 PTH 模型`
  String get albatross_runtime_assets_hint {
    return Intl.message(
      '请从本地选择程序、词表和 PTH 模型',
      name: 'albatross_runtime_assets_hint',
      desc: '',
      args: [],
    );
  }

  /// `Binary 可能需要根据你的机器环境自行编译。我们推荐你使用本地 AI Agent 编译对应的 Binary。`
  String get albatross_binary_compile_hint {
    return Intl.message(
      'Binary 可能需要根据你的机器环境自行编译。我们推荐你使用本地 AI Agent 编译对应的 Binary。',
      name: 'albatross_binary_compile_hint',
      desc: '',
      args: [],
    );
  }

  /// `Binary 和 Tokenizer 来源`
  String get albatross_binary_tokenizer_source {
    return Intl.message(
      'Binary 和 Tokenizer 来源',
      name: 'albatross_binary_tokenizer_source',
      desc: '',
      args: [],
    );
  }

  /// `PTH 文件来源`
  String get albatross_pth_source {
    return Intl.message(
      'PTH 文件来源',
      name: 'albatross_pth_source',
      desc: '',
      args: [],
    );
  }

  /// `无法打开资源链接`
  String get albatross_open_resource_failed {
    return Intl.message(
      '无法打开资源链接',
      name: 'albatross_open_resource_failed',
      desc: '',
      args: [],
    );
  }

  /// `PTH 模型`
  String get albatross_model_management {
    return Intl.message(
      'PTH 模型',
      name: 'albatross_model_management',
      desc: '',
      args: [],
    );
  }

  /// `暂无可用 PTH 模型，可选择本地 PTH 文件`
  String get albatross_no_pth_candidates {
    return Intl.message(
      '暂无可用 PTH 模型，可选择本地 PTH 文件',
      name: 'albatross_no_pth_candidates',
      desc: '',
      args: [],
    );
  }

  /// `已选择`
  String get albatross_selected_model {
    return Intl.message(
      '已选择',
      name: 'albatross_selected_model',
      desc: '',
      args: [],
    );
  }

  /// `选择此模型`
  String get albatross_select_this_model {
    return Intl.message(
      '选择此模型',
      name: 'albatross_select_this_model',
      desc: '',
      args: [],
    );
  }

  /// `运行参数`
  String get albatross_parameters {
    return Intl.message(
      '运行参数',
      name: 'albatross_parameters',
      desc: '',
      args: [],
    );
  }

  /// `Albatross 当前沿用聊天页的采样参数`
  String get albatross_parameter_hint {
    return Intl.message(
      'Albatross 当前沿用聊天页的采样参数',
      name: 'albatross_parameter_hint',
      desc: '',
      args: [],
    );
  }

  /// `运行日志`
  String get albatross_runtime_logs {
    return Intl.message(
      '运行日志',
      name: 'albatross_runtime_logs',
      desc: '',
      args: [],
    );
  }

  /// `启动命令`
  String get albatross_launch_command {
    return Intl.message(
      '启动命令',
      name: 'albatross_launch_command',
      desc: '',
      args: [],
    );
  }

  /// `暂无日志`
  String get albatross_no_logs {
    return Intl.message('暂无日志', name: 'albatross_no_logs', desc: '', args: []);
  }

  /// `检查中`
  String get albatross_checking_service {
    return Intl.message(
      '检查中',
      name: 'albatross_checking_service',
      desc: '',
      args: [],
    );
  }

  /// `复制全部日志`
  String get albatross_copy_all_logs {
    return Intl.message(
      '复制全部日志',
      name: 'albatross_copy_all_logs',
      desc: '',
      args: [],
    );
  }

  /// `导出日志为 .txt`
  String get albatross_export_logs_txt {
    return Intl.message(
      '导出日志为 .txt',
      name: 'albatross_export_logs_txt',
      desc: '',
      args: [],
    );
  }

  /// `缺少运行时 DLL：{dlls}\n请使用完整的 Albatross bundle，并确保 lib 文件夹与程序在同一目录下`
  String albatross_missing_runtime_dlls(Object dlls) {
    return Intl.message(
      '缺少运行时 DLL：$dlls\n请使用完整的 Albatross bundle，并确保 lib 文件夹与程序在同一目录下',
      name: 'albatross_missing_runtime_dlls',
      desc: '',
      args: [dlls],
    );
  }

  /// `请检查已高亮的 Albatross 设置区域`
  String get albatross_preflight_failed {
    return Intl.message(
      '请检查已高亮的 Albatross 设置区域',
      name: 'albatross_preflight_failed',
      desc: '',
      args: [],
    );
  }

  /// `Albatross 目前处于非常早期的迭代开发阶段。页面展示与可用功能会持续调整，部分平台暂时仅提供配置、查看和日志等辅助能力。`
  String get albatross_early_stage_notice {
    return Intl.message(
      'Albatross 目前处于非常早期的迭代开发阶段。页面展示与可用功能会持续调整，部分平台暂时仅提供配置、查看和日志等辅助能力。',
      name: 'albatross_early_stage_notice',
      desc: '',
      args: [],
    );
  }

  /// `当前 Albatross 后端暂不支持此功能`
  String get albatross_backend_unsupported {
    return Intl.message(
      '当前 Albatross 后端暂不支持此功能',
      name: 'albatross_backend_unsupported',
      desc: '',
      args: [],
    );
  }

  /// `{count} 个页面 · {backend}`
  String web_demo_pages_status(Object count, Object backend) {
    return Intl.message(
      '$count 个页面 · $backend',
      name: 'web_demo_pages_status',
      desc: '',
      args: [count, backend],
    );
  }

  /// `生成 HTML 网格`
  String get web_demo_generate_html_grid {
    return Intl.message(
      '生成 HTML 网格',
      name: 'web_demo_generate_html_grid',
      desc: '',
      args: [],
    );
  }

  /// `最大 Token 数`
  String get web_demo_max_tokens {
    return Intl.message(
      '最大 Token 数',
      name: 'web_demo_max_tokens',
      desc: '',
      args: [],
    );
  }

  /// `预览缩放 %`
  String get web_demo_preview_scale_percent {
    return Intl.message(
      '预览缩放 %',
      name: 'web_demo_preview_scale_percent',
      desc: '',
      args: [],
    );
  }

  /// `预览滚动秒数`
  String get web_demo_preview_scroll_seconds {
    return Intl.message(
      '预览滚动秒数',
      name: 'web_demo_preview_scroll_seconds',
      desc: '',
      args: [],
    );
  }

  /// `温度`
  String get web_demo_temperature {
    return Intl.message('温度', name: 'web_demo_temperature', desc: '', args: []);
  }

  /// `Top P`
  String get web_demo_top_p {
    return Intl.message('Top P', name: 'web_demo_top_p', desc: '', args: []);
  }

  /// `存在惩罚`
  String get web_demo_presence_penalty {
    return Intl.message(
      '存在惩罚',
      name: 'web_demo_presence_penalty',
      desc: '',
      args: [],
    );
  }

  /// `计数惩罚`
  String get web_demo_count_penalty {
    return Intl.message(
      '计数惩罚',
      name: 'web_demo_count_penalty',
      desc: '',
      args: [],
    );
  }

  /// `惩罚衰减`
  String get web_demo_penalty_decay {
    return Intl.message(
      '惩罚衰减',
      name: 'web_demo_penalty_decay',
      desc: '',
      args: [],
    );
  }

  /// `自定义提示词`
  String get web_demo_custom_prompt {
    return Intl.message(
      '自定义提示词',
      name: 'web_demo_custom_prompt',
      desc: '',
      args: [],
    );
  }

  /// `森林动物与汽车的 3D 动画`
  String get web_demo_preset_animation {
    return Intl.message(
      '森林动物与汽车的 3D 动画',
      name: 'web_demo_preset_animation',
      desc: '',
      args: [],
    );
  }

  /// `SaaS 仪表盘`
  String get web_demo_preset_dashboard {
    return Intl.message(
      'SaaS 仪表盘',
      name: 'web_demo_preset_dashboard',
      desc: '',
      args: [],
    );
  }

  /// `产品页面`
  String get web_demo_preset_product {
    return Intl.message(
      '产品页面',
      name: 'web_demo_preset_product',
      desc: '',
      args: [],
    );
  }

  /// `描述要生成的网页...`
  String get web_demo_prompt_hint {
    return Intl.message(
      '描述要生成的网页...',
      name: 'web_demo_prompt_hint',
      desc: '',
      args: [],
    );
  }

  /// `已将选中的 HTML 添加到下一次请求。`
  String get web_demo_html_attached {
    return Intl.message(
      '已将选中的 HTML 添加到下一次请求。',
      name: 'web_demo_html_attached',
      desc: '',
      args: [],
    );
  }

  /// `云端`
  String get web_demo_cloud {
    return Intl.message('云端', name: 'web_demo_cloud', desc: '', args: []);
  }

  /// `未配置密钥`
  String get web_demo_no_key {
    return Intl.message('未配置密钥', name: 'web_demo_no_key', desc: '', args: []);
  }

  /// `并发数`
  String get web_demo_concurrency {
    return Intl.message(
      '并发数',
      name: 'web_demo_concurrency',
      desc: '',
      args: [],
    );
  }

  /// `生成 HTML 网格来比较候选结果。`
  String get web_demo_empty_title {
    return Intl.message(
      '生成 HTML 网格来比较候选结果。',
      name: 'web_demo_empty_title',
      desc: '',
      args: [],
    );
  }

  /// `暂无已生成页面。`
  String get web_demo_empty_description {
    return Intl.message(
      '暂无已生成页面。',
      name: 'web_demo_empty_description',
      desc: '',
      args: [],
    );
  }

  /// `{tokens} tokens，{bytes} bytes`
  String web_demo_tokens_and_bytes(Object tokens, Object bytes) {
    return Intl.message(
      '$tokens tokens，$bytes bytes',
      name: 'web_demo_tokens_and_bytes',
      desc: '',
      args: [tokens, bytes],
    );
  }

  /// `复制结果`
  String get web_demo_copy_result {
    return Intl.message(
      '复制结果',
      name: 'web_demo_copy_result',
      desc: '',
      args: [],
    );
  }

  /// `查看源代码`
  String get web_demo_view_source {
    return Intl.message(
      '查看源代码',
      name: 'web_demo_view_source',
      desc: '',
      args: [],
    );
  }

  /// `继续编辑`
  String get web_demo_continue_editing {
    return Intl.message(
      '继续编辑',
      name: 'web_demo_continue_editing',
      desc: '',
      args: [],
    );
  }

  /// `保存 HTML`
  String get web_demo_save_html {
    return Intl.message(
      '保存 HTML',
      name: 'web_demo_save_html',
      desc: '',
      args: [],
    );
  }

  /// `在浏览器中打开`
  String get web_demo_open_in_browser {
    return Intl.message(
      '在浏览器中打开',
      name: 'web_demo_open_in_browser',
      desc: '',
      args: [],
    );
  }

  /// `网页 {index}`
  String web_demo_result_label(Object index) {
    return Intl.message(
      '网页 $index',
      name: 'web_demo_result_label',
      desc: '',
      args: [index],
    );
  }

  /// `正在等待首批 Token...`
  String get web_demo_waiting_for_first_tokens {
    return Intl.message(
      '正在等待首批 Token...',
      name: 'web_demo_waiting_for_first_tokens',
      desc: '',
      args: [],
    );
  }

  /// `等待中`
  String get web_demo_status_waiting {
    return Intl.message(
      '等待中',
      name: 'web_demo_status_waiting',
      desc: '',
      args: [],
    );
  }

  /// `解析中`
  String get web_demo_status_parsing {
    return Intl.message(
      '解析中',
      name: 'web_demo_status_parsing',
      desc: '',
      args: [],
    );
  }

  /// `已完成`
  String get web_demo_status_complete {
    return Intl.message(
      '已完成',
      name: 'web_demo_status_complete',
      desc: '',
      args: [],
    );
  }

  /// `实时`
  String get web_demo_status_live {
    return Intl.message('实时', name: 'web_demo_status_live', desc: '', args: []);
  }

  /// `正在等待 HTML 文档`
  String get web_demo_waiting_for_html_document {
    return Intl.message(
      '正在等待 HTML 文档',
      name: 'web_demo_waiting_for_html_document',
      desc: '',
      args: [],
    );
  }

  /// `当前平台无法使用内嵌预览。`
  String get web_demo_inline_preview_unavailable {
    return Intl.message(
      '当前平台无法使用内嵌预览。',
      name: 'web_demo_inline_preview_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `{label} 源代码`
  String web_demo_source_title(Object label) {
    return Intl.message(
      '$label 源代码',
      name: 'web_demo_source_title',
      desc: '',
      args: [label],
    );
  }

  /// `尚未配置官方 Web Demo 接口密钥`
  String get web_demo_endpoint_key_missing {
    return Intl.message(
      '尚未配置官方 Web Demo 接口密钥',
      name: 'web_demo_endpoint_key_missing',
      desc: '',
      args: [],
    );
  }

  /// `未找到 HTML`
  String get web_demo_no_html_found {
    return Intl.message(
      '未找到 HTML',
      name: 'web_demo_no_html_found',
      desc: '',
      args: [],
    );
  }

  /// `HTML 上下文已就绪`
  String get web_demo_html_context_ready {
    return Intl.message(
      'HTML 上下文已就绪',
      name: 'web_demo_html_context_ready',
      desc: '',
      args: [],
    );
  }

  /// `HTML 已保存`
  String get web_demo_html_saved {
    return Intl.message(
      'HTML 已保存',
      name: 'web_demo_html_saved',
      desc: '',
      args: [],
    );
  }

  /// `没有可复制的源代码`
  String get web_demo_no_source_to_copy {
    return Intl.message(
      '没有可复制的源代码',
      name: 'web_demo_no_source_to_copy',
      desc: '',
      args: [],
    );
  }

  /// `结果已复制`
  String get web_demo_result_copied {
    return Intl.message(
      '结果已复制',
      name: 'web_demo_result_copied',
      desc: '',
      args: [],
    );
  }

  /// `打开 HTML 失败`
  String get web_demo_failed_to_open_html {
    return Intl.message(
      '打开 HTML 失败',
      name: 'web_demo_failed_to_open_html',
      desc: '',
      args: [],
    );
  }

  /// `Web Demo 失败：{error}`
  String web_demo_failed(Object error) {
    return Intl.message(
      'Web Demo 失败：$error',
      name: 'web_demo_failed',
      desc: '',
      args: [error],
    );
  }

  /// `RWKV Lightning 响应中没有内容`
  String get web_demo_response_missing_content {
    return Intl.message(
      'RWKV Lightning 响应中没有内容',
      name: 'web_demo_response_missing_content',
      desc: '',
      args: [],
    );
  }

  /// `官方云端 {model}`
  String web_demo_backend_official_cloud(Object model) {
    return Intl.message(
      '官方云端 $model',
      name: 'web_demo_backend_official_cloud',
      desc: '',
      args: [model],
    );
  }

  /// `本地 Albatross`
  String get web_demo_backend_local_albatross {
    return Intl.message(
      '本地 Albatross',
      name: 'web_demo_backend_local_albatross',
      desc: '',
      args: [],
    );
  }

  /// `本地 RWKV Mobile`
  String get web_demo_backend_local_rwkv_mobile {
    return Intl.message(
      '本地 RWKV Mobile',
      name: 'web_demo_backend_local_rwkv_mobile',
      desc: '',
      args: [],
    );
  }

  /// `Agent 能力评测`
  String get agent_test {
    return Intl.message('Agent 能力评测', name: 'agent_test', desc: '', args: []);
  }

  /// `受限评测沙箱`
  String get agent_eval_sandbox_title {
    return Intl.message(
      '受限评测沙箱',
      name: 'agent_eval_sandbox_title',
      desc: '',
      args: [],
    );
  }

  /// `评测文件仅保存在内存中。文件执行、测试、AWK、权限和定时任务均为确定性模拟。Lua 在可终止的独立 Isolate 中运行，限时 2 秒，无法访问网络、宿主文件、系统命令、模块或调试 API。这里提供进程隔离，不提供严格的内存配额。`
  String get agent_eval_sandbox_description {
    return Intl.message(
      '评测文件仅保存在内存中。文件执行、测试、AWK、权限和定时任务均为确定性模拟。Lua 在可终止的独立 Isolate 中运行，限时 2 秒，无法访问网络、宿主文件、系统命令、模块或调试 API。这里提供进程隔离，不提供严格的内存配额。',
      name: 'agent_eval_sandbox_description',
      desc: '',
      args: [],
    );
  }

  /// `用例`
  String get agent_eval_case {
    return Intl.message('用例', name: 'agent_eval_case', desc: '', args: []);
  }

  /// `评分模式`
  String get agent_eval_mode {
    return Intl.message('评分模式', name: 'agent_eval_mode', desc: '', args: []);
  }

  /// `严格`
  String get agent_eval_mode_strict {
    return Intl.message(
      '严格',
      name: 'agent_eval_mode_strict',
      desc: '',
      args: [],
    );
  }

  /// `辅助`
  String get agent_eval_mode_assisted {
    return Intl.message(
      '辅助',
      name: 'agent_eval_mode_assisted',
      desc: '',
      args: [],
    );
  }

  /// `按模型原始行为评分。宿主修复、类型转换、截断或强制工具调用都会导致严格评分失败。`
  String get agent_eval_mode_strict_description {
    return Intl.message(
      '按模型原始行为评分。宿主修复、类型转换、截断或强制工具调用都会导致严格评分失败。',
      name: 'agent_eval_mode_strict_description',
      desc: '',
      args: [],
    );
  }

  /// `允许带审计记录的宿主修复，用于诊断，同时报告严格分和辅助分。`
  String get agent_eval_mode_assisted_description {
    return Intl.message(
      '允许带审计记录的宿主修复，用于诊断，同时报告严格分和辅助分。',
      name: 'agent_eval_mode_assisted_description',
      desc: '',
      args: [],
    );
  }

  /// `重复次数`
  String get agent_eval_repeats {
    return Intl.message('重复次数', name: 'agent_eval_repeats', desc: '', args: []);
  }

  /// `运行全部`
  String get agent_eval_run_all {
    return Intl.message('运行全部', name: 'agent_eval_run_all', desc: '', args: []);
  }

  /// `导出报告`
  String get agent_eval_export {
    return Intl.message('导出报告', name: 'agent_eval_export', desc: '', args: []);
  }

  /// `正在运行 {current}/{total} · {name}`
  String agent_eval_running(Object current, Object total, Object name) {
    return Intl.message(
      '正在运行 $current/$total · $name',
      name: 'agent_eval_running',
      desc: '',
      args: [current, total, name],
    );
  }

  /// `已完成 {completed}/{total} · 通过 {passed} · 失败 {failed} · 无效 {invalid}`
  String agent_eval_completed(
    Object completed,
    Object total,
    Object passed,
    Object failed,
    Object invalid,
  ) {
    return Intl.message(
      '已完成 $completed/$total · 通过 $passed · 失败 $failed · 无效 $invalid',
      name: 'agent_eval_completed',
      desc: '',
      args: [completed, total, passed, failed, invalid],
    );
  }

  /// `工具：{tools}`
  String agent_eval_tools(Object tools) {
    return Intl.message(
      '工具：$tools',
      name: 'agent_eval_tools',
      desc: '',
      args: [tools],
    );
  }

  /// `第 {turn} 轮 · {title}`
  String agent_eval_turn(Object turn, Object title) {
    return Intl.message(
      '第 $turn 轮 · $title',
      name: 'agent_eval_turn',
      desc: '',
      args: [turn, title],
    );
  }

  /// `通过`
  String get agent_eval_strict_pass {
    return Intl.message(
      '通过',
      name: 'agent_eval_strict_pass',
      desc: '',
      args: [],
    );
  }

  /// `辅助后通过`
  String get agent_eval_assisted_pass {
    return Intl.message(
      '辅助后通过',
      name: 'agent_eval_assisted_pass',
      desc: '',
      args: [],
    );
  }

  /// `失败`
  String get agent_eval_fail {
    return Intl.message('失败', name: 'agent_eval_fail', desc: '', args: []);
  }

  /// `无效`
  String get agent_eval_invalid {
    return Intl.message('无效', name: 'agent_eval_invalid', desc: '', args: []);
  }

  /// `尚无可用的 Agent 能力评测报告`
  String get agent_eval_no_report {
    return Intl.message(
      '尚无可用的 Agent 能力评测报告',
      name: 'agent_eval_no_report',
      desc: '',
      args: [],
    );
  }

  /// `导出 Agent 能力评测报告`
  String get agent_eval_export_title {
    return Intl.message(
      '导出 Agent 能力评测报告',
      name: 'agent_eval_export_title',
      desc: '',
      args: [],
    );
  }

  /// `Agent 能力评测无法识别当前聊天模型`
  String get agent_eval_active_model_unknown {
    return Intl.message(
      'Agent 能力评测无法识别当前聊天模型',
      name: 'agent_eval_active_model_unknown',
      desc: '',
      args: [],
    );
  }

  /// `真实本地 Agent 文件操作仅在 Windows Debug App 中可用`
  String get agent_local_windows_debug_only {
    return Intl.message(
      '真实本地 Agent 文件操作仅在 Windows Debug App 中可用',
      name: 'agent_local_windows_debug_only',
      desc: '',
      args: [],
    );
  }

  /// `选择 Agent 工作区`
  String get agent_local_select_workspace {
    return Intl.message(
      '选择 Agent 工作区',
      name: 'agent_local_select_workspace',
      desc: '',
      args: [],
    );
  }

  /// `已为当前 App 会话授权工作区`
  String get agent_local_workspace_authorized {
    return Intl.message(
      '已为当前 App 会话授权工作区',
      name: 'agent_local_workspace_authorized',
      desc: '',
      args: [],
    );
  }

  /// `无法授权所选工作区`
  String get agent_local_workspace_failed {
    return Intl.message(
      '无法授权所选工作区',
      name: 'agent_local_workspace_failed',
      desc: '',
      args: [],
    );
  }

  /// `请先选择并授权工作区`
  String get agent_local_select_workspace_first {
    return Intl.message(
      '请先选择并授权工作区',
      name: 'agent_local_select_workspace_first',
      desc: '',
      args: [],
    );
  }

  /// `请先输入本地文件任务`
  String get agent_local_prompt_required {
    return Intl.message(
      '请先输入本地文件任务',
      name: 'agent_local_prompt_required',
      desc: '',
      args: [],
    );
  }

  /// `真实本地文件（Debug）`
  String get agent_local_title {
    return Intl.message(
      '真实本地文件（Debug）',
      name: 'agent_local_title',
      desc: '',
      args: [],
    );
  }

  /// `Agent 可以读取所选文件夹中的真实 UTF-8 文本文件。每次创建、修改或删除都会暂停并等待你的批准。`
  String get agent_local_description {
    return Intl.message(
      'Agent 可以读取所选文件夹中的真实 UTF-8 文本文件。每次创建、修改或删除都会暂停并等待你的批准。',
      name: 'agent_local_description',
      desc: '',
      args: [],
    );
  }

  /// `尚未选择工作区`
  String get agent_local_no_workspace {
    return Intl.message(
      '尚未选择工作区',
      name: 'agent_local_no_workspace',
      desc: '',
      args: [],
    );
  }

  /// `示例：创建 RWKV-Agent-Test.txt，读取它，修改内容，然后报告已验证的结果。`
  String get agent_local_prompt_hint {
    return Intl.message(
      '示例：创建 RWKV-Agent-Test.txt，读取它，修改内容，然后报告已验证的结果。',
      name: 'agent_local_prompt_hint',
      desc: '',
      args: [],
    );
  }

  /// `运行本地 Agent`
  String get agent_local_run {
    return Intl.message(
      '运行本地 Agent',
      name: 'agent_local_run',
      desc: '',
      args: [],
    );
  }

  /// `Agent 请求修改真实文件`
  String get agent_local_approval_title {
    return Intl.message(
      'Agent 请求修改真实文件',
      name: 'agent_local_approval_title',
      desc: '',
      args: [],
    );
  }

  /// `创建`
  String get agent_local_operation_create {
    return Intl.message(
      '创建',
      name: 'agent_local_operation_create',
      desc: '',
      args: [],
    );
  }

  /// `修改`
  String get agent_local_operation_update {
    return Intl.message(
      '修改',
      name: 'agent_local_operation_update',
      desc: '',
      args: [],
    );
  }

  /// `删除`
  String get agent_local_operation_delete {
    return Intl.message(
      '删除',
      name: 'agent_local_operation_delete',
      desc: '',
      args: [],
    );
  }

  /// `相对路径`
  String get agent_local_path {
    return Intl.message('相对路径', name: 'agent_local_path', desc: '', args: []);
  }

  /// `拟写入内容`
  String get agent_local_content {
    return Intl.message(
      '拟写入内容',
      name: 'agent_local_content',
      desc: '',
      args: [],
    );
  }

  /// `批准一次`
  String get agent_local_approve {
    return Intl.message(
      '批准一次',
      name: 'agent_local_approve',
      desc: '',
      args: [],
    );
  }

  /// `拒绝`
  String get agent_local_reject {
    return Intl.message('拒绝', name: 'agent_local_reject', desc: '', args: []);
  }

  /// `Agent 结果`
  String get agent_local_final_answer {
    return Intl.message(
      'Agent 结果',
      name: 'agent_local_final_answer',
      desc: '',
      args: [],
    );
  }

  /// `正在处理你请求的本地文件操作…`
  String get agent_local_chat_running {
    return Intl.message(
      '正在处理你请求的本地文件操作…',
      name: 'agent_local_chat_running',
      desc: '',
      args: [],
    );
  }

  /// `本地文件操作已取消。`
  String get agent_local_chat_cancelled {
    return Intl.message(
      '本地文件操作已取消。',
      name: 'agent_local_chat_cancelled',
      desc: '',
      args: [],
    );
  }

  /// `本地文件操作失败。`
  String get agent_local_chat_failed {
    return Intl.message(
      '本地文件操作失败。',
      name: 'agent_local_chat_failed',
      desc: '',
      args: [],
    );
  }

  /// `强制导入未收录模型？`
  String get force_import_model_title {
    return Intl.message(
      '强制导入未收录模型？',
      name: 'force_import_model_title',
      desc: '',
      args: [],
    );
  }

  /// `此文件已识别为 RWKV GGUF，但未收录在应用配置单中。强制导入后可能无法加载或正常运行，应用不保证其可用性。是否继续？`
  String get force_import_model_message {
    return Intl.message(
      '此文件已识别为 RWKV GGUF，但未收录在应用配置单中。强制导入后可能无法加载或正常运行，应用不保证其可用性。是否继续？',
      name: 'force_import_model_message',
      desc: '',
      args: [],
    );
  }

  /// `强制导入`
  String get force_import {
    return Intl.message('强制导入', name: 'force_import', desc: '', args: []);
  }

  /// `本地模型（未验证）`
  String get local_models_unverified {
    return Intl.message(
      '本地模型（未验证）',
      name: 'local_models_unverified',
      desc: '',
      args: [],
    );
  }

  /// `模型配置尚未加载，请稍后重试。`
  String get model_configuration_not_loaded {
    return Intl.message(
      '模型配置尚未加载，请稍后重试。',
      name: 'model_configuration_not_loaded',
      desc: '',
      args: [],
    );
  }

  /// `文件大小与配置单不一致，未导入。`
  String get model_import_size_mismatch {
    return Intl.message(
      '文件大小与配置单不一致，未导入。',
      name: 'model_import_size_mismatch',
      desc: '',
      args: [],
    );
  }

  /// `联网搜索设置`
  String get web_search_settings {
    return Intl.message(
      '联网搜索设置',
      name: 'web_search_settings',
      desc: '',
      args: [],
    );
  }

  /// `搜索引擎`
  String get web_search_provider {
    return Intl.message(
      '搜索引擎',
      name: 'web_search_provider',
      desc: '',
      args: [],
    );
  }

  /// `浏览器搜索`
  String get web_search_browser {
    return Intl.message(
      '浏览器搜索',
      name: 'web_search_browser',
      desc: '',
      args: [],
    );
  }

  /// `知乎 · 全网`
  String get web_search_zhihu_global {
    return Intl.message(
      '知乎 · 全网',
      name: 'web_search_zhihu_global',
      desc: '',
      args: [],
    );
  }

  /// `知乎 · 站内`
  String get web_search_zhihu_site {
    return Intl.message(
      '知乎 · 站内',
      name: 'web_search_zhihu_site',
      desc: '',
      args: [],
    );
  }

  /// `开启后，将从当前消息提取搜索词并发送给所选服务，不发送历史对话。回答仍由本地 RWKV 生成。服务商可能收取费用。`
  String get web_search_privacy_notice {
    return Intl.message(
      '开启后，将从当前消息提取搜索词并发送给所选服务，不发送历史对话。回答仍由本地 RWKV 生成。服务商可能收取费用。',
      name: 'web_search_privacy_notice',
      desc: '',
      args: [],
    );
  }

  /// `已配置密钥`
  String get web_search_key_configured {
    return Intl.message(
      '已配置密钥',
      name: 'web_search_key_configured',
      desc: '',
      args: [],
    );
  }

  /// `请填写个人 API Key，再验证并启用此服务。`
  String get web_search_missing_key {
    return Intl.message(
      '请填写个人 API Key，再验证并启用此服务。',
      name: 'web_search_missing_key',
      desc: '',
      args: [],
    );
  }

  /// `搜索词为空或超过接口长度限制，请缩短消息后重试。`
  String get web_search_invalid_query {
    return Intl.message(
      '搜索词为空或超过接口长度限制，请缩短消息后重试。',
      name: 'web_search_invalid_query',
      desc: '',
      args: [],
    );
  }

  /// `密钥无效、已过期、被撤销或没有访问权限。请更新密钥或检查账号权限。`
  String get web_search_unauthorized {
    return Intl.message(
      '密钥无效、已过期、被撤销或没有访问权限。请更新密钥或检查账号权限。',
      name: 'web_search_unauthorized',
      desc: '',
      args: [],
    );
  }

  /// `账号的搜索额度已用完。请查看服务平台的额度，并在额度恢复后重试。`
  String get web_search_quota {
    return Intl.message(
      '账号的搜索额度已用完。请查看服务平台的额度，并在额度恢复后重试。',
      name: 'web_search_quota',
      desc: '',
      args: [],
    );
  }

  /// `搜索超时，请重试。`
  String get web_search_timeout {
    return Intl.message(
      '搜索超时，请重试。',
      name: 'web_search_timeout',
      desc: '',
      args: [],
    );
  }

  /// `搜索服务返回了不支持的数据格式。`
  String get web_search_invalid_response {
    return Intl.message(
      '搜索服务返回了不支持的数据格式。',
      name: 'web_search_invalid_response',
      desc: '',
      args: [],
    );
  }

  /// `搜索暂不可用，请检查网络后重试。`
  String get web_search_unavailable {
    return Intl.message(
      '搜索暂不可用，请检查网络后重试。',
      name: 'web_search_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `请使用你自己账号的密钥，调用费用和额度归该账号。RWKV Chat 不提供共享密钥。`
  String get web_search_own_key_notice {
    return Intl.message(
      '请使用你自己账号的密钥，调用费用和额度归该账号。RWKV Chat 不提供共享密钥。',
      name: 'web_search_own_key_notice',
      desc: '',
      args: [],
    );
  }

  /// `如何获取和设置密钥`
  String get web_search_key_help_title {
    return Intl.message(
      '如何获取和设置密钥',
      name: 'web_search_key_help_title',
      desc: '',
      args: [],
    );
  }

  /// `1. 登录 DeepSeek 开放平台，在 API keys 页面创建并复制个人密钥。\n2. 确认账户余额和搜索服务权限。\n3. 在此粘贴密钥，点击“验证并启用”，验证通过后即可搜索。`
  String get web_search_deepseek_key_steps {
    return Intl.message(
      '1. 登录 DeepSeek 开放平台，在 API keys 页面创建并复制个人密钥。\n2. 确认账户余额和搜索服务权限。\n3. 在此粘贴密钥，点击“验证并启用”，验证通过后即可搜索。',
      name: 'web_search_deepseek_key_steps',
      desc: '',
      args: [],
    );
  }

  /// `1. 登录知乎数据开放平台，在个人中心生成并复制 Access Secret。\n2. 确认所选搜索服务的权限和可用额度。\n3. 在此粘贴密钥，点击“验证并启用”，验证通过后即可搜索。`
  String get web_search_zhihu_key_steps {
    return Intl.message(
      '1. 登录知乎数据开放平台，在个人中心生成并复制 Access Secret。\n2. 确认所选搜索服务的权限和可用额度。\n3. 在此粘贴密钥，点击“验证并启用”，验证通过后即可搜索。',
      name: 'web_search_zhihu_key_steps',
      desc: '',
      args: [],
    );
  }

  /// `获取个人密钥`
  String get web_search_get_key {
    return Intl.message(
      '获取个人密钥',
      name: 'web_search_get_key',
      desc: '',
      args: [],
    );
  }

  /// `官方说明`
  String get web_search_official_docs {
    return Intl.message(
      '官方说明',
      name: 'web_search_official_docs',
      desc: '',
      args: [],
    );
  }

  /// `粘贴你自己的原始密钥，不要添加 Bearer 前缀，然后点击“验证并启用”。`
  String get web_search_key_auto_apply {
    return Intl.message(
      '粘贴你自己的原始密钥，不要添加 Bearer 前缀，然后点击“验证并启用”。',
      name: 'web_search_key_auto_apply',
      desc: '',
      args: [],
    );
  }

  /// `无法打开官方页面，请稍后重试。`
  String get web_search_link_failed {
    return Intl.message(
      '无法打开官方页面，请稍后重试。',
      name: 'web_search_link_failed',
      desc: '',
      args: [],
    );
  }

  /// `无需 API Key，直接使用桌面内置浏览器搜索。浏览器未就绪时请稍后重试。`
  String get web_search_browser_notice {
    return Intl.message(
      '无需 API Key，直接使用桌面内置浏览器搜索。浏览器未就绪时请稍后重试。',
      name: 'web_search_browser_notice',
      desc: '',
      args: [],
    );
  }

  /// `无需 API Key。匿名免费额度按 IP 共享，具体额度与限流由 AnySearch 决定。`
  String get web_search_anysearch_notice {
    return Intl.message(
      '无需 API Key。匿名免费额度按 IP 共享，具体额度与限流由 AnySearch 决定。',
      name: 'web_search_anysearch_notice',
      desc: '',
      args: [],
    );
  }

  /// `没有找到结果，模型将不使用联网参考资料回答。`
  String get web_search_no_results {
    return Intl.message(
      '没有找到结果，模型将不使用联网参考资料回答。',
      name: 'web_search_no_results',
      desc: '',
      args: [],
    );
  }

  /// `跨网站搜索：官网、新闻及其他网页资料。`
  String get web_search_zhihu_web_description {
    return Intl.message(
      '跨网站搜索：官网、新闻及其他网页资料。',
      name: 'web_search_zhihu_web_description',
      desc: '',
      args: [],
    );
  }

  /// `知乎站内搜索：社区问题、回答和文章。`
  String get web_search_zhihu_site_description {
    return Intl.message(
      '知乎站内搜索：社区问题、回答和文章。',
      name: 'web_search_zhihu_site_description',
      desc: '',
      args: [],
    );
  }

  /// `1. 点击“获取个人密钥”，登录或注册你自己的服务商账号。\n2. 创建 API Key，确认搜索权限和免费额度。\n3. 在此粘贴密钥，点击“验证并启用”，验证通过后即可搜索。`
  String get web_search_generic_key_steps {
    return Intl.message(
      '1. 点击“获取个人密钥”，登录或注册你自己的服务商账号。\n2. 创建 API Key，确认搜索权限和免费额度。\n3. 在此粘贴密钥，点击“验证并启用”，验证通过后即可搜索。',
      name: 'web_search_generic_key_steps',
      desc: '',
      args: [],
    );
  }

  /// `免费额度与价格`
  String get web_search_pricing {
    return Intl.message(
      '免费额度与价格',
      name: 'web_search_pricing',
      desc: '',
      args: [],
    );
  }

  /// `免费额度可能调整，使用限制与超额费用以你的服务商账号和官方价格为准。`
  String get web_search_allowance_notice {
    return Intl.message(
      '免费额度可能调整，使用限制与超额费用以你的服务商账号和官方价格为准。',
      name: 'web_search_allowance_notice',
      desc: '',
      args: [],
    );
  }

  /// `每月免费额度：1,000 credits；基础搜索每次使用 1 credit。`
  String get web_search_tavily_allowance {
    return Intl.message(
      '每月免费额度：1,000 credits；基础搜索每次使用 1 credit。',
      name: 'web_search_tavily_allowance',
      desc: '',
      args: [],
    );
  }

  /// `每月免费额度：5 美元 credits；搜索价格为每 1,000 次 5 美元。`
  String get web_search_brave_allowance {
    return Intl.message(
      '每月免费额度：5 美元 credits；搜索价格为每 1,000 次 5 美元。',
      name: 'web_search_brave_allowance',
      desc: '',
      args: [],
    );
  }

  /// `每月免费额度：10 美元 credits，另有 10 美元新用户额度；实际消耗取决于搜索和内容选项。`
  String get web_search_exa_allowance {
    return Intl.message(
      '每月免费额度：10 美元 credits，另有 10 美元新用户额度；实际消耗取决于搜索和内容选项。',
      name: 'web_search_exa_allowance',
      desc: '',
      args: [],
    );
  }

  /// `新用户试用：2,500 次免费查询，为一次性试用额度，不会每月重置。`
  String get web_search_serper_allowance {
    return Intl.message(
      '新用户试用：2,500 次免费查询，为一次性试用额度，不会每月重置。',
      name: 'web_search_serper_allowance',
      desc: '',
      args: [],
    );
  }

  /// `每月免费额度：250 次搜索，另受账号速率限制。`
  String get web_search_serpapi_allowance {
    return Intl.message(
      '每月免费额度：250 次搜索，另受账号速率限制。',
      name: 'web_search_serpapi_allowance',
      desc: '',
      args: [],
    );
  }

  /// `新用户试用：100 次免费请求，为一次性试用额度，不会每月重置。`
  String get web_search_searchapi_allowance {
    return Intl.message(
      '新用户试用：100 次免费请求，为一次性试用额度，不会每月重置。',
      name: 'web_search_searchapi_allowance',
      desc: '',
      args: [],
    );
  }

  /// `免费套餐：每月 1,000 credits，最多用于 500 次不抓取网页正文的搜索；另受服务商速率限制。`
  String get web_search_firecrawl_allowance {
    return Intl.message(
      '免费套餐：每月 1,000 credits，最多用于 500 次不抓取网页正文的搜索；另受服务商速率限制。',
      name: 'web_search_firecrawl_allowance',
      desc: '',
      args: [],
    );
  }

  /// `Firecrawl 支持不填 Key 的匿名搜索，速率限制较低。也可以填写个人 Key，使用自己账号的额度。`
  String get web_search_optional_key_notice {
    return Intl.message(
      'Firecrawl 支持不填 Key 的匿名搜索，速率限制较低。也可以填写个人 Key，使用自己账号的额度。',
      name: 'web_search_optional_key_notice',
      desc: '',
      args: [],
    );
  }

  /// `验证并启用`
  String get web_search_validate_enable {
    return Intl.message(
      '验证并启用',
      name: 'web_search_validate_enable',
      desc: '',
      args: [],
    );
  }

  /// `正在验证连接…`
  String get web_search_validating {
    return Intl.message(
      '正在验证连接…',
      name: 'web_search_validating',
      desc: '',
      args: [],
    );
  }

  /// `连接验证通过。`
  String get web_search_validation_success {
    return Intl.message(
      '连接验证通过。',
      name: 'web_search_validation_success',
      desc: '',
      args: [],
    );
  }

  /// `验证会向该服务发送测试查询“RWKV”，可能消耗一次搜索额度。验证成功后启用搜索。`
  String get web_search_validation_notice {
    return Intl.message(
      '验证会向该服务发送测试查询“RWKV”，可能消耗一次搜索额度。验证成功后启用搜索。',
      name: 'web_search_validation_notice',
      desc: '',
      args: [],
    );
  }

  /// `服务账号余额或可用积分不足。请前往服务平台检查余额，再重试。`
  String get web_search_balance {
    return Intl.message(
      '服务账号余额或可用积分不足。请前往服务平台检查余额，再重试。',
      name: 'web_search_balance',
      desc: '',
      args: [],
    );
  }

  /// `请求过快或已达到平台限额。请稍后重试，并检查账号额度。`
  String get web_search_rate_limit {
    return Intl.message(
      '请求过快或已达到平台限额。请稍后重试，并检查账号额度。',
      name: 'web_search_rate_limit',
      desc: '',
      args: [],
    );
  }

  /// `搜索详情`
  String get web_search_report_title {
    return Intl.message(
      '搜索详情',
      name: 'web_search_report_title',
      desc: '',
      args: [],
    );
  }

  /// `1. 搜索请求`
  String get web_search_report_request {
    return Intl.message(
      '1. 搜索请求',
      name: 'web_search_report_request',
      desc: '',
      args: [],
    );
  }

  /// `2. 搜索结果`
  String get web_search_report_results {
    return Intl.message(
      '2. 搜索结果',
      name: 'web_search_report_results',
      desc: '',
      args: [],
    );
  }

  /// `3. 最终模型输入`
  String get web_search_report_input {
    return Intl.message(
      '3. 最终模型输入',
      name: 'web_search_report_input',
      desc: '',
      args: [],
    );
  }

  /// `4. 模型输出`
  String get web_search_report_output {
    return Intl.message(
      '4. 模型输出',
      name: 'web_search_report_output',
      desc: '',
      args: [],
    );
  }

  /// `复制全部四块`
  String get web_search_report_copy_all {
    return Intl.message(
      '复制全部四块',
      name: 'web_search_report_copy_all',
      desc: '',
      args: [],
    );
  }

  /// `这条回复没有记录搜索请求快照。`
  String get web_search_report_request_missing {
    return Intl.message(
      '这条回复没有记录搜索请求快照。',
      name: 'web_search_report_request_missing',
      desc: '',
      args: [],
    );
  }

  /// `第 {index} 次模型调用`
  String web_search_report_model_call(Object index) {
    return Intl.message(
      '第 $index 次模型调用',
      name: 'web_search_report_model_call',
      desc: '',
      args: [index],
    );
  }

  /// `并行对话 {index}`
  String web_search_report_model_batch(Object index) {
    return Intl.message(
      '并行对话 $index',
      name: 'web_search_report_model_batch',
      desc: '',
      args: [index],
    );
  }

  /// `实际发送给模型的消息原文，按发送顺序排列。`
  String get web_search_report_input_note {
    return Intl.message(
      '实际发送给模型的消息原文，按发送顺序排列。',
      name: 'web_search_report_input_note',
      desc: '',
      args: [],
    );
  }

  /// `这条回复没有记录完整引擎输入。下方已保存的搜索增强用户消息（如有）只包含部分输入。`
  String get web_search_report_input_missing {
    return Intl.message(
      '这条回复没有记录完整引擎输入。下方已保存的搜索增强用户消息（如有）只包含部分输入。',
      name: 'web_search_report_input_missing',
      desc: '',
      args: [],
    );
  }

  /// `未采集原生运行时的聊天模板序列化文本和分词器输入。`
  String get web_search_report_native_note {
    return Intl.message(
      '未采集原生运行时的聊天模板序列化文本和分词器输入。',
      name: 'web_search_report_native_note',
      desc: '',
      args: [],
    );
  }

  /// `关联回复已不可用，无法读取模型输出。`
  String get web_search_report_output_unavailable {
    return Intl.message(
      '关联回复已不可用，无法读取模型输出。',
      name: 'web_search_report_output_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `正在生成，下方输出仍会更新。`
  String get web_search_report_output_generating {
    return Intl.message(
      '正在生成，下方输出仍会更新。',
      name: 'web_search_report_output_generating',
      desc: '',
      args: [],
    );
  }

  /// `已停止或暂停，输出可能不完整。`
  String get web_search_report_output_paused {
    return Intl.message(
      '已停止或暂停，输出可能不完整。',
      name: 'web_search_report_output_paused',
      desc: '',
      args: [],
    );
  }

  /// `生成已结束。`
  String get web_search_report_output_complete {
    return Intl.message(
      '生成已结束。',
      name: 'web_search_report_output_complete',
      desc: '',
      args: [],
    );
  }

  /// `模型输出为空。`
  String get web_search_report_output_empty {
    return Intl.message(
      '模型输出为空。',
      name: 'web_search_report_output_empty',
      desc: '',
      args: [],
    );
  }

  /// `用户消息`
  String get web_search_report_user_query {
    return Intl.message(
      '用户消息',
      name: 'web_search_report_user_query',
      desc: '',
      args: [],
    );
  }

  /// `搜索词`
  String get web_search_report_query {
    return Intl.message(
      '搜索词',
      name: 'web_search_report_query',
      desc: '',
      args: [],
    );
  }

  /// `搜索增强后的用户消息（模型输入的一部分）`
  String get web_search_report_injected_prompt {
    return Intl.message(
      '搜索增强后的用户消息（模型输入的一部分）',
      name: 'web_search_report_injected_prompt',
      desc: '',
      args: [],
    );
  }

  /// `搜索错误`
  String get web_search_report_error {
    return Intl.message(
      '搜索错误',
      name: 'web_search_report_error',
      desc: '',
      args: [],
    );
  }

  /// `详情`
  String get web_search_report_details_action {
    return Intl.message(
      '详情',
      name: 'web_search_report_details_action',
      desc: '',
      args: [],
    );
  }

  /// `完整响应`
  String get web_search_report_full_response {
    return Intl.message(
      '完整响应',
      name: 'web_search_report_full_response',
      desc: '',
      args: [],
    );
  }

  /// `此次搜索未保存完整 API 响应；以下仅展示已保存的参考资料。`
  String get web_search_report_response_missing {
    return Intl.message(
      '此次搜索未保存完整 API 响应；以下仅展示已保存的参考资料。',
      name: 'web_search_report_response_missing',
      desc: '',
      args: [],
    );
  }

  /// `请求详情`
  String get web_search_report_request_details {
    return Intl.message(
      '请求详情',
      name: 'web_search_report_request_details',
      desc: '',
      args: [],
    );
  }

  /// `密钥仅在本次运行的内存中使用，不写入磁盘或系统钥匙串。重启 App 后需重新输入。`
  String get web_search_session_key_notice {
    return Intl.message(
      '密钥仅在本次运行的内存中使用，不写入磁盘或系统钥匙串。重启 App 后需重新输入。',
      name: 'web_search_session_key_notice',
      desc: '',
      args: [],
    );
  }

  /// `Learning`
  String get journal_learning {
    return Intl.message(
      'Learning',
      name: 'journal_learning',
      desc: '',
      args: [],
    );
  }

  /// `Lessons and practice in their own sessions`
  String get journal_learning_desc {
    return Intl.message(
      'Lessons and practice in their own sessions',
      name: 'journal_learning_desc',
      desc: '',
      args: [],
    );
  }

  /// `Learning sessions are kept apart from your ordinary chats. Each one has its own conversation and its own context, so going back and forth never replaces the other.`
  String get journal_learning_intro {
    return Intl.message(
      'Learning sessions are kept apart from your ordinary chats. Each one has its own conversation and its own context, so going back and forth never replaces the other.',
      name: 'journal_learning_intro',
      desc: '',
      args: [],
    );
  }

  /// `New lesson`
  String get journal_new_lesson {
    return Intl.message(
      'New lesson',
      name: 'journal_new_lesson',
      desc: '',
      args: [],
    );
  }

  /// `No lessons yet. Start one and it will show up here.`
  String get journal_no_lessons {
    return Intl.message(
      'No lessons yet. Start one and it will show up here.',
      name: 'journal_no_lessons',
      desc: '',
      args: [],
    );
  }

  /// `Lessons`
  String get journal_lessons {
    return Intl.message('Lessons', name: 'journal_lessons', desc: '', args: []);
  }

  /// `Delete lesson`
  String get journal_delete_lesson {
    return Intl.message(
      'Delete lesson',
      name: 'journal_delete_lesson',
      desc: '',
      args: [],
    );
  }

  /// `Delete this lesson? Anything you saved from it stays in the Training Journal.`
  String get journal_delete_lesson_message {
    return Intl.message(
      'Delete this lesson? Anything you saved from it stays in the Training Journal.',
      name: 'journal_delete_lesson_message',
      desc: '',
      args: [],
    );
  }

  /// `Training Journal`
  String get journal_training_journal {
    return Intl.message(
      'Training Journal',
      name: 'journal_training_journal',
      desc: '',
      args: [],
    );
  }

  /// `Review saved exchanges, rewards and corrections`
  String get journal_training_journal_desc {
    return Intl.message(
      'Review saved exchanges, rewards and corrections',
      name: 'journal_training_journal_desc',
      desc: '',
      args: [],
    );
  }

  /// `Reward Logi's last reply with this message`
  String get journal_star_tooltip {
    return Intl.message(
      'Reward Logi\'s last reply with this message',
      name: 'journal_star_tooltip',
      desc: '',
      args: [],
    );
  }

  /// `Star on: this message will reward Logi's last reply`
  String get journal_star_on {
    return Intl.message(
      'Star on: this message will reward Logi\'s last reply',
      name: 'journal_star_on',
      desc: '',
      args: [],
    );
  }

  /// `Star off`
  String get journal_star_off {
    return Intl.message(
      'Star off',
      name: 'journal_star_off',
      desc: '',
      args: [],
    );
  }

  /// `Rewarded`
  String get journal_rewarded {
    return Intl.message(
      'Rewarded',
      name: 'journal_rewarded',
      desc: '',
      args: [],
    );
  }

  /// `Reward removed`
  String get journal_reward_removed {
    return Intl.message(
      'Reward removed',
      name: 'journal_reward_removed',
      desc: '',
      args: [],
    );
  }

  /// `There is no Logi reply to reward yet, so no star was added`
  String get journal_no_reply_to_reward {
    return Intl.message(
      'There is no Logi reply to reward yet, so no star was added',
      name: 'journal_no_reply_to_reward',
      desc: '',
      args: [],
    );
  }

  /// `Logi's last reply can't take a star yet, so no star was added`
  String get journal_reply_not_rewardable {
    return Intl.message(
      'Logi\'s last reply can\'t take a star yet, so no star was added',
      name: 'journal_reply_not_rewardable',
      desc: '',
      args: [],
    );
  }

  /// `Reward this reply`
  String get journal_reward {
    return Intl.message(
      'Reward this reply',
      name: 'journal_reward',
      desc: '',
      args: [],
    );
  }

  /// `Remove reward`
  String get journal_remove_reward {
    return Intl.message(
      'Remove reward',
      name: 'journal_remove_reward',
      desc: '',
      args: [],
    );
  }

  /// `Edit reward`
  String get journal_edit_reward {
    return Intl.message(
      'Edit reward',
      name: 'journal_edit_reward',
      desc: '',
      args: [],
    );
  }

  /// `Save to Journal`
  String get journal_save_to_journal {
    return Intl.message(
      'Save to Journal',
      name: 'journal_save_to_journal',
      desc: '',
      args: [],
    );
  }

  /// `Saved to Journal`
  String get journal_saved {
    return Intl.message(
      'Saved to Journal',
      name: 'journal_saved',
      desc: '',
      args: [],
    );
  }

  /// `Already in the Journal`
  String get journal_already_saved {
    return Intl.message(
      'Already in the Journal',
      name: 'journal_already_saved',
      desc: '',
      args: [],
    );
  }

  /// `Open Training Journal`
  String get journal_open_journal {
    return Intl.message(
      'Open Training Journal',
      name: 'journal_open_journal',
      desc: '',
      args: [],
    );
  }

  /// `Reward value`
  String get journal_reward_value {
    return Intl.message(
      'Reward value',
      name: 'journal_reward_value',
      desc: '',
      args: [],
    );
  }

  /// `Reason (optional)`
  String get journal_reason {
    return Intl.message(
      'Reason (optional)',
      name: 'journal_reason',
      desc: '',
      args: [],
    );
  }

  /// `Note (optional)`
  String get journal_note {
    return Intl.message(
      'Note (optional)',
      name: 'journal_note',
      desc: '',
      args: [],
    );
  }

  /// `Enter a number`
  String get journal_invalid_number {
    return Intl.message(
      'Enter a number',
      name: 'journal_invalid_number',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get journal_save {
    return Intl.message('Save', name: 'journal_save', desc: '', args: []);
  }

  /// `Delete`
  String get journal_delete {
    return Intl.message('Delete', name: 'journal_delete', desc: '', args: []);
  }

  /// `Cancel`
  String get journal_cancel {
    return Intl.message('Cancel', name: 'journal_cancel', desc: '', args: []);
  }

  /// `Changes saved`
  String get journal_changes_saved {
    return Intl.message(
      'Changes saved',
      name: 'journal_changes_saved',
      desc: '',
      args: [],
    );
  }

  /// `Nothing here yet. Long-press a Logi reply and choose Save to Journal, or turn on the star while you praise Logi.`
  String get journal_empty {
    return Intl.message(
      'Nothing here yet. Long-press a Logi reply and choose Save to Journal, or turn on the star while you praise Logi.',
      name: 'journal_empty',
      desc: '',
      args: [],
    );
  }

  /// `Included`
  String get journal_included {
    return Intl.message(
      'Included',
      name: 'journal_included',
      desc: '',
      args: [],
    );
  }

  /// `Excluded`
  String get journal_excluded {
    return Intl.message(
      'Excluded',
      name: 'journal_excluded',
      desc: '',
      args: [],
    );
  }

  /// `Exchange`
  String get journal_type_sft {
    return Intl.message(
      'Exchange',
      name: 'journal_type_sft',
      desc: '',
      args: [],
    );
  }

  /// `Reward`
  String get journal_type_reward {
    return Intl.message(
      'Reward',
      name: 'journal_type_reward',
      desc: '',
      args: [],
    );
  }

  /// `Preference pair`
  String get journal_type_preference {
    return Intl.message(
      'Preference pair',
      name: 'journal_type_preference',
      desc: '',
      args: [],
    );
  }

  /// `Context`
  String get journal_context {
    return Intl.message('Context', name: 'journal_context', desc: '', args: []);
  }

  /// `Logi's original reply`
  String get journal_original_response {
    return Intl.message(
      'Logi\'s original reply',
      name: 'journal_original_response',
      desc: '',
      args: [],
    );
  }

  /// `Corrected reply (optional)`
  String get journal_corrected_response {
    return Intl.message(
      'Corrected reply (optional)',
      name: 'journal_corrected_response',
      desc: '',
      args: [],
    );
  }

  /// `Chosen reply`
  String get journal_chosen {
    return Intl.message(
      'Chosen reply',
      name: 'journal_chosen',
      desc: '',
      args: [],
    );
  }

  /// `Rejected reply`
  String get journal_rejected {
    return Intl.message(
      'Rejected reply',
      name: 'journal_rejected',
      desc: '',
      args: [],
    );
  }

  /// `Make preference pair`
  String get journal_make_preference {
    return Intl.message(
      'Make preference pair',
      name: 'journal_make_preference',
      desc: '',
      args: [],
    );
  }

  /// `Delete journal entry`
  String get journal_delete_example {
    return Intl.message(
      'Delete journal entry',
      name: 'journal_delete_example',
      desc: '',
      args: [],
    );
  }

  /// `Delete this entry? Your chats are not affected.`
  String get journal_delete_example_message {
    return Intl.message(
      'Delete this entry? Your chats are not affected.',
      name: 'journal_delete_example_message',
      desc: '',
      args: [],
    );
  }

  /// `Export`
  String get journal_export {
    return Intl.message('Export', name: 'journal_export', desc: '', args: []);
  }

  /// `Also export excluded entries`
  String get journal_export_include_excluded {
    return Intl.message(
      'Also export excluded entries',
      name: 'journal_export_include_excluded',
      desc: '',
      args: [],
    );
  }

  /// `Share files`
  String get journal_export_share {
    return Intl.message(
      'Share files',
      name: 'journal_export_share',
      desc: '',
      args: [],
    );
  }

  /// `Save to folder`
  String get journal_export_save {
    return Intl.message(
      'Save to folder',
      name: 'journal_export_save',
      desc: '',
      args: [],
    );
  }

  /// `Training Journal exported`
  String get journal_exported {
    return Intl.message(
      'Training Journal exported',
      name: 'journal_exported',
      desc: '',
      args: [],
    );
  }

  /// `No entries to export`
  String get journal_export_empty {
    return Intl.message(
      'No entries to export',
      name: 'journal_export_empty',
      desc: '',
      args: [],
    );
  }

  /// `Export failed`
  String get journal_export_failed {
    return Intl.message(
      'Export failed',
      name: 'journal_export_failed',
      desc: '',
      args: [],
    );
  }

  /// `Context can't be fully rebuilt`
  String get journal_not_reconstructible {
    return Intl.message(
      'Context can\'t be fully rebuilt',
      name: 'journal_not_reconstructible',
      desc: '',
      args: [],
    );
  }

  /// `Corrected`
  String get journal_corrected {
    return Intl.message(
      'Corrected',
      name: 'journal_corrected',
      desc: '',
      args: [],
    );
  }

  /// `Continue last lesson`
  String get journal_continue_lesson {
    return Intl.message(
      'Continue last lesson',
      name: 'journal_continue_lesson',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ja'),
      Locale.fromSubtags(languageCode: 'ko'),
      Locale.fromSubtags(languageCode: 'ru'),
      Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
