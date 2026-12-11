import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarkpark_pro/controller/customer_controller.dart';
import 'package:smarkpark_pro/utils/app_assets.dart';
import 'package:smarkpark_pro/utils/app_colors.dart';
import 'package:smarkpark_pro/view/user/book_now_page.dart';

class SingleCard extends StatelessWidget {
  final int index;
  const SingleCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final CustomerController controller = Get.find<CustomerController>();
    final parking = controller.parkingList[index];
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primaryColor,
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            (parking['parkingName'] ?? '')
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
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: 100,
                  width: 100,
                  child: Image.asset(
                    AppAssets.splashScreenImg,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      (parking['description'] ?? '').toString().isEmpty
                          ? ''
                          : '${parking['description'][0].toUpperCase()}${parking['description'].toString().substring(1).toLowerCase()}',
                      style: const TextStyle(fontSize: 14, height: 1.4),
                      softWrap: true,
                    ),
                    const SizedBox(height: 5),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Location: ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            (parking['location'] ?? '').toString().isEmpty
                                ? ''
                                : '${parking['location'].toString()[0].toUpperCase()}${parking['location'].toString().substring(1).toLowerCase()}',
                            style: const TextStyle(fontSize: 14),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Charge/day: ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          "Rs. ${parking['amount'] ?? ''}",
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  if (parking['availableSlots'] != null)
                    Text(
                      parking['availableSlots'] > 0
                          ? "${parking['availableSlots']} slots available"
                          : "No slots available",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: parking['availableSlots'] > 0
                            ? AppColors.darkgreen // show green if available
                            : AppColors.darkred, // red if none
                      ),
                    ),
                ],
              ),
              GestureDetector(
                onTap: (parking['availableSlots'] != null &&
                        parking['availableSlots'] > 0)
                    ? () {
                        Get.to(
                          () => BookNowPage(
                            parkingId: parking['id'] ?? '',
                            parkingName: parking['parkingName'] ?? '',
                            description: parking['description'] ?? '',
                            amount: parking['amount'] ?? '',
                            location: parking['location'] ?? '',
                          ),
                        );
                      }
                    : null, // ❌ disables tap if no slots
                child: Container(
                  height: 44,
                  width: 150,
                  decoration: BoxDecoration(
                    color: (parking['availableSlots'] != null &&
                            parking['availableSlots'] > 0)
                        ? AppColors.primaryColor
                        : AppColors.grey, // greyed out if no slots
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      (parking['availableSlots'] != null &&
                              parking['availableSlots'] > 0)
                          ? "Book Now"
                          : "Unavailable",
                      style: const TextStyle(
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      //),
    );
  }
}
