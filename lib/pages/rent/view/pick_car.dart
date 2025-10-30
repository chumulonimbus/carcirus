import 'package:carcirus/models/car.dart';
import 'package:carcirus/pages/rent/controller/pick_car_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Gunakan GetView untuk akses controller yang mudah
class PickCar extends GetView<PickCarController> {
  const PickCar({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi controller. GetX akan mengelolanya.
    Get.put(PickCarController());

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Pick a Car', // Sesuai gambar
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        // Tambahkan tombol kembali sesuai gambar
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      backgroundColor: Colors.white, // Latar belakang putih
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        // Ambil jumlah mobil dari controller
        itemCount: controller.cars.length,
        itemBuilder: (context, index) {
          final car = controller.cars[index];
          // Gunakan Obx untuk 'listen' perubahan pada selectedCarId
          return Obx(() {
            final isSelected = controller.selectedCarId.value == car.id;
            return _CarCard(
              car: car,
              isSelected: isSelected,
              // Panggil fungsi selectCar di controller saat di-tap
              onTap: () => controller.selectCar(car.id),
            );
          });
        },
      ),
      // Gunakan bottomNavigationBar untuk tombol "Book Now"
      bottomNavigationBar: const _BookNowButton(),
    );
  }
}

// Widget private untuk tombol "Book Now"
class _BookNowButton extends GetView<PickCarController> {
  const _BookNowButton();

  @override
  Widget build(BuildContext context) {
    // Obx memantau perubahan state untuk meng-update UI tombol
    return Obx(() {
      // Ambil status apakah tombol harus aktif dari controller
      final isEnabled = controller.isCarSelected;
      
      return Container(
        // Beri warna putih agar konsisten jika tema gelap
        color: Colors.white, 
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0)
            .copyWith(
                // Beri padding bawah agar tidak terlalu mepet safe area
                bottom: MediaQuery.of(context).padding.bottom + 12.0),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            // Panggil controller.bookNow() saat ditekan
            onPressed: isEnabled ? controller.bookNow : null,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              // Warna berubah berdasarkan status isEnabled (sesuai gambar)
              backgroundColor: isEnabled
                  ? Theme.of( context).primaryColor
                  : Theme.of( context).primaryColor.withOpacity(0.9), // Warna hijau muda
              disabledBackgroundColor: Theme.of( context).primaryColor.withOpacity(0.5), // Warna disabled
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              elevation: 0,
            ),
            child: Text(
              'Book Now',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: isEnabled ? Colors.white : Colors.white.withOpacity(0.9),
              )
            ),
          ),
        ),
      );
    });
  }
}

// Widget private untuk Card Mobil
class _CarCard extends StatelessWidget {
  final Car car;
  final bool isSelected;
  final VoidCallback onTap;

  const _CarCard({
    required this.car,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            // Warna dan ketebalan border berubah berdasarkan status isSelected
            color: isSelected
                ? Theme.of(context).primaryColor // Warna hijau
                : Colors.grey.shade300,
            width: isSelected ? 2.0 : 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Gambar mobil
            Image.asset(
              car.imageUrl,
              height: 120,
              fit: BoxFit.contain,
              // Fallback jika gambar error
              errorBuilder: (context, error, stackTrace) => Container(
                height: 120,
                color: Colors.grey[200],
                child:
                    const Icon(Icons.directions_car, size: 50, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 16.0),
            // Detail teks (Type, Model, dan Harga)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Kolom untuk Tipe dan Model
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      car.type,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      car.model,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey.shade600,
                          ),
                    ),
                  ],
                ),
                // Teks untuk Harga
                Row(
                  children: [                    
                    Text(
                      '\$${car.price}',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Text(
                      '/week',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey.shade600,
                          ),
                    ),
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}