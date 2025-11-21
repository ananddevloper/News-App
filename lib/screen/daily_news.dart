import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:news_app/screen/news_details.dart';

class NewsApp extends StatefulWidget {
  const NewsApp({super.key});

  @override
  State<NewsApp> createState() => _NewsAppState();
}

class _NewsAppState extends State<NewsApp> {
  List<Map<String, dynamic>> articals = [];
  List<Map<String, dynamic>> entertainmentData = [];
  List<Map<String, dynamic>> generalData = [];
  List<Map<String, dynamic>> healtData = [];
  List<Map<String, dynamic>> scienceDta = [];
  List<Map<String, dynamic>> sportsData = [];
  List<Map<String, dynamic>> tecnologyData = [];

  Future<List<Map<String, dynamic>>> fatchNewsData(String category) async {
    Uri uri = Uri.parse(
      'https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=ecda3f96bffd4808b477565fd0fb2d23',
    );
    print(uri.toString());

    Response response = await get(uri);

    Map data = jsonDecode(response.body);

    List articalList = data['articles'];

    print(articalList);

    return articalList.map((e) => e as Map<String, dynamic>).toList();
  }

  @override
  void initState() {
    // TODO: implement initState
    fetchAllCategoryNews();
    super.initState();
  }

  void fetchAllCategoryNews()async{
   List<Map<String,dynamic>> busniuess = await fatchNewsData("business");
   List<Map<String,dynamic>> entertainment = await fatchNewsData("entertainment");
   List<Map<String,dynamic>> general = await fatchNewsData("general");
   List<Map<String,dynamic>> health = await fatchNewsData("health");
   List<Map<String,dynamic>> science = await fatchNewsData("science");
   List<Map<String,dynamic>> sports = await fatchNewsData("sports");
   List<Map<String,dynamic>> technology = await fatchNewsData("technology");

   // set list 
   articals = busniuess;
   entertainmentData = entertainment;
   generalData = general;
   healtData = health;
   scienceDta = science;
   sportsData = sports;
   tecnologyData = technology;

   setState(() {
     
   });
  }

  String formatDate(String isoDate) {
    try {
      DateTime dateTime = DateTime.parse(isoDate);
      List<String> months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'June',
        'July',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];

      String month = months[dateTime.month - 1];
      String day = dateTime.day.toString();
      return '$month $day';
    } catch (e) {
      return isoDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 7,
      child: Scaffold(
        appBar: AppBar(
          actions: [IconButton(icon: Icon(Icons.search, size: 30), onPressed: (){},)],
          title: Text('News Pro'),
          centerTitle: true,
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Business'),
              Tab(text: 'Entertainment'),
              Tab(text: 'General'),
              Tab(text: 'Health'),
              Tab(text: 'science'),
              Tab(text: 'Sports'),
              Tab(text: 'Technology'),
            ],
          ),
        ),

        body: TabBarView(
          children: [
            getBuildNewsList(articals),
            getBuildNewsList(entertainmentData),
            getBuildNewsList(generalData),
            getBuildNewsList(healtData),
            getBuildNewsList(scienceDta),
            getBuildNewsList(sportsData),
            getBuildNewsList(tecnologyData),
          ],
        ),
      ),
    );
  }

  Widget getBuildNewsList(List<Map<String, dynamic>> sources) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: ListView.separated(
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      NewsDetails(fullDetails: articals[index]),
                ),
              );
            },
            child: getNews(
              image: sources[index]['urlToImage'],
              title: sources[index]['title'],
              subTitle: sources[index]['description'],
              date: formatDate(sources[index]['publishedAt']),
            ),
          );
        },
        separatorBuilder: (context, index) => Divider(),
        itemCount: sources.length,
      ),
    );
  }

  Widget getNews({
    required String? image,
    required String? title,
    required String? subTitle,
    required String? date,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadiusDirectional.circular(30),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(18),
            child: Image.network(
              image ??
                  'https://reactjsexample.com/content/images/2021/11/Snipaste_2021-11-28_13-55-49.jpg',
              width: 100,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return SizedBox(
                  height: 100,
                  width: 100,
                  child: Icon(Icons.error_outline),
                );
              },
            ),
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              children: [
                Text(
                  maxLines: 2,
                  title ?? '',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                Text(
                  maxLines: 3,
                  subTitle ?? '',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w300),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [Text(date ?? '')],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
