// Project imports:
import 'package:zone/model/journal.dart';

/// What the composer hands on when the user presses send.
///
/// The star toggle is metadata: it becomes a [PraiseIntent] that is attached
/// to the previous Logi response after the message is stored. The text that
/// goes to the model is exactly what the user typed, with nothing added.
final class PraiseIntent {
  final double value;

  const PraiseIntent({this.value = kDefaultRewardValue});
}

final class ComposedSend {
  /// Text for the model and for the stored message. Never contains a star.
  final String modelText;

  /// Non-null when the star toggle was on.
  final PraiseIntent? praise;

  const ComposedSend({required this.modelText, required this.praise});
}

ComposedSend composeSend(String typed, {required bool starArmed, double value = kDefaultRewardValue}) {
  return ComposedSend(modelText: typed, praise: starArmed ? PraiseIntent(value: value) : null);
}
