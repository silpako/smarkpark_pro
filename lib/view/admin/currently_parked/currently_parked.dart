import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarkpark_pro/controller/booking_controller.dart';
import 'package:smarkpark_pro/custome_widget/shimmer_tile.dart';
import 'package:smarkpark_pro/utils/app_colors.dart';
import 'package:smarkpark_pro/view/admin/currently_parked/single_currently_parked_tile.dart';

class CurrentlyParked extends StatelessWidget {
  const CurrentlyParked({super.key});

  @override
  Widget build(BuildContext context) {
    final BookingController controller = Get.put(BookingController());

    // Initial API call
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchAllBookingsForAdmin();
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
          child: const Icon(Icons.arrow_back_rounded, color: AppColors.white),
        ),
        title: const Text(
          "Currently Parked",
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        color: AppColors.primaryColor,
        onRefresh: () async {
          controller.fetchAllBookingsForAdmin();
        },
        child: Obx(() {
          if (controller.getBookingForAdminLoading.isTrue) {
            return const ShimmerWidget();
          } else if (controller.bookingListForAdmin.isEmpty) {
            return const SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Center(
                  child: Text(
                    "No Booking Available",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            );
          } else {
            return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
              itemCount: controller.bookingListForAdmin.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: SingleCurrentlyParkedTile(index: index),
              ),
              separatorBuilder: (_, __) => const SizedBox(height: 0),
            );
          }
        }),
      ),
    );
  }
}
