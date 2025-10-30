import 'package:carcirus/pages/main_container/view/main_container.dart';
import 'package:carcirus/pages/rent/view/pick_car.dart';
import 'package:get/get.dart';

class AppRoutes {
  // route name
  static const String rent = '/';
  static const String pick_car = '/pick_car';

  static List<GetPage> pages = [
    GetPage(
      name: rent,
      page: () => MainContainer()
    ),
    GetPage(
      name: pick_car,
      page: () => PickCar()
    ),
  ];
}