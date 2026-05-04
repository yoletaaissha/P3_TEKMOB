import 'package:flutter/material.dart';
import 'detail_page.dart';

//ini warnanya aku ganti kak
const Color buttermilk = Color(0xFFFFF2BA);
const Color midnightBlue = Color(0xFF0F3C65);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedTab = 0;
  static const int totalItem = 10;

  List<Map<String, String>> generateData(String type) {
    return List.generate(totalItem, (index) {
      return {
        "title": type == "stream"
            ? (index == 0
                ? "Assignment 1"
                : index == 1
                    ? "Quiz Review"
                    : index == 2
                        ? "Project Reminder"
                        : "Task ${index + 1}")
                        //ini aku samain semua ya kak listnya
            : type == "classwork"
                ? "Classwork ${index + 1}"
                : "Student ${index + 1}",
        "desc": type == "people"
            ? "Mahasiswa aktif"
            : "Kerjakan praktikum tekmob 3 sebelum rabu -bg ucel.",
        "time": type == "stream"
            ? "Due tomorrow"
            : type == "classwork"
                ? "Posted today"
                : "",
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final data = selectedTab == 0
        ? generateData("stream")
        : selectedTab == 1
            ? generateData("classwork")
            : generateData("people");

    return Scaffold(
      backgroundColor: buttermilk.withOpacity(0.4),
      body: Column(
        children: [

          // ini headernya
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
            color: midnightBlue,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Flutter Classroom",
                    style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 8),
                const Text(
                  "Praktikum 3",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  "tugas sesuai modul.",
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 16),

               // ini tab yang kayak dicotoh foto
                Row(
                  children: [
                    tabItem("Stream", 0),
                    const SizedBox(width: 10),
                    tabItem("Classwork", 1),
                    const SizedBox(width: 10),
                    tabItem("People", 2),
                  ],
                )
              ],
            ),
          ),

          //klo ini listnya
          Expanded(
            child: ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailPage(item: item),
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      children: [

                        // ini rownya kak
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: midnightBlue,
                              child: Text(
                                item["title"]![0],
                                style:
                                    const TextStyle(color: Colors.white),
                              ),
                            ),
                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item["title"]!,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item["desc"]!,
                                    style:
                                        const TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),

                            Text(
                              item["time"]!,
                              style: const TextStyle(fontSize: 12),
                            )
                          ],
                        ),

                        const SizedBox(height: 12),

                   
                        Row(
                          children: const [
                            Icon(Icons.assignment_outlined,
                                size: 18,
                                color: midnightBlue),
                            SizedBox(width: 6),
                            Text("View task",
                                style:
                                    TextStyle(color: midnightBlue)),
                            SizedBox(width: 20),
                            Icon(Icons.comment_outlined,
                                size: 18,
                                color: midnightBlue),
                            SizedBox(width: 6),
                            Text("Comment",
                                style:
                                    TextStyle(color: midnightBlue)),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget tabItem(String text, int index) {
    final isActive = selectedTab == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? buttermilk : Colors.white24,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isActive ? midnightBlue : Colors.white,
          ),
        ),
      ),
    );
  }
}