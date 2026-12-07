// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:zone/func/check_model_selection.dart';
import 'package:zone/func/debug_trace.dart';
import 'package:zone/gen/l10n.dart';
import 'package:zone/model/decode_param_type.dart';
import 'package:zone/model/iterum_palette.dart';
import 'package:zone/router/router.dart';
import 'package:zone/store/p.dart';
import 'package:zone/widgets/alert.dart';
import 'package:zone/widgets/arguments_panel.dart';
import 'package:zone/widgets/chat/chat_interaction_button.dart';

class DecodeParamButton extends ConsumerWidget {
  const DecodeParamButton({super.key});

  void _onTap() async {
    final receiving = P.rwkvGeneration.generating.q;
    if (receiving) {
      Alert.info(S.current.please_wait_for_the_model_to_finish_generating);
      return;
    }

    if (!checkModelSelection(preferredDemoType: .chat)) return;

    P.app.hapticLight();

    final current = P.rwkvParams.decodeParamType.q;

    qqr(current);

    final res = await showIterumSheet<DecodeParamType>(
      context: getContext()!,
      title: "Decode parameters",
      items: [
        for (final DecodeParamType type in DecodeParamType.pickerOrder)
          IterumSheetItem<DecodeParamType>(value: type, label: type.label, hint: type.hint, selected: type == current),
      ],
    );

    if (res == null) {
      if (current == DecodeParamType.fixed) P.rwkvParams.showFixedDecodeParamWarning();
      return;
    }

    if (res == .custom) {
      await ArgumentsPanel.show(getContext()!);
      P.preference.saveCustomDecodeParams();
    } else {
      await P.rwkvParams.syncSamplerParamsFromDefault(res);
      P.preference.saveDecodeParamType(res);
    }

    if (P.rwkvParams.isCurrentDecodeParamFixed()) P.rwkvParams.showFixedDecodeParamWarning();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final _ = theme;
    final loading = ref.watch(P.rwkvModel.loading);
    final generating = ref.watch(P.rwkvGeneration.generating);
    final loaded = ref.watch(P.rwkvModel.loaded);
    final albatrossCanUse = ref.watch(P.albatrossRuntime.canUse);
    final decodeParamType = ref.watch(P.rwkvParams.decodeParamType);
    final canEnable = (loaded || albatrossCanUse) && !loading && !generating;

    return ChatInteractionButton(
      label: decodeParamType.displayNameShort,
      tooltip: S.of(context).decode_param,
      state: canEnable ? (ref.watch(P.preference.appStyle).isGlitter ? .enabled : .available) : .unavailable,
      iconBuilder: null,
      onTap: _onTap,
    );
  }
}
