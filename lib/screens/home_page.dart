import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../controllers/search_controller.dart' as custom;
import '../widgets/home/donor_search_appbar.dart';
import '../widgets/home/edit_donor_dialog.dart';
import '../utils/blood_group_utils.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final CollectionReference donar = FirebaseFirestore.instance.collection(
    'Donar',
  );

  final List<String> bloodGroups = [
    'A+',
    'B+',
    'AB+',
    'O+',
    'AB-',
    'A-',
    'B-',
    'O-',
  ];

  @override
  Widget build(BuildContext context) {
    final searchController = context.watch<custom.SearchController>();

    return Scaffold(
      appBar: const DonorSearchAppBar(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        onPressed: () => Navigator.pushNamed(context, '/add'),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: StreamBuilder<QuerySnapshot>(
        stream: donar.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final filteredDocs = snapshot.data!.docs.where((doc) {
            final data = doc.data() as Map<String, dynamic>;
            final group = data['group']?.toString().toUpperCase() ?? '';
            return searchController.searchQuery.isEmpty ||
                group == searchController.searchQuery;
          }).toList();

          if (filteredDocs.isEmpty) {
            return const Center(child: Text("No matching donors"));
          }

          return ListView.builder(
            itemCount: filteredDocs.length,
            itemBuilder: (context, index) {
              final doc = filteredDocs[index];
              final data = doc.data() as Map<String, dynamic>;

              return Card(
                elevation: 7,
                shadowColor: Colors.redAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: BloodGroupUtils.getBloodGroupColor(
                      context,
                      data['group'],
                    ),
                    child: Text(
                      data['group'] ?? '--',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    data['Name'] ?? 'No Name',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Blood Group: ${data['group'] ?? ''}"),
                      Text("Phone: ${data['phone'] ?? ''}"),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => showDialog(
                          context: context,
                          builder: (context) => EditDonorDialog(
                            doc: doc,
                            donar: donar,
                            bloodGroups: bloodGroups,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          // Show confirmation dialog before deleting
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("Delete Donor"),
                              content: const Text(
                                "Are you sure you want to delete this donor?",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text("Cancel"),
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                  ),
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text(
                                    "Delete",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          );

                          // Delete only if confirmed
                          if (confirm == true) {
                            await donar.doc(doc.id).delete();
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
