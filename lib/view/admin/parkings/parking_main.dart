import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:smarkpark_pro/controller/parking_controller.dart';
import 'package:smarkpark_pro/custome_widget/shimmer_tile.dart';
import 'package:smarkpark_pro/utils/app_colors.dart';
import 'package:smarkpark_pro/view/admin/parkings/new_parking.dart';
import 'package:smarkpark_pro/view/admin/parkings/single_parking_card.dart';

class ParkingMain extends StatelessWidget {
  const ParkingMain({super.key});

  @override
  Widget build(BuildContext context) {
    final ParkingController controller = Get.put(ParkingController());

    // Initial fetch
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchAllParkings();
    });

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 4,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
        ),
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: const Icon(Icons.arrow_back_rounded, color: Colors.white),
        ),
        title: const Text(
          "Parking Management",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        color: AppColors.primaryColor,
        onRefresh: () async {
          controller.fetchAllParkings();
        },
        child: Obx(() {
          if (controller.getParkingLoading.isTrue) {
            return const ShimmerWidget();
          } else if (controller.parkingList.isEmpty) {
            return const SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: SizedBox(
                height: 400,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.local_parking, size: 60, color: Colors.grey),
                      SizedBox(height: 12),
                      Text(
                        "No Parkings Found",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Click the + button to add a new parking slot.",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
            );
          } else {
            return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              itemBuilder: (context, index) => SingleParkingCard(index: index),
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemCount: controller.parkingList.length,
            );
          }
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => const NewParking());
        },
        backgroundColor: AppColors.primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
