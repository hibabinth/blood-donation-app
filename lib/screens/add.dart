import 'package:blood_donation_app/controllers/add_doner_controller.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  final bloodGroups = const ['A+', 'B+', 'AB+', 'O+', 'AB-', 'A-', 'B-', 'O-'];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AddDonorController(),
      child: Consumer<AddDonorController>(
        builder: (context, controller, _) => Scaffold(
          appBar: AppBar(
            title: const Text(
              "Add Donor",
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.red,
          ),
          body: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                TextField(
                  controller: controller.nameController,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Donor Name",
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: controller.phoneController,
                  keyboardType: TextInputType.number,
                  maxLength: 10,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Donor Phone",
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: controller.selectedGroup,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Blood Group",
                  ),
                  items: bloodGroups
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: controller.updateGroup,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () async {
                    if (controller.nameController.text.isEmpty ||
                        controller.phoneController.text.isEmpty ||
                        controller.selectedGroup == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please fill all fields")),
                      );
                      return;
                    }

                    await FirebaseFirestore.instance.collection('Donar').add({
                      'Name': controller.nameController.text,
                      'phone': controller.phoneController.text,
                      'group': controller.selectedGroup,
                    });

                    controller.clear();
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Submit",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
