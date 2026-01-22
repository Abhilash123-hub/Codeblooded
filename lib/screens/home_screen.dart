import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            Text("Hi, Abhilash 👋", style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold)),
            Spacer(),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(Icons.eco, color: Colors.green, size: 18),
                  SizedBox(width: 4),
                  Text("120 pts", style: TextStyle(color: Colors.green.shade800, fontWeight: FontWeight.bold)),
                ],
              ),
            )
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // 1. The HERO Section (CO2 Progress)
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 200, width: 200,
                    child: CircularProgressIndicator(
                      value: 0.7, // 70% progress
                      strokeWidth: 15,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                    ),
                  ),
                  Column(
                    children: [
                      Text("1.2 kg", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                      Text("CO₂ Saved", style: TextStyle(color: Colors.grey)),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: 10),
            Text("You beat 80% of Trivandrum users! 🏆", style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
            
            SizedBox(height: 40),
            
            // 2. The Timeline Section
            Align(alignment: Alignment.centerLeft, child: Text("TODAY'S TIMELINE", style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold))),
            SizedBox(height: 20),
            
            // Static Trip Data (We will make this real later)
            _buildTimelineItem(Icons.home, "Home", "8:00 AM", isFirst: true),
            _buildTimelineItem(Icons.directions_bus, "Bus Trip (Palayam)", "35 mins", isAlert: true),
            _buildTimelineItem(Icons.business, "Technopark", "9:15 AM", isLast: true),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.green,
        child: Icon(Icons.add),
      ),
    );
  }

  // Helper widget to draw the timeline dots
  Widget _buildTimelineItem(IconData icon, String title, String time, {bool isFirst = false, bool isLast = false, bool isAlert = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              height: 20, width: 2,
              color: isFirst ? Colors.white : Colors.grey.shade300, // Hide top line for first item
            ),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isAlert ? Colors.orange.shade100 : Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: isAlert ? Colors.orange : Colors.grey.shade700, size: 20),
            ),
            Container(
              height: 40, width: 2,
              color: isLast ? Colors.white : Colors.grey.shade300,
            ),
          ],
        ),
        SizedBox(width: 15),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 18.0),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(time, style: TextStyle(color: Colors.grey)),
                  ],
                ),
                Spacer(),
                if (isAlert) Icon(Icons.warning_amber_rounded, color: Colors.orange),
              ],
            ),
          ),
        )
      ],
    );
  }
}