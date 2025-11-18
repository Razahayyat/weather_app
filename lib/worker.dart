import 'package:http/http.dart' as http;
import 'dart:convert';

class Worker {
  String location;

  // Constructor
  Worker({required this.location});

  // Weather data properties
  String temp = '';
  String humidity = '';
  String air_speed = '';
  String description = '';
  String main = '';
  String icon = '';

  // Method to fetch data from API
  Future<void> getData() async {
    try {
      // Construct the URL properly using Uri.parse
      final response = await http.get(
          Uri.parse("http://api.openweathermap.org/data/2.5/weather?q=$location&appid=1d4d3d3d60ef5760e0a5cb121f988946")
      );

      if (response.statusCode == 200) {
        // Decode the response body into a Map
        Map<String, dynamic> data = jsonDecode(response.body);

        print(data); // Printing the data for debugging

        // Extracting the main weather data
        Map<String, dynamic> tempData = data['main'];
        double getTemp = tempData['temp'] - 273.15; // Convert from Kelvin to Celsius
        String getHumidity = tempData['humidity'].toString();

        // Extracting wind speed
        Map<String, dynamic> wind = data['wind'];
        double getAirSpeed = wind['speed'] / 0.27777777777778; // Convert m/s to km/h

        // Extracting weather description and main info
        List<dynamic> weatherData = data['weather'];
        Map<String, dynamic> weatherMainData = weatherData[0];
        String getMainDes = weatherMainData['main'];
        String getDesc = weatherMainData['description'];
        String getIcon = weatherMainData['icon'];

        // Assigning values to properties
        temp = getTemp.toStringAsFixed(1); // Keep one decimal place
        humidity = getHumidity;
        air_speed = getAirSpeed.toStringAsFixed(1); // Keep one decimal place
        description = getDesc;
        main = getMainDes;
        icon = getIcon;  // Icon code for weather

      } else {
        print('Failed to load data');
        _setErrorData();
      }
    } catch (e) {
      print("Error: $e");
      _setErrorData();
    }
  }

  // Method to handle error data
  void _setErrorData() {
    temp = "NA";
    humidity = "NA";
    air_speed = "NA";
    description = "Can't Find Data";
    main = "NA";
    icon = "09d"; // Default icon code for cloudy weather
  }
}
