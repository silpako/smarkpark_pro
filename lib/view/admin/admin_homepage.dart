import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarkpark_pro/controller/booking_controller.dart';
import 'package:smarkpark_pro/controller/homepage_controller.dart';
import 'package:smarkpark_pro/custome_widget/logout_popup.dart';
import 'package:smarkpark_pro/custome_widget/shimmer_tile.dart';
import 'package:smarkpark_pro/utils/app_colors.dart';
import 'package:smarkpark_pro/view/admin/cancelled_parking/cancelled_parking_main.dart';
import 'package:smarkpark_pro/view/admin/currently_parked/currently_parked.dart';
import 'package:smarkpark_pro/view/admin/homepage_single_card.dart';
import 'package:smarkpark_pro/view/admin/parkings/parking_main.dart';

class AdminHomepage extends StatefulWidget {
  const AdminHomepage({super.key});

  @override
  State<AdminHomepage> createState() => _AdminHomepageState();
}

class _AdminHomepageState extends State<AdminHomepage> {
  final bookingController = Get.put(BookingController());
  late final HomepageController homepageController;

  @override
  void initState() {
    super.initState();
    homepageController = Get.find<HomepageController>();
    bookingController.fetchAllCancelledBookingsForAdmin();
    homepageController.getAllCounts();
  }

  // Pull-to-refresh function
  Future<void> _onRefresh() async {
    await Future.wait([
      homepageController.getAllCounts(),
      bookingController.fetchAllCancelledBookingsForAdmin(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.primaryColor,
        toolbarHeight: screenHeight * 0.10,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleAvatar(
              radius: screenWidth * 0.07,
              child: const Icon(Icons.person),
            ),
            SizedBox(width: screenWidth * 0.03),
            Expanded(
              child: Text(
                "welcome Admin",
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: screenWidth * 0.05,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            InkWell(
              onTap: () {
                showLogoutDialog(context);
              },
              child: const Icon(Icons.logout, color: AppColors.white),
            ),
          ],
        ),
      ),
      body: Obx(() {
        return RefreshIndicator(
          color: AppColors.primaryColor,
          onRefresh: _onRefresh,
          child: controllerBody(screenHeight, screenWidth),
        );
      }),
    );
  }

  Widget controllerBody(double screenHeight, double screenWidth) {
    if (homepageController.isLoading.isTrue) {
      return const ShimmerWidget();
    } else {
      return SingleChildScrollView(
        physics:
            const AlwaysScrollableScrollPhysics(), // Required for RefreshIndicator
        child: Column(
          children: [
            Container(
              height: screenHeight * 0.03,
              width: screenWidth * screenWidth,
              decoration: const BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadiusDirectional.only(
                  bottomStart: Radius.circular(40),
                  bottomEnd: Radius.circular(40),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.025),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  HomepageSingleCard(
                    cardIcon: Icons.local_parking_outlined,
                    cardText: "Total Parkings",
                    count: homepageController.countMap['totalParkings'] ?? 0,
                    classBuilder: () => ParkingMain(),
                  ),
                  HomepageSingleCard(
                    cardIcon: Icons.directions_car,
                    cardText: "Currently Parked",
                    count: homepageController.countMap['currentlyParked'] ?? 0,
                    classBuilder: () => CurrentlyParked(),
                  ),
                ],
              ),
            ),
            SizedBox(height: screenHeight * 0.025),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  HomepageSingleCard(
                    cardIcon: Icons.account_balance_wallet,
                    cardText: "Total Revenue",
                    count:
                        (homepageController.countMap['totalRevenue'] ?? 0.0)
                            .toInt(),
                  ),
                  HomepageSingleCard(
                    cardIcon: Icons.cancel,
                    cardText: "Cancelled Bookings",
                    count:
                        homepageController.countMap['cancelledBookings'] ?? 0,
                    classBuilder: () => CancelledParkingMain(),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
  }
}
