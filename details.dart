import 'package:flutter/material.dart';
import 'player.dart';

class DetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Placeholder data (replace with real model & API)
    final title = 'فيلم مثال';
    final description = 'وصف مختصر للفيلم.';

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster placeholder
            Container(height: 200, decoration: BoxDecoration(color: Color(0xFF0F1724), borderRadius: BorderRadius.circular(8))),
            SizedBox(height: 12),
            Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(description),
            SizedBox(height: 12),
            Text('سيرفرات التشغيل', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, PlayerScreen.routeName, arguments: {'url': 'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8', 'title': title});
                  },
                  child: Text('Server A'),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, PlayerScreen.routeName, arguments: {'url': 'https://bitdash-a.akamaihd.net/content/MI201109210084_1/manifest.m3u8', 'title': title});
                  },
                  child: Text('Server B'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
