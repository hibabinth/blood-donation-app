import 'package:flutter/material.dart';

class EditDonorController extends ChangeNotifier {
  late TextEditingController nameController;
  late TextEditingController phoneController;
  String? selectedGroup;

  EditDonorController(Map<String, dynamic> data, List<String> bloodGroups) {
    nameController = TextEditingController(text: data['Name'] ?? '');
    phoneController = TextEditingController(
      text: data['phone']?.toString() ?? '',
    );
    selectedGroup = bloodGroups.contains(data['group']) ? data['group'] : null;
  }

  void updateGroup(String? group) {
    selectedGroup = group;
    notifyListeners();
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}
