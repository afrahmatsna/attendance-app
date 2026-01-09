import 'dart:developer';

import 'package:attendance_app/core/constant.dart';
import 'package:attendance_app/models/target_location_model.dart';
import 'package:attendance_app/utils/helper.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class TargetLocationService extends GetxService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Rxn<TargetLocationModel> targetLocation = Rxn<TargetLocationModel>();

  @override
  void onReady() {
    super.onReady();
    loadTargetLocationDoc();
  }

  Future<void> loadTargetLocationDoc() async {
    try {
  // 1. Rename the variable to lowercase 'snapshot' to avoid confusion with the class type
  final snapshot = await _firestore
      .collection(Constant.configCollection)
      .limit(1)
      .get();

  // 2. Check if the list is not empty BEFORE accessing .first
  if (snapshot.docs.isNotEmpty) {
    final doc = snapshot.docs.first;
    
    // You don't usually need 'if (doc.exists)' here because query results always exist,
    // but you can keep it if you prefer.
    targetLocation.value = TargetLocationModel.fromMap(doc.data());
    
    log('Target location loaded successfully.');
  } else {
  // 1. Log the issue
  log('Target location collection is empty!');

  // 2. Show the error directly (using your Helper class)
  Helper.showError('Target location not found');
  
  // 3. Stop the function here
  return;
  }
} on FirebaseException catch (e) {
  // ... existing error handling
}
  }
}
