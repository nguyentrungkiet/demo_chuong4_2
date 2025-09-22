import 'package:meta/meta.dart';

@immutable
class ControlCommand {
  final bool? led;
  final double? threshold;

  const ControlCommand({this.led, this.threshold});

  Map<String, dynamic> toJson() => {
        if (led != null) 'led': led,
        if (threshold != null) 'threshold': threshold,
      };
}
