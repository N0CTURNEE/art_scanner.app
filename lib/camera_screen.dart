import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ResultScreen extends StatelessWidget {
  final String imagePath;
  const ResultScreen({Key? key, required this.imagePath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Result')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.file(File(imagePath)),
            const SizedBox(height: 20),
            const Text('Model result will appear here'),
          ],
        ),
      ),
    );
  }
}

class CameraScreen extends StatefulWidget {
  final String? imagePath;

  const CameraScreen({Key? key, this.imagePath}) : super(key: key);

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  late List<CameraDescription> cameras;
  CameraController? controller;
  bool isReady = false;
  FlashMode flashMode = FlashMode.off;

  @override
  void initState() {
    super.initState();
    if (widget.imagePath == null) {
      initCamera();
    } else {
      isReady = true;
    }
  }

  Future<void> initCamera() async {
    cameras = await availableCameras();
    if (cameras.isNotEmpty) {
      controller = CameraController(cameras[0], ResolutionPreset.medium);
      await controller!.initialize();
      setState(() => isReady = true);
    }
  }

  Future<void> pickImageFromGallery() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ResultScreen(imagePath: pickedFile.path)),
      );
    }
  }

  void toggleFlash() async {
    if (controller == null) return;
    flashMode = flashMode == FlashMode.off ? FlashMode.torch : FlashMode.off;
    await controller!.setFlashMode(flashMode);
    setState(() {});
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!isReady) return const Center(child: CircularProgressIndicator());

    if (widget.imagePath != null) {
      return ResultScreen(imagePath: widget.imagePath!);
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // پیش نمایش دوربین
          if (controller != null && controller!.value.isInitialized)
            Expanded(child: CameraPreview(controller!)),
          // دکمه‌ها پایین صفحه
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // فلش
                FloatingActionButton(
                  heroTag: 'flash',
                  backgroundColor: Colors.black54,
                  child: Icon(
                    flashMode == FlashMode.off ? Icons.flash_off : Icons.flash_on,
                    color: Colors.yellowAccent,
                  ),
                  onPressed: toggleFlash,
                ),
                const SizedBox(width: 30),
                // دکمه عکس گرفتن
                GestureDetector(
                  onTap: () async {
                    final image = await controller!.takePicture();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ResultScreen(imagePath: image.path),
                      ),
                    );
                  },
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                    ),
                    child: const Center(
                      child: Icon(Icons.camera_alt, color: Colors.white, size: 30),
                    ),
                  ),
                ),
                const SizedBox(width: 30),
                // گالری
                FloatingActionButton(
                  heroTag: 'gallery',
                  backgroundColor: Colors.black54,
                  child: const Icon(Icons.photo_library, color: Colors.white),
                  onPressed: pickImageFromGallery,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
