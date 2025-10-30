import 'package:carcirus/pages/main_container/controller/main_container_controller.dart';
import 'package:carcirus/pages/rent/view/rent.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconamoon/iconamoon.dart';

class MainContainer extends StatelessWidget {
  const MainContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final mainControl = Get.put(MainContainerController());
    return Obx((){
      return Scaffold(
        body: switch (mainControl.currentIndex.value) {
          0 => const Rent(),
          // 1 => const DeliveryOrder(),
          // 2 => const Alert(),
          // 3 => const Return(),
          // 4 => const DocSubmission(),
          _ => const Center(child: Text('Page not found')),
        },
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.white,
          elevation: 4,
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 12.0,
          unselectedFontSize: 12.0,
          currentIndex: mainControl.currentIndex.value,
          // onTap: mainControl.changePage,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.car_rental_outlined),
              label: 'Rent',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.directions_car_outlined),
              label: 'My Car',
            ),
            BottomNavigationBarItem(
              icon: Icon(IconaMoon.invoice),
              label: 'My Bills',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_3_outlined),
              label: 'Profile',
            ),
          ],
        ),
      );
    });
  }
}