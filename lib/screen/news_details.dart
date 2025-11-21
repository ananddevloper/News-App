import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class NewsDetails extends StatefulWidget {
  const NewsDetails({super.key, required this.fullDetails});
  final Map<String, dynamic> fullDetails;

  @override
  State<NewsDetails> createState() => _NewsDetailsState();


}

class _NewsDetailsState extends State<NewsDetails> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.fullDetails['title'],
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text('2 Min Read'),
            SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(18),
              child: Image.network(
                widget.fullDetails['urlToImage'],
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 30),
            Row(
              spacing: 10,
              children: [
                Brand(Brands.facebook, size: 28),
                Brand(Brands.twitter, size: 28),
                Brand(Brands.linkedin, size: 28),
                Brand(Brands.whatsapp, size: 28),
                Icon(Icons.share),
              ],
            ),
            SizedBox(height: 10),
            Divider(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  SizedBox(
                    height: 70,
                    width: 70,
                    child: CircleAvatar(child: Icon(Icons.person, size: 40)),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'By ${widget.fullDetails['author']}',
                                style: TextStyle(fontSize: 18),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'Update: ${widget.fullDetails['publishedAt']}',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Divider(),
            SizedBox(height: 20),
            Text(
              widget.fullDetails['content'],
              style: TextStyle(fontSize: 17),
            ),
          ],
        ),
      ),
    );
  }
}
