import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarkpark_pro/error_response/error_message.dart';
import 'package:smarkpark_pro/error_response/success_message.dart';
import 'package:smarkpark_pro/firebase/firebase_function.dart';
import 'package:smarkpark_pro/view/admin/parkings/parking_main.dart';


class ParkingController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool getParkingLoading = false.obs;
  RxBool deleteParkingLoading = false.obs;
  RxBool isEditingLoading = false.obs;
  RxList<Map<String, dynamic>> parkingList = <Map<String, dynamic>>[].obs;
  final firebaseFunctions = FirebaseFunctions();

  @override
  void onInit() {
    super.onInit();
    fetchAllParkings();
  }

  Future<void> addParking(
    BuildContext context,
    parkingName,
    description,
    location,
    amountString,
    fineAmountString,
    numberOfSlots,
  ) async {
    try {
      isLoading(true);
      double amount = double.parse(amountString);
      double fineAmount = double.parse(fineAmountString);
      int slots = int.parse(numberOfSlots);

      final result = await firebaseFunctions.postParking(
        parkingName: parkingName,
        description: description,
        location: location,
        amount: amount,
        fineAmount: fineAmount,
        noOfSlot: slots,
      );

      if (result == null) {
        if (!context.mounted) return;
        showSuccessMessage(context, "Parking Created Successfully!");
        fetchAllParkings();
        Get.off(() => ParkingMain());
      } else if (result == "Parking name already exists.") {
        if (!context.mounted) return;
        showOverlayError(context, "Parking name already exists.");
      } else {
        if (!context.mounted) return;
        showOverlayError(context, "Can't create parking.");
      }
    } catch (e) {
      print('Unexpected error: $e');
    } finally {
      isLoading(false);
    }
  }

  void fetchAllParkings() async {
    try {
      getParkingLoading(true);

      // await firebaseFunctions.deleteAllBookings();

      List<Map<String, dynamic>> parkings =
          await firebaseFunctions.getParking();

      parkingList.clear();

      if (parkings.isNotEmpty) {
        parkingList.assignAll(parkings);
      }
    } catch (e) {
      print("error occured while getting: $e");
    } finally {
      getParkingLoading(false);
    }
  }

  void deleteParking(String id) async {
    try {
      deleteParkingLoading(true);

      final result = await firebaseFunctions.deleteParking(id);

      if (result == null) {
        fetchAllParkings();
        Get.snackbar(
          "Success",
          "Parking deleted successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        // Handle error
        Get.snackbar(
          "Error",
          result,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("Error while deleting: $e");
      Get.snackbar(
        "Error",
        "Something went wrong",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      deleteParkingLoading(false);
    }
  }

  Future<void> updateParking(
    String id,
    String name,
    String description,
    String location,
    String amount,
    String fineAmount,
    String noOfSlots,
  ) async {
    try {
      isEditingLoading(true);

      int slots = int.parse(noOfSlots);

      final result = await firebaseFunctions.updateParking(
        id,
        name,
        description,
        location,
        amount,
        fineAmount,
        slots,
      );

      if (result == null) {
        fetchAllParkings();
        Get.back();

        Get.snackbar(
          "Success",
          "Parking updated successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Error",
          "Update failed",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Update failed",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isEditingLoading(false);
    }
  }
}
