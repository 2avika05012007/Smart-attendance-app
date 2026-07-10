import 'package:flutter/material.dart';
import '../services/history_service.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Map<String, dynamic>> records = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final data = await HistoryService.getRecords();

    setState(() {
      records = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance History📝"),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : records.isEmpty
              ? const Center(child: Text("No records found🤷🏻‍♀️"))
              : ListView.builder(
                  padding: const EdgeInsets.all(15),
                  itemCount: records.length,
                  itemBuilder: (context, index) {
                    final item = records[index];

                    return Card(
                      elevation: 6,
                      margin: const EdgeInsets.only(bottom: 15),
                      shadowColor: Colors.pink.shade100,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(15),

                        // 👤 Avatar
                        leading: CircleAvatar(
                          radius: 25,
                          backgroundColor: Colors.pink.shade100,
                          child: const Icon(
                            Icons.person,
                            color: Color.fromARGB(255, 237, 176, 197),
                          ),
                        ),

                        // 📄 Main Info
                        title: Text(
                          item["Data"] ?? "No Data",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 5),
                            Text(
                              item["Time"] ?? "No Time",
                              style: TextStyle(
                                color: const Color.fromARGB(255, 193, 172, 216),
                              ),
                            ),
                          ],
                        ),

                        // 🎯 Status Badge (optional logic)
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 242, 181, 201),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            "Marked",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
