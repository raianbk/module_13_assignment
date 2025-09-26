import 'package:flutter/material.dart';
import 'package:module_13_assignment/widgets/card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> cardInfo = [
      {
        'title': 'Full Stack Web Development with JavaScript (MERN)',
        'img': 'assets/mern.jpg',
        'batch': 'ব্যাচ ১৩',
        'seat': '৪ সিট বাকি',
        'time': '২ দিন বাকি',
      },
      {
        'title': 'Full Stack Web Development with Python, Django & React',
        'img': 'assets/python.jpg',
        'batch': 'ব্যাচ ১৪',
        'seat': '৬ সিট বাকি',
        'time': '৫ দিন বাকি',
      },
      {
        'title': 'SQA: Manual & Automated Testing',
        'img': 'assets/sqa.jpg',
        'batch': 'ব্যাচ ১৫',
        'seat': '১০ সিট বাকি',
        'time': '১ দিন বাকি',
      },
      {
        'title': 'Full Stack Web Development with ASP.Net Core',
        'img': 'assets/web.jpg',
        'batch': 'ব্যাচ ১৬',
        'seat': '৮ সিট বাকি',
        'time': '৩ দিন বাকি',
      },
    ];
    double height = MediaQuery.of(context).size.width * .95;
    double width = MediaQuery.of(context).size.width * .55;
    return Scaffold(
      appBar: AppBar(title: Text('Assignment')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: cardInfo.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 10,
              childAspectRatio: width / height,
            ),
            itemBuilder: (context, index) {
              return CustomCard(
                height: height,
                width: width,
                batch: cardInfo[index]['batch'],
                seat: cardInfo[index]['seat'],
                time: cardInfo[index]['time'],
                title: cardInfo[index]['title'],
                imgPath: cardInfo[index]['img'],
              );
            },
          ),
        ),
      ),
    );
  }
}
