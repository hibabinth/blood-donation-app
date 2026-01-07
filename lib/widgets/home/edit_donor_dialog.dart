import 'package:blood_donation_app/controllers/edit_donar_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditDonorDialog extends StatelessWidget {
  final DocumentSnapshot doc;
  final CollectionReference donar;
  final List<String> bloodGroups;

  const EditDonorDialog({
    super.key,
    required this.doc,
    required this.donar,
    required this.bloodGroups,
  });

  @override
  Widget build(BuildContext context) {
    final data = doc.data() as Map<String, dynamic>;

    return ChangeNotifierProvider(
      create: (_) => EditDonorController(data, bloodGroups),
      child: Consumer<EditDonorController>(
        builder: (context, controller, _) {
          return AlertDialog(
            title: const Text("Edit Donor"),
            content: Column(
              mainAxisSize: MainAxisSize.min, // Fixed: Added this
              children: [
                TextField(
                  controller: controller.nameController,
                  decoration: const InputDecoration(
                    labelText: "Donor Name",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: controller.phoneController,
                  keyboardType: TextInputType.number,
                  maxLength: 10,
                  decoration: const InputDecoration(
                    labelText: "Donor Phone",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: controller.selectedGroup,
                  decoration: const InputDecoration(
                    labelText: "Blood Group",
                    border: OutlineInputBorder(),
                  ),
                  items: bloodGroups
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: controller.updateGroup,
                ),
              ],
            ),
            // Fixed: Added actions
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () async {
                  if (controller.nameController.text.isEmpty ||
                      controller.phoneController.text.isEmpty ||
                      controller.selectedGroup == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please fill all fields")),
                    );
                    return;
                  }

                  await donar.doc(doc.id).update({
                    'Name': controller.nameController.text,
                    'phone': controller.phoneController.text,
                    'group': controller.selectedGroup,
                  });

                  Navigator.pop(context);
                },
                child: const Text(
                  "Update",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
