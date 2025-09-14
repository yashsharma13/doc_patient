import 'dart:async';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class VideoCallScreen extends StatefulWidget {
  final DateTime endTime;
  const VideoCallScreen({super.key, required this.endTime});

  @override
  State<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  CameraController? controller;
  List<CameraDescription>? cameras;
  bool isMuted = false;
  bool isSpeakerOn = false;
  Timer? endCallTimer;

  @override
  void initState() {
    super.initState();
    initCamera();
    final remaining = widget.endTime.difference(DateTime.now());
    if (remaining.inMilliseconds > 0) {
      endCallTimer = Timer(remaining, () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Call ended as per schedule.")),
        );
      });
    }
  }

  Future<void> initCamera() async {
    cameras = await availableCameras();
    if (cameras != null && cameras!.isNotEmpty) {
      controller = CameraController(cameras![0], ResolutionPreset.medium);
      await controller!.initialize();
      if (!mounted) return;
      setState(() {});
    }
  }

  @override
  void dispose() {
    endCallTimer?.cancel();
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (controller == null || !controller!.value.isInitialized) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          CameraPreview(controller!),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _controlButton(
                  icon: isMuted ? Icons.mic_off : Icons.mic,
                  color: isMuted ? Colors.red : Colors.white,
                  onTap: () => setState(() => isMuted = !isMuted),
                ),
                _controlButton(
                  icon: Icons.call_end,
                  color: Colors.red,
                  onTap: () => Navigator.pop(context),
                ),
                _controlButton(
                  icon: isSpeakerOn ? Icons.volume_up : Icons.volume_off,
                  color: Colors.white,
                  onTap: () => setState(() => isSpeakerOn = !isSpeakerOn),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _controlButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        backgroundColor: Colors.grey[800],
        radius: 28,
        child: Icon(icon, color: color, size: 28),
      ),
    );
  }
}
