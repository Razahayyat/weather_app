import 'dart:math';
import 'package:flutter/material.dart';

import 'package:weather_icons/weather_icons.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  TextEditingController searchcontroller = new TextEditingController();
  @override
  Widget build(BuildContext context) {
    var city_name = [
      "Multan",
      "Lahore",
      "Rawalpindi",
      "Islamabad",
      "Karachi",
      "London"
    ];

    final _random = Random();
    var city = city_name[_random.nextInt(city_name.length)];

    // Using ModalRoute to pass arguments safely
    final infor = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    // Ensure infor is not null
    if (infor == null) {
      return Scaffold(
        body: Center(child: Text("No data available")),
      );
    }

    // Safe data extraction with fallback values

    String temp = (infor['temp_value'] ?? "N/A").toString();
    String icon = infor['icon_value'] ?? "03n"; // Default to '03n' if null
    String getcity = infor['city_value'] ?? "Unknown City";
    String hum = (infor['hum_value'] ?? "0").toString();
    String air = ((infor['air_speed_value'] ?? "0.0").toString());
    air = air.length > 4 ? air.substring(0, 4) : air;
    String des = infor['des_value'] ?? "No description";

    // Limit temp to 2 decimal points if necessary
    String tempFormatted = temp.length > 5 ? temp.substring(0, 5) : temp;

    return Scaffold(
      resizeToAvoidBottomInset: true, // Prevents overflow when keyboard appears
      appBar: AppBar(
        title: Text("Weather App"),
        backgroundColor: Colors.blue[800],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.blue[800]!,
                  Colors.blue[300]!,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Search bar
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  margin: EdgeInsets.only(top: 16, bottom: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          //print(searchcontroller.text);
                          Navigator.pushReplacementNamed(context, "/loading",arguments: {
                            "searchText": searchcontroller.text,
                          });
                        },
                        child: Icon(Icons.search, color: Colors.grey),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: searchcontroller,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Search for weather in $city",
                            hintStyle: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Weather card
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.white.withOpacity(0.5),
                  ),
                  margin: EdgeInsets.symmetric(vertical: 8),
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Image.network('https://openweathermap.org/img/wn/$icon@2x.png'),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('$des', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                          Text(
                            "In $getcity",
                            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Temperature box
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.white.withOpacity(0.5),
                  ),
                  margin: EdgeInsets.symmetric(vertical: 8),
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BoxedIcon(
                        WeatherIcons.thermometer,
                        size: 50,
                        color: Colors.red,
                      ),
                      Expanded(
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("$tempFormatted", style: TextStyle(fontSize: 50,fontWeight: FontWeight.bold)),
                              Text(
                                "°C",
                                style: TextStyle(fontSize: 30),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Wind and Humidity row
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          color: Colors.white.withOpacity(0.5),
                        ),
                        margin: EdgeInsets.fromLTRB(0, 8, 8, 8),
                        padding: EdgeInsets.all(16),
                        child: Column(
                          children: [
                            BoxedIcon( WeatherIcons.wind, size: 40, ),
                            SizedBox(height: 16),
                            Text("$air", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                            Text("km/h"),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          color: Colors.white.withOpacity(0.5),
                        ),
                        margin: EdgeInsets.fromLTRB(8, 8, 0, 8),
                        padding: EdgeInsets.all(16),
                        child: Column(
                          children: [
                            BoxedIcon(WeatherIcons.humidity, size: 40,),
                            SizedBox(height: 16),
                            Text("$hum", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                            Text("Percent"),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Footer
                Container(
                  margin: EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    children: [
                      Text("Made by raza hayyat", style: TextStyle(color: Colors.white),),
                      Text("Data provided by openweathermap.org", style: TextStyle(color: Colors.white),),
                    ],),),
              ],),
          ),
        ),
      ),
    );
  }
}
