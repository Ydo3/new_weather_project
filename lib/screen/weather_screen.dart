import 'package:flutter/material.dart';
import 'package:new_weather_project/service/weather_service.dart';
import 'package:new_weather_project/models/weather.dart';

class MyWeather extends StatelessWidget {
  const MyWeather({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  WeatherService service = WeatherService();
  String cityUrl = addisUrl;
  Future<Weather> get weather => service.getWeather(cityUrl: cityUrl);
  String city = 'Addis Ababa';
  late double temp;
  late double humidity;
  late double windspeed;
  late Future<Weather> weatherInfo;
  late AsyncSnapshot<Weather> snapshot;
  String image = 'assets/addis.jpg';
  @override
  void initState() {
    super.initState();
    weatherInfo = weather;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('Weather app'),
          backgroundColor: Colors.blue,
          actions: [
            IconButton(
              icon: Icon(Icons.refresh),
              onPressed: () {
                setState(() {
                  weatherInfo = weather;
                });
              },
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 20),
              Center(
                child: Text(
                  city,
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 30),
              FutureBuilder(
                future: weatherInfo,
                builder: (context, snapshot) {
                  this.snapshot = snapshot;
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return CircularProgressIndicator();
                  } else if (snapshot.hasError) {
                    return Text('error while loading: ${snapshot.error}');
                  } else {
                    temp = snapshot.data!.temperature;
                    humidity = snapshot.data!.humidity;
                    windspeed = snapshot.data!.windSpeed;

                    return Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.thermostat,
                            color: const Color.fromARGB(255, 212, 24, 10),
                          ),
                          Text(
                            '$temp°c',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 196, 13, 0),
                            ),
                          ),
                          SizedBox(height: 30),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.water_drop, color: Colors.blue),
                              Text(
                                '$humidity% humidity',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue,
                                ),
                              ),
                              SizedBox(width: 20),
                              Icon(Icons.wind_power, color: Colors.white),
                              Text(
                                '$windspeed m/s wind speed',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }
                },
              ),
              Spacer(),
              Stack(
                children: [
                  Align(
                    alignment: Alignment.lerp(
                      Alignment.bottomLeft,
                      Alignment.bottomRight,
                      0.8,
                    )!,
                    child: PopupMenuButton(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      shadowColor: Colors.blue,
                      child: Row(
                        children: [
                          Icon(Icons.menu, size: 60, color: Colors.blue),
                          Text(
                            "Cities",
                            style: TextStyle(
                              fontSize: 30,
                              fontStyle: FontStyle.italic,
                              color: const Color.fromARGB(255, 167, 0, 197),
                            ),
                          ),
                        ],
                      ),
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'addis',
                          child: ListTile(title: Text('Addis Ababa')),
                        ),
                        PopupMenuItem(
                          value: 'asosa',
                          child: ListTile(title: Text('Asosa')),
                        ),
                        PopupMenuItem(
                          value: 'meqele',
                          child: ListTile(title: Text('Meqele')),
                        ),
                        PopupMenuItem(
                          value: 'awasa',
                          child: ListTile(title: Text('Awasa')),
                        ),
                        PopupMenuItem(
                          value: 'bahirdar',
                          child: ListTile(title: Text('Bahirdar')),
                        ),
                        PopupMenuItem(
                          value: 'adama',
                          child: ListTile(title: Text('Adama')),
                        ),
                        PopupMenuItem(
                          value: 'gonder',
                          child: ListTile(title: Text('Gonder')),
                        ),
                        PopupMenuItem(
                          value: 'jijiga',
                          child: ListTile(title: Text('Jijiga')),
                        ),
                        PopupMenuItem(
                          value: 'diredewa',
                          child: ListTile(title: Text('Diredewa')),
                        ),
                      ],
                      onSelected: (value) {
                        setState(() {
                          if (value == 'addis') {
                            city = 'Addis Ababa';
                            cityUrl = addisUrl;
                            image = 'assets/addis.jpg';
                            weatherInfo = weather;
                          } else if (value == 'asosa') {
                            city = 'Asosa';
                            cityUrl = asosaUrl;
                            image = 'assets/asosa.jpg';
                            weatherInfo = weather;
                          } else if (value == 'meqele') {
                            city = 'Meqele';
                            cityUrl = meqeleUrl;
                            image = 'assets/meqele.jpg';
                            weatherInfo = weather;
                          } else if (value == 'awasa') {
                            city = 'Awasa';
                            cityUrl = awasaUrl;
                            image = 'assets/hawasa.jpg';
                            weatherInfo = weather;
                          } else if (value == 'bahirdar') {
                            city = 'Bahirdar';
                            cityUrl = bahirdarUrl;
                            image = 'assets/bahirdar.jpg';
                            weatherInfo = weather;
                          } else if (value == 'adama') {
                            city = 'Adama';
                            cityUrl = adamaUrl;
                            image = 'assets/adama.jpg';
                            weatherInfo = weather;
                          } else if (value == 'gonder') {
                            city = 'Gonder';
                            cityUrl = gonderUrl;
                            image = 'assets/gondar.jpg';
                            weatherInfo = weather;
                          } else if (value == 'jijiga') {
                            city = 'Jijiga';
                            cityUrl = jijigaUrl;
                            image = 'assets/jigjiga.jpg';
                            weatherInfo = weather;
                          } else if (value == 'diredewa') {
                            city = 'Diredewa';
                            cityUrl = diredewaUrl;
                            image = 'assets/diredewa.jpg';
                            weatherInfo = weather;
                          }
                        });
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
