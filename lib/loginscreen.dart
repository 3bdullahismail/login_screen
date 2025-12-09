import 'package:flutter/material.dart';
import 'package:login_screen/card_view.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: NetworkImage(
                          'https://iso.500px.com/wp-content/uploads/2016/11/stock-photo-159533631-1500x1000.jpg',
                        ),
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Hello, Ahmed',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(width: 200),
                      Icon(Icons.notification_important),
                      SizedBox(width: 10),
                      Icon(Icons.badge),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            SizedBox(height: 20),
                            Text(
                              'Welcome to the Course',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 24,
                              ),
                            ),
                            Icon(Icons.school, size: 50, color: Colors.white),
                            SizedBox(height: 10),
                            Text(
                              'Start your learning journey today!',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Text('lesson one'),
                      SizedBox(
                        height: 200,
                        width: double.infinity,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) => Container(
                            width: 90,

                            child: Column(
                              children: [
                                Image.network(
                                  'https://images.unsplash.com/photo-1497316730643-415fac54a2af?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                                ),
                                Text('lesson one'),
                              ],
                            ),
                          ),
                          separatorBuilder: (context, index) => Spacer(),
                          itemCount: 20,
                        ),
                      ),
                      Text('Top Ranked'),
                      Topranked(),
                      cardGridViewWidget(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //////////////////////////////////////////////////////////////////////////////
  //////////////////////////////////Widget /////////////////////////////////////
  /////////////////////////////////////////////////////////////////////////////
  Widget Topranked() {
    return Stack(
      children: [
        Container(
          height: 80,
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              SizedBox(width: 10),
              Text('1'),
              SizedBox(width: 10),
              CircleAvatar(
                backgroundImage: NetworkImage(
                  'https://iso.500px.com/wp-content/uploads/2016/11/stock-photo-159533631-1500x1000.jpg',
                ),
              ),
              SizedBox(width: 10),
              Text('Ahmed'),
              SizedBox(width: 300),
              Text('893', style: TextStyle(color: Colors.yellow)),
              SizedBox(width: 10),
            ],
          ),
        ),
        Positioned(
          child: Icon(Icons.star, color: Colors.yellow),
          right: 2,
          top: -5,
        ),
      ],
    );
  }

  Center cardGridViewWidget() {
    return Center(
      child: SizedBox(
        height: 280,
        width: 280,
        child: GridView.count(
          crossAxisCount: 5,
          mainAxisSpacing: 4,
          children: List.generate(
            25,
            (index) => CardView(
              name: index.toString(),
              price: 10 + index.toDouble(),
              url: 'url',
            ),
          ),
        ),
      ),
    );
  }
}
