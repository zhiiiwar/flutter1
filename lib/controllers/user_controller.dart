import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // 1. CREATE (Add User)
  Future<void> addUser(String name, String age, String dept) async {
    try {
      await _firestore.collection('users').add({
        'name': name,
        'age': age,
        'department': dept,
      });
      Get.back(); // Close the screen
      Get.snackbar("Success", "User Added");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  // 2. UPDATE (Edit User)
  Future<void> updateUser(String docId, String name, String age, String dept) async {
    try {
      await _firestore.collection('users').doc(docId).update({
        'name': name,
        'age': age,
        'department': dept,
      });
      Get.back(); // Close the screen
      Get.snackbar("Success", "User Updated");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  // 3. DELETE (Remove User)
  Future<void> deleteUser(String docId) async {
    try {
      await _firestore.collection('users').doc(docId).delete();
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}