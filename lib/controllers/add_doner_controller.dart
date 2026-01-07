import 'package:flutter/material.dart';

class AddDonorController extends ChangeNotifier {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  String? selectedGroup;

  void updateGroup(String? group) {
    selectedGroup = group;
    notifyListeners();
  }

  // Added missing clear method
  void clear() {
    nameController.clear();
    phoneController.clear();
    selectedGroup = null;
    notifyListeners();
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}
