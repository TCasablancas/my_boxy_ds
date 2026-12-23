import 'package:camerawesome/camerawesome_plugin.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/views/mb_camera_view.dart';

void main() {
  testWidgets('abre a câmera só no modo foto', (tester) async {
    late BuildContext context;
    await tester.pumpWidget(
      Builder(
        builder: (value) {
          context = value;
          return const SizedBox();
        },
      ),
    );

    final scaffold = MBCameraView(onMediaCaptured: (_) {}).build(context) as Scaffold;
    final camera = scaffold.body! as CameraAwesomeBuilder;

    expect(camera.saveConfig!.captureModes, [CaptureMode.photo]);
  });
}
