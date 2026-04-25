import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  CameraController? controller;
  List<CameraDescription>? cameras;

  bool _isInitializing = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    if (_isInitializing) return;
    _isInitializing = true;

    try {
      final cams = await availableCameras();
      if (!mounted || cams.isEmpty) return;

      final cam = cams.first;

      final camController = CameraController(
        cam,
        ResolutionPreset.medium,
        enableAudio: false,
      );

      await camController.initialize();

      if (!mounted) {
        await camController.dispose();
        return;
      }

      setState(() {
        controller = camController;
      });
    } catch (e) {
      debugPrint("❌ Camera init error: $e");
    } finally {
      _isInitializing = false;
    }
  }

  Future<void> takePhoto() async {
    final c = controller;
    if (c == null || !c.value.isInitialized) return;

    try {
      final image = await c.takePicture();
      if (!mounted) return;

      Navigator.pop(context, image.path);
    } catch (e) {
      debugPrint("❌ Take photo error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = controller;

    return Scaffold(
      backgroundColor: Colors.black,
      body: (c != null && c.value.isInitialized)
          ? Stack(
              children: [
                CameraPreview(c),

                Positioned(
                  bottom: 40,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: FloatingActionButton(
                      onPressed: takePhoto,
                      child: const Icon(Icons.camera_alt),
                    ),
                  ),
                ),
              ],
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }

  @override
  void dispose() {
    controller?.dispose();
    controller = null;
    super.dispose();
  }
}
