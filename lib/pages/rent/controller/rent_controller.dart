import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class RentController extends GetxController {
  
  // 1. STATE MANAGEMENT
  // Menyimpan tanggal yang dipilih sebagai variabel reaktif (.obs)
  final selectedDate = DateTime.now().obs; // Contoh tanggal awal
  
  // Controller untuk text field
  late TextEditingController dateController;

  final selectedTime = TimeOfDay.now().obs;
  late TextEditingController timeController;

  // 2. LIFECYCLE: onInit (Pengganti initState)
  @override
  void onInit() {
    super.onInit();
    // Inisialisasi text controller dengan tanggal awal
    dateController = TextEditingController(
      text: DateFormat('MMM d, EEEE').format(selectedDate.value),
    );

    timeController = TextEditingController(
      text: formatTimeOfDay(selectedTime.value),
    );
  }

  // 3. LIFECYCLE: onClose (Pengganti dispose)
  @override
  void onClose() {
    dateController.dispose();
    timeController.dispose();
    super.onClose();
  }

  // 4. BUSINESS LOGIC
  // Fungsi ini akan dipanggil dari UI saat tombol 'Apply' ditekan
  void updateSelectedDate(DateTime newDate) {
    selectedDate.value = newDate; // Update state reaktif
    dateController.text = DateFormat('MMM d, EEEE').format(newDate); // Update text field
  }

  void updateSelectedTime(TimeOfDay newTime) {
    selectedTime.value = newTime;
    timeController.text = formatTimeOfDay(newTime); // Update text field
  }

  String formatTimeOfDay(TimeOfDay tod) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, tod.hour, tod.minute);
    final format = DateFormat.jm(); // Format AM/PM (misal: 5:08 PM)
    return format.format(dt);
  }
}
