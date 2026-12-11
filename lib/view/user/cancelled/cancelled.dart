import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:smarkpark_pro/controller/booking_controller.dart';
import 'package:smarkpark_pro/custome_widget/shimmer_tile.dart';
import 'package:smarkpark_pro/utils/app_colors.dart';

class Cancelled extends StatelessWidget {
  const Cancelled({super.key});

  @override
  Widget build(BuildContext context) {
    final BookingController controller = Get.put(BookingController());
    controller.fetchCancelledBookings();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text(
          "Cancelled Bookings",
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 0.5,
          ),
        ),
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.getCancelledBookingLoading.isTrue) {
            return const ShimmerWidget();
          } else if (controller.cancelledBookingList.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.local_parking, size: 60, color: AppColors.grey),
                  SizedBox(height: 12),
                  Text(
                    "No Cancelled Booking Found",
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Click the + button to add a new parking slot.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: AppColors.grey),
                  ),
                ],
              ),
            );
          } else {
            return RefreshIndicator(
              color: AppColors.primaryColor,
              onRefresh: () async {
                controller.fetchCancelledBookings();
              },
              child: ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                itemCount: controller.cancelledBookingList.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final booking = controller.cancelledBookingList[index];
                  return AnimatedContainer(
                    duration: Duration(milliseconds: 300 + index * 50),
                    curve: Curves.easeInOut,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [
                          AppColors.white.withOpacity(0.9),
                          AppColors.white.withOpacity(0.6),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(
                        color: AppColors.primaryColor,
                        width: 1.2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 12,
                          spreadRadius: 1,
                          offset: const Offset(0, 4),
                          color: Colors.black.withOpacity(0.07),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🅿️ Parking Name & Status
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              booking['parkingName'] ?? '',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 20,
                                color: Colors.black87,
                              ),
                            ),
                            _buildStatusChip(),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildInfoRow(
                          Icons.calendar_today_outlined,
                          "Date",
                          DateFormat('dd MMM yyyy').format(
                            (booking['bookingDate'] as Timestamp).toDate(),
                          ),
                          color: AppColors.darkblue,
                        ),
                        const SizedBox(height: 5),
                        _buildInfoRow(
                          Icons.access_time,
                          "Slot",
                          booking['slotTime'] ?? '',
                          color: AppColors.primaryColor,
                        ),
                        const SizedBox(height: 5),
                        _buildInfoRow(
                          Icons.directions_car,
                          "Vehicle",
                          booking['vehicleNumber'] ?? '',
                          color: AppColors.darkgreen,
                        ),
                        const SizedBox(height: 5),
                        _buildInfoRow(
                          Icons.currency_rupee,
                          "Amount",
                          "${booking['totalAmount']}",
                          color: AppColors.darkred,
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          }
        }),
      ),
    );
  }

  Widget _buildStatusChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.darkred.withOpacity(0.15),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.darkred, width: 1),
      ),
      child: const Text(
        "Cancelled",
        style: TextStyle(
          color: AppColors.darkred,
          fontWeight: FontWeight.bold,
          fontSize: 13.5,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value, {
    Color color = AppColors.grey,
  }) {
    return Row(
      children: [
        Icon(icon, size: 22, color: color),
        const SizedBox(width: 12),
        Text(
          "$label: ",
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            color: AppColors.darkgrey,
          ),
        ),
        Flexible(
          child: Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 15,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}
