import 'package:flutter/material.dart';
import 'details.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Movie Night'),
        backgroundColor: Color(0xFF0B0F17),
        elevation: 0,
      ),
      body: ListView(
        padding: EdgeInsets.all(12),
        children: [
          // Featured banner placeholder
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: Color(0xFF0F1724),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: Text('Featured Carousel (placeholder)')),
          ),
          SizedBox(height: 16),
          sectionTitle('أفلام عربية'),
          SizedBox(height: 8),
          contentRow(context),
          SizedBox(height: 16),
          sectionTitle('مسلسلات أجنبى'),
          SizedBox(height: 8),
          contentRow(context),
        ],
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text('عرض الكل', style: TextStyle(color: Colors.blueAccent)),
      ],
    );
  }

  Widget contentRow(BuildContext context) {
    return SizedBox(
      height: 170,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 6,
        itemBuilder: (ctx, i) => Padding(
          padding: EdgeInsets.only(right: 10),
          child: GestureDetector(
            onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => DetailsScreen())),
            child: Container(
              width: 120,
              decoration: BoxDecoration(
                color: Color(0xFF0F1724),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(child: Text('Poster\nItem', textAlign: TextAlign.center)),
            ),
          ),
        ),
      ),
    );
  }
}
