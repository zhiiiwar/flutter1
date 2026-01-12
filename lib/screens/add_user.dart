import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/user_controller.dart';

class AddUserScreen extends StatelessWidget {
  final UserController controller = Get.put(UserController());

  // Controllers for the text fields
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController deptController = TextEditingController();

  // Variables to check if we are Editing or Adding
  final String? docId;
  final bool isEdit;

  // Constructor: If we pass data, it's "Edit Mode"
  AddUserScreen({super.key, this.docId, String? name, String? age, String? dept})
      : isEdit = docId != null {
    if (isEdit) {
      nameController.text = name!;
      ageController.text = age!;
      deptController.text = dept!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? "Update User" : "Adding User"),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text("Input the User information", style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  prefixIcon: Icon(Icons.person)),
            ),
            SizedBox(height: 10),
            TextField(
              controller: ageController,
              decoration: InputDecoration(
                  labelText: "Age",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  prefixIcon: Icon(Icons.cake)),
            ),
            SizedBox(height: 10),
            TextField(
              controller: deptController,
              decoration: InputDecoration(
                  labelText: "Department",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  prefixIcon: Icon(Icons.school)),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (isEdit) {
                        controller.updateUser(
                          docId!,
                          nameController.text,
                          ageController.text,
                          deptController.text,
                        );
                      } else {
                        controller.addUser(
                          nameController.text,
                          ageController.text,
                          deptController.text,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange),
                    child: Text(isEdit ? "Update User" : "+ Add User", style: TextStyle(color: Colors.white)),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      nameController.clear();
                      ageController.clear();
                      deptController.clear();
                    },
                    child: Text("X Clear", style: TextStyle(color: Colors.grey)),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}