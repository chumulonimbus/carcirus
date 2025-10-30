// pick_car_controller.dart

import 'package:carcirus/models/car.dart';
import 'package:carcirus/routes/router.dart';
import 'package:flutter/material.dart'; // <- TAMBAHKAN IMPORT INI
import 'package:get/get.dart';

class PickCarController extends GetxController {
  // --- STATE ---

  // Daftar mobil (nantinya bisa di-fetch dari API)
  // Saya gunakan placeholder image dari Imgur yang mirip dengan gambar Anda
  final cars = <Car>[
    Car(
      id: '1',
      type: 'Economic',
      model: 'Nissan Sentra Or Similar',
      price: 300,
      imageUrl: 'assets/images/car/nissan-sentra.png', // Nissan Sentra
    ),
    Car(
      id: '2',
      type: 'Hybrid',
      model: 'Toyota Prius Or Similar',
      price: 350,
      imageUrl: 'assets/images/car/toyota-prius.png', // Toyota Prius
    ),
    Car(
      id: '3',
      type: 'SUV',
      model: 'Nissan Pathfinder Or Similar',
      price: 400,
      imageUrl: 'assets/images/car/nissan-pathfinder.png', // Nissan Pathfinder
    ),
  ].obs;

  // Menyimpan ID mobil yang dipilih.
  // `Rxn<String>` artinya Rx-Variable yang bisa berisi String atau null
  final selectedCarId = Rxn<String>();

  // --- COMPUTED PROPERTIES (Getters) ---

  // Getter untuk mengecek apakah ada mobil yang dipilih
  // Ini akan digunakan untuk meng-enable/disable tombol "Book Now"
  bool get isCarSelected => selectedCarId.value != null;

  // --- ACTIONS (Functions) ---

  // Fungsi untuk memilih mobil
  void selectCar(String carId) {
    if (selectedCarId.value == carId) {
      // Jika mobil yang sama diklik lagi, batalkan pilihan (deselect)
      selectedCarId.value = null;
    } else {
      // Jika mobil lain diklik, update pilihan
      selectedCarId.value = carId;
    }
    // `update()` tidak perlu dipanggil karena kita pakai .value (Rx)
  }

  // Fungsi untuk lanjut ke booking
  void bookNow() {
    if (isCarSelected) {
      // --- MODIFIKASI DIMULAI ---
      // Ganti Get.snackbar dengan Get.dialog
      
      // Ambil context untuk mengakses Theme
      final context = Get.context!; 
      
      Get.dialog(
        Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0), // Sesuai gambar
          ),
          child: Container(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Agar tinggi column pas
              children: [
                // 1. Ikon Sukses
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    // Ambil warna primer dari Theme
                    color: Theme.of(context).primaryColor.withOpacity(0.15), 
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  child: Image.asset(
                    'assets/images/succes-book.png',
                    width: 48,
                  ),
                ),
                const SizedBox(height: 24.0),

                // 2. Judul
                Text(
                  "Your booking has created!", // Persis seperti gambar
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12.0),

                // 3. Subjudul
                Text(
                  "Our team will checking available car and assign it to you", // Persis seperti gambar
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 24.0),

                // 4. Tombol
                Row(
                  children: [
                    // Tombol "Cancel"
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Get.back(); // Tutup dialog
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14.0),
                          foregroundColor: Colors.black87,
                          side: BorderSide(color: Colors.grey.shade300),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: Text(
                          "Cancel",
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.black87
                          )
                        ),
                      ),
                    ),
                    const SizedBox(width: 12.0),
                    // Tombol "See booking"
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Get.back(); // Tutup dialog
                          Get.toNamed(AppRoutes.rent);
                          // TODO: Tambahkan navigasi ke halaman booking
                          // Cth: Get.toNamed('/booking_details'); 
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14.0),
                          // Warna dari theme
                          backgroundColor: Theme.of(context).primaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          "See booking",
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.white
                          )
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        // Dialog tidak bisa ditutup dengan klik di luar
        barrierDismissible: false,
      );
      // --- MODIFIKASI SELESAI ---
      
    } else {
      // Seharusnya tombol tidak bisa diklik, tapi sebagai pengaman
      Get.snackbar(
        'Error',
        'Silakan pilih mobil terlebih dahulu.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}