import 'package:flutter/material.dart';
import 'package:flutter_application/presentation/home/controller/home_controller.dart';
import 'package:flutter_application/presentation/videoPage/controller/video_page_controller.dart';
import 'package:get/get.dart';

class VideoPagePage extends StatefulWidget {
  const VideoPagePage({super.key});

  @override
  State<VideoPagePage> createState() => _VideoPagePageState();
}

class _VideoPagePageState extends State<VideoPagePage> {
  late final VideoPageController controller;

  @override
  void initState() {
    Get.put(VideoPageController());
    controller = Get.find();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final arrgument = Get.parameters;
    controller.duration.value = Duration(
      seconds: double.parse(arrgument["duration"]!).toInt(),
    );
    return Obx(() {
      if (controller.isLoading.value) {
        return Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      }
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Duration: ${controller.duration.value.abs().inHours.toString().padLeft(2, '0')}:${controller.duration.value.abs().inMinutes.remainder(60).toString().padLeft(2, '0')}:${controller.duration.value.abs().inSeconds.remainder(60).toString().padLeft(2, '0')}",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  await controller.updateSessionDuration(
                    docId: arrgument["id"]!,
                    data: controller.duration.value.inSeconds.toString(),
                  );

                  Get.back();
                },
                style: ButtonStyle(
                  minimumSize: WidgetStatePropertyAll(Size(50, 35)),
                  side: WidgetStatePropertyAll(BorderSide.none),
                  backgroundColor: WidgetStatePropertyAll(
                    const Color.fromARGB(255, 248, 49, 49),
                  ),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide.none,
                    ),
                  ),
                ),
                child: Text(
                  "End Sessions",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
