import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:smarkpark_pro/controller/booking_controller.dart';
import 'package:smarkpark_pro/custome_widget/cancel_confirmation_popup.dart';
import 'package:smarkpark_pro/custome_widget/complete_popup.dart';
import 'package:smarkpark_pro/custome_widget/shimmer_tile.dart';
import 'package:smarkpark_pro/utils/app_colors.dart';

class MyBookings extends StatelessWidget {
  const MyBookings({super.key});

  @override
  Widget build(BuildContext context) {
    final BookingController controller = Get.find<BookingController>();
    controller.fetchAllBookings();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text(
          "My Bookings",
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.white),
          onPressed: () => Get.back(),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        return RefreshIndicator(
          color: AppColors.primaryColor,
          onRefresh: () async {
            controller.fetchAllBookings();
          },
          child: controller.getBookingLoading.isTrue
              ? const ShimmerWidget()
              : controller.bookingList.isEmpty
                  ? ListView(
                      // Wrap empty state with ListView so RefreshIndicator works
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: const [
                        SizedBox(height: 80),
                        Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.local_parking,
                                size: 60,
                                color: AppColors.grey,
                              ),
                              SizedBox(height: 12),
                              Text(
                                "No Parkings Found",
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
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: controller.bookingList.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final booking = controller.bookingList[index];

                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 4,
                                spreadRadius: 2,
                                offset: const Offset(0, 2),
                                color: AppColors.primaryColor.withOpacity(0.2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 🅿️ Parking Name & Status
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      (booking['parkingName'] ?? '')
                                          .toString()
                                          .split(' ')
                                          .map((word) => word.isEmpty
                                              ? ''
                                              : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}')
                                          .join(' '),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                  _buildStatusChip(booking['status'] ?? ''),
                                ],
                              ),
                              const SizedBox(height: 12),

                              // 📅 Booking Info Rows
                              _buildInfoRow(
                                Icons.calendar_today,
                                "Date",
                                DateFormat('dd MMM yyyy').format(
                                  (booking['bookingDate'] as Timestamp)
                                      .toDate(),
                                ),
                              ),
                              const SizedBox(height: 8),
                              _buildInfoRow(
                                Icons.access_time,
                                "Slot",
                                booking['slotTime'] ?? '',
                              ),
                              const SizedBox(height: 8),
                              _buildInfoRow(
                                Icons.directions_car,
                                "Vehicle",
                                booking['vehicleNumber'] ?? '',
                              ),
                              const SizedBox(height: 8),
                              _buildInfoRow(
                                Icons.currency_rupee,
                                "Amount",
                                "${booking['totalAmount']}",
                              ),
                              const SizedBox(height: 16),

                              // ✅ Button Row (only if active)
                              if (booking['status'] == 'active') ...[
                                Obx(() {
                                  return Row(
                                    children: [
                                      // Cancel Button
                                      Expanded(
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: AppColors.darkred,
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 12,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                8,
                                              ),
                                            ),
                                          ),
                                          onPressed: controller
                                                  .cancelBookingLoading.value
                                              ? null
                                              : () {
                                                  showCancelConfirmationDialog(
                                                    context,
                                                    booking['id'],
                                                  );
                                                },
                                          child: controller
                                                  .cancelBookingLoading.value
                                              ? const SizedBox(
                                                  width: 20,
                                                  height: 20,
                                                  child:
                                                      CircularProgressIndicator(
                                                    color: AppColors.white,
                                                    strokeWidth: 2,
                                                  ),
                                                )
                                              : const Text(
                                                  "Cancel",
                                                  style: TextStyle(
                                                    color: AppColors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),

                                      // Complete Button
                                      Expanded(
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                AppColors.darkgreen,
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 12,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                8,
                                              ),
                                            ),
                                          ),
                                          onPressed: () {
                                            showCompleteConfirmationDialog(
                                              context,
                                              booking['id'],
                                            );
                                          },
                                          child: const Text(
                                            "Complete",
                                            style: TextStyle(
                                              color: AppColors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }),
                              ],
                            ],
                          ),
                        );
                      },
                    ),
        );
      }),
    );
  }

  Widget _buildStatusChip(String status) {
    Color color;
    String label;

    switch (status.toLowerCase()) {
      case 'active':
        color = AppColors.orange;
        label = "Active";
        break;
      case 'completed':
        color = AppColors.darkgreen;
        label = "Completed";
        break;
      case 'cancelled':
        color = AppColors.darkred;
        label = "Cancelled";
        break;
      default:
        color = AppColors.grey;
        label = "Unknown";
    }

    return Chip(
      backgroundColor: color.withOpacity(0.1),
      side: const BorderSide(
        color: AppColors.primaryColor,
        width: 1.2,
      ),
      label: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey.shade700),
        const SizedBox(width: 8),
        Text("$label: ",
            style: const TextStyle(
                fontWeight: FontWeight.w500, color: AppColors.black)),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w400),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
