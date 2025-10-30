import 'package:carcirus/pages/rent/controller/rent_controller.dart';
import 'package:carcirus/routes/router.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:google_fonts/google_fonts.dart';

class Rent extends StatelessWidget {
  const Rent({super.key});

  @override
  Widget build(BuildContext context) {
    var useRentController = Get.put(RentController());
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            // Widget ini ditarik ke atas untuk menimpa header
            Transform.translate(
              offset: const Offset(0, -80),
              child: Column(
                children: [
                  _buildBookingCard(context, useRentController),
                  const SizedBox(height: 24),
                  _buildWhySection(context),
                  const SizedBox(height: 24),
                  _buildHowToSection(context),
                ],
              ),
            ),
          ],
        ),
      )
    );
  }

  void _showDatePicker(BuildContext context, RentController controller) {
    // Ini adalah state SEMENTARA, hanya untuk bottom sheet
    DateTime? tempSelectedDate = controller.selectedDate.value;
    const double calendarFixedHeight = 420.0;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setSheetState) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text('Pick-up Date',
                    style: TextStyle(
                      fontWeight: FontWeight.bold, 
                      fontSize: 18
                    )
                  ),
                  const SizedBox(height: 36),
                  SizedBox(
                    height: calendarFixedHeight,
                    child: TableCalendar(
                      rowHeight: 50,
                      daysOfWeekHeight: 20,
                      focusedDay: tempSelectedDate!,
                      firstDay: DateTime(1945, 1, 1),
                      lastDay: DateTime(2100, 12, 31),
                      selectedDayPredicate: (day) =>
                          isSameDay(tempSelectedDate, day),
                      onDaySelected: (selectedDay, focusedDay) {
                        setSheetState(() {
                          tempSelectedDate = selectedDay;
                        });
                      },
                      headerStyle: HeaderStyle(
                        titleCentered: true,
                        formatButtonVisible: false,
                        titleTextStyle: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                        leftChevronIcon:
                            const Icon(Icons.chevron_left, color: Colors.black54),
                        rightChevronIcon: const Icon(Icons.chevron_right,
                            color: Colors.black54),
                        headerPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                        headerMargin: EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 1
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      calendarStyle: CalendarStyle(

                        selectedDecoration: BoxDecoration(
                          color: Theme.of(context).primaryColor, // Warna hijau
                          shape: BoxShape.circle,
                        ),
                        selectedTextStyle: const TextStyle(color: Colors.white),
                        todayDecoration: BoxDecoration(
                          color: Colors.grey[300],
                          shape: BoxShape.circle,
                        ),
                      ),
                      daysOfWeekStyle: const DaysOfWeekStyle(
                        weekdayStyle: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold),
                        weekendStyle: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 36),
                  Container(
                    margin: const EdgeInsets.only(bottom: 42),
                    width: double.infinity,
                    child: ElevatedButton(
                      style: Theme.of(context).elevatedButtonTheme.style,
                      onPressed: () {
                        if (tempSelectedDate != null) {
                          controller.updateSelectedDate(tempSelectedDate!);
                        }
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Apply',
                        style: TextStyle(
                          fontFamily: GoogleFonts.inter().fontFamily,
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showTimePicker(BuildContext context, RentController controller) {
    // State sementara untuk picker di bottom sheet
    TimeOfDay tempSelectedTime = controller.selectedTime.value;
    int selectedHour = tempSelectedTime.hour;
    int selectedMinute = tempSelectedTime.minute;
    // 0 = AM, 1 = PM
    int selectedPeriod = selectedHour >= 12 ? 1 : 0;

    // Konversi jam ke format 12 jam untuk picker
    int initialHour12 = selectedHour % 12;
    if (initialHour12 == 0) initialHour12 = 12; // Jam 0 dan 12 jadi 12

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder( // Agar picker bisa update saat di-scroll
          builder: (BuildContext context, StateSetter setSheetState) {
            return Container(
              height: 350, // Sesuaikan tinggi bottom sheet
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       Text('Pick-up Time', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                       IconButton(
                         icon: const Icon(Icons.close),
                         onPressed: () => Navigator.pop(context),
                       ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Picker Jam, Menit, AM/PM
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Jam (1-12)
                        _buildPicker(
                          context: context,
                          itemCount: 12,
                          initialItem: initialHour12 -1, // Index dari 0-11
                          onSelectedItemChanged: (index) {
                            setSheetState(() {
                                selectedHour = (index + 1); // Nilai 1-12
                                // Jika AM/PM = PM, tambahkan 12 (kecuali jam 12 PM)
                                if(selectedPeriod == 1 && selectedHour != 12) {
                                   selectedHour += 12;
                                }
                                // Jika AM/PM = AM dan jam 12 AM, set jadi 0
                                if(selectedPeriod == 0 && selectedHour == 12) {
                                  selectedHour = 0;
                                }
                            });
                          },
                          valueBuilder: (index) => (index + 1).toString().padLeft(2, '0'),
                        ),
                        const Text(" : ", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                        // Menit (0-59)
                        _buildPicker(
                          context: context,
                          itemCount: 60,
                          initialItem: selectedMinute, // Index 0-59
                          onSelectedItemChanged: (index) {
                            setSheetState(() {
                              selectedMinute = index;
                            });
                          },
                          valueBuilder: (index) => index.toString().padLeft(2, '0'),
                        ),
                        const SizedBox(width: 10),
                        // AM/PM
                        _buildPicker(
                          context: context,
                          itemCount: 2,
                          initialItem: selectedPeriod, // 0=AM, 1=PM
                          onSelectedItemChanged: (index) {
                             setSheetState(() {
                                selectedPeriod = index;
                                // Update jam 24 jam berdasarkan AM/PM baru
                                if (index == 1) { // PM
                                  if (selectedHour < 12) selectedHour += 12;
                                } else { // AM
                                  if (selectedHour >= 12) selectedHour -= 12;
                                }
                             });
                          },
                           valueBuilder: (index) => index == 0 ? 'AM' : 'PM',
                           itemExtent: 50, // Lebar kolom AM/PM
                        ),
                      ],
                    ),
                  ),

                  // Tombol Apply
                  Container(
                     margin: const EdgeInsets.only(bottom: 20, top: 10),
                     width: double.infinity,
                    child: ElevatedButton(
                      style: Theme.of(context).elevatedButtonTheme.style,
                      onPressed: () {
                         // Buat TimeOfDay baru dari hasil pilihan
                         final finalTime = TimeOfDay(hour: selectedHour, minute: selectedMinute);
                         // Panggil controller untuk update state
                         controller.updateSelectedTime(finalTime);
                         Navigator.pop(context); // Tutup sheet
                      },
                      child: Text(
                        'Apply',
                         style: TextStyle(
                           fontFamily: GoogleFonts.inter().fontFamily,
                           color: Colors.white,
                           fontSize: 16,
                           fontWeight: FontWeight.w600,
                         ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildPicker({
    required BuildContext context,
    required int itemCount,
    required int initialItem,
    required ValueChanged<int> onSelectedItemChanged,
    required String Function(int) valueBuilder,
    double itemExtent = 40.0, // Tinggi setiap item
  }) {
    return SizedBox(
      width: 70, // Lebar kolom picker
      child: CupertinoPicker(
        scrollController: FixedExtentScrollController(initialItem: initialItem),
        itemExtent: itemExtent,
        onSelectedItemChanged: onSelectedItemChanged,
        selectionOverlay: CupertinoPickerDefaultSelectionOverlay(
           background: Colors.transparent, // Hapus background overlay default
        ),
         // Efek Magnifier
        diameterRatio: 100,
        magnification: 1,
        useMagnifier: false,
        squeeze: 0.8,
        // Garis pemisah atas bawah (optional, sesuaikan style)
        looping: false, // Agar bisa scroll terus menerus
        children: List<Widget>.generate(itemCount, (int index) {
          return Center(
            child: Text(
              valueBuilder(index),
              style: const TextStyle(fontSize: 22.0),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    // 1. Dapatkan tinggi status bar (area jam, baterai, dll) secara dinamis
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    return Container(
      width: double.infinity,
      // 2. Gunakan tinggi status bar + padding yang Anda inginkan (misal: 20)
      padding: EdgeInsets.fromLTRB(24, statusBarHeight + 16, 24, 110), 
      color: const Color(0xFF0D47A1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            'assets/images/logo-app.png',
            width: 150,
            fit: BoxFit.fill,
          ),
          const SizedBox(height: 16),
          Text(
            'Looking for a car rental?',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontFamily: 'Inter',
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0
            )
          ),
          SizedBox(height: 8),
          Text(
            "Book now and enjoy 10% off your first week's rental!",
            style: TextStyle(
              fontFamily: 'Open Sans',
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingCard(BuildContext context, RentController controller) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Input Tanggal
          Text(
            'Pick-up Date',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontFamily: 'Open Sans',
              fontWeight: FontWeight.w600,
              color: Colors.black
            )
          ),
          const SizedBox(height: 4),
          TextFormField(
            readOnly: true,
            controller: controller.dateController,
            decoration: const InputDecoration(
              labelStyle: TextStyle(color: Colors.black54),
              border: OutlineInputBorder(),
              suffixIcon: Icon(Icons.calendar_month_outlined),
            ),
            onTap: () {
              _showDatePicker(context, controller);
            },
          ),
          const SizedBox(height: 16),
          Text(
            'Pick-up Time',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontFamily: 'Open Sans',
              fontWeight: FontWeight.w600,
              color: Colors.black
            )
          ),
          // Input Waktu
          TextFormField(
            readOnly: true,
            controller: controller.timeController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              suffixIcon: Icon(Icons.access_time_outlined),
            ),
            onTap: () {
              _showTimePicker(context, controller);
            },
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              Get.toNamed(AppRoutes.pick_car);
            },
            style: Theme.of(context).elevatedButtonTheme.style,
            child: Text(
              'Select My Car',
              style: TextStyle(
                fontFamily: GoogleFonts.inter().fontFamily,
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhySection(BuildContext context) {
    final List<Map<String, String>> whyItems = [
      {'image': 'assets/images/rent/benefit1.png', 'text': 'Start with \$300/week'},
      {'image': 'assets/images/rent/benefit2.png', 'text': 'Reasonable price'},
      {'image': 'assets/images/rent/benefit3.png', 'text': 'Well maintained cars'},
      {'image': 'assets/images/rent/benefit4.png', 'text': 'Drive with unlimited mileage'},
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Teks dengan 2 style berbeda
          RichText(
            text: TextSpan(
              style: TextStyle(
                fontSize: 20,
                fontFamily: 'Open Sans', // Pastikan font family sama
              ),
              children: [
                TextSpan(
                  text: 'Why ',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600
                  ),
                ),
                TextSpan(
                  text: 'CarCirus',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w800
                  ), // Warna biru
                ),
              ],
            ),
          ),
          // const SizedBox(height: 16),
          // Grid 2x2 untuk fitur
          GridView.builder(
            padding: const EdgeInsets.only(top: 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // Tetap 2 kolom
              
              // 3. Jarak vertikal antar item grid
              mainAxisSpacing: 10,
              
              // 4. Jarak horizontal antar item grid
              crossAxisSpacing: 10,
              
              // 5. Tentukan TINGGI PASTI di sini untuk menghilangkan gap internal
              // Sesuaikan nilai 48 ini jika konten Anda lebih tinggi
              mainAxisExtent: 68,
            ),
            itemCount: whyItems.length, // Tentukan jumlah item
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              // Ambil data item
              final item = whyItems[index];
              // Kembalikan widget item Anda
              return _buildFeatureItem(item['image']!, item['text']!);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(String imagePath, String text) {
    return Row(
      children: [
        // Placeholder untuk ikon ilustrasi
        Image.asset(
          imagePath,
          width: 32,
          fit: BoxFit.fill,
        ),
        const SizedBox(width: 12),
        // Flexible agar teks tidak overflow
        Flexible(
          child: Text(
            text,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }

  Widget _buildHowToSection(BuildContext context,) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'How to rent car',
            style: TextStyle(
              fontFamily: 'Open Sans',
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: IntrinsicHeight(
              child: Row(
                children: [
                  _buildStepCard(
                    context,
                    '1',
                    'Find your ride',
                    'Set your pick-up date & time. Tap ‘Book Now’ to make a reservation for available car.',
                  ),
                  const SizedBox(width: 16),
                  _buildStepCard(
                    context,
                    '2',
                    'Fill the submission form',
                    'You can fill the form submission and we are going to make sure you are provided by our services.',
                  ),
                  const SizedBox(width: 16),
                  _buildStepCard(
                    context,
                    '3',
                    'Sign your digital contract',
                    'Adjust your budget and start to sign the contract. Pickup your car (Available location at San Fransisco).',
                  ),
                  const SizedBox(width: 16),
                  _buildStepCard(
                    context,
                    '4',
                    'Drive free with happiness',
                    'CarCirus will help you to experience the best rent services.',
                  ),
                ],
              ),
            )
          ),
        ],
      ),
    );
  }

  Widget _buildStepCard(BuildContext context, String number, String title, String description) {
    return Container(
      width: 250, // Lebar kartu
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Theme.of(context).primaryColor, // Hijau
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontFamily: 'Open Sans',
              fontWeight: FontWeight.w700,
            )
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontFamily: 'Open Sans',
              fontWeight: FontWeight.w400,
              color: Colors.black45
            ),
          ),
        ],
      ),
    );
  }
}