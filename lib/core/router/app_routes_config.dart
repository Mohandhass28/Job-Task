import 'package:flutter_application/presentation/home/page/home_page.dart';
import 'package:flutter_application/presentation/videoPage/page/video_page_page.dart';
import 'package:flutter_application/root_page.dart';
import 'package:get/get.dart';

import 'middleware/auth_middleware.dart';
part "router_name.dart";

class RouteManager {
  static final _authMiddleware = AuthMiddleware();

  static AuthMiddleware get getauthMiddleware => _authMiddleware;

  static List<GetPage> get pages => [
    GetPage(
      name: RouterName.ROOT,
      page: () => RootPage(),
      middlewares: [getauthMiddleware],
    ),
    GetPage(
      name: RouterName.HOME,
      page: () => HomePage(),
      middlewares: [getauthMiddleware],
    ),
    GetPage(
      name: RouterName.VIDRO_PAGE,
      page: () => VideoPagePage(),
      middlewares: [getauthMiddleware],
    ),
  ];
}
