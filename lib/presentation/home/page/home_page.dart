import 'package:flutter/material.dart';
import 'package:flutter_application/presentation/home/controller/home_controller.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    return Obx(() {
      return Scaffold(
        appBar: AppBar(
          title: Text("Upcoming Sessions"),
        ),
        body: SafeArea(
          child: ListView.builder(
            itemCount: controller.homeModel.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return SessionsWidget(
                id: controller.homeModel[index].id,
                duration: controller.homeModel[index].duration,
              );
            },
          ),
        ),
      );
    });
  }
}

class SessionsWidget extends StatelessWidget {
  const SessionsWidget({
    super.key,
    required this.id,
    required this.duration,
  });

  final String id;
  final String duration;

  @override
  Widget build(BuildContext context) {
    print(duration);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(
            "Session Id: $id",
            style: TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              await Permission.camera
                  .onDeniedCallback(() {})
                  .onGrantedCallback(() {
                    Permission.microphone.onGrantedCallback(
                      () {
                        Get.toNamed("/video_page");
                        Get.parameters = {
                          "id": id,
                          "duration": duration.toString(),
                        };
                      },
                    ).request();
                  })
                  .onPermanentlyDeniedCallback(() {})
                  .onRestrictedCallback(() {})
                  .onLimitedCallback(() {})
                  .onProvisionalCallback(() {})
                  .request();
            },
            style: ButtonStyle(
              minimumSize: WidgetStatePropertyAll(Size(50, 35)),
              side: WidgetStatePropertyAll(BorderSide.none),
              backgroundColor: WidgetStatePropertyAll(
                const Color.fromARGB(255, 49, 158, 248),
              ),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide.none,
                ),
              ),
            ),
            child: Text(
              "Join Sessions",
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
