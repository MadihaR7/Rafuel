import 'package:flutter/material.dart';
import 'package:rafuel/screens/fuelorder_screen.dart';
import 'package:rafuel/screens/location_screen.dart';
import 'package:rafuel/screens/notification.dart';
import 'package:rafuel/screens/orderpage.dart';
import 'package:rafuel/screens/profile_screen.dart';
import 'package:rafuel/screens/pumpdetails.dart';

class HomePage extends StatefulWidget {
  final String userName;

  HomePage({Key? key, required this.userName}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  String fuelType = '';
  String address = '';
  double quantity = 0.0;
  bool hasNotification = false;

  final List<Widget> _pages = [
    HomeScreen(userName: '',),
    LocationScreen(
      fuelType: '',
    ),
    OrderPage(),
    ProfilePage(userEmail: ''),
    DeliveryStatusPage(
      fuelType: '',
      address: '',
      quantity: 0.0,
    ),
    // DeliveryStatusPage(
    //   fuelType: '',
    //   address: '',
    //   quantity: 0.0,
    // ),
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("RaFuel",style: TextStyle(color: Colors.black87,fontWeight: FontWeight.bold),),
        // actions: [
        //   Icon(Icons.notifications,color: Colors.black,)
        // ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: Colors.white70,
        selectedItemColor: Colors.yellow[600],
        unselectedItemColor: Colors.grey[600],
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_gas_station_sharp),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: "",
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final String userName;

  HomeScreen({Key? key, required this.userName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Welcome",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Get your First Fuel Delivery",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
                SizedBox(height: 8),
                Text(
                  "With zero delivery charges",
                  style: TextStyle(color: Colors.yellow, fontSize: 18),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow,
                  ),
                  onPressed: () {},
                  child: Text(
                    "Get now",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          Text(
            "Choose Your fuel type",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Container(
              height: 154,
              padding: EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  FuelTypeCard(
                    icon: Icons.local_gas_station_sharp,
                    label: "Petrol",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LocationScreen(fuelType: "Petrol"),
                        ),
                      );
                    },
                  ),
                  FuelTypeCard(
                    icon: Icons.local_gas_station_sharp,
                    label: "Diesel",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LocationScreen(fuelType: "Diesel"),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24),
          Text(
            "Near by pump",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
      Expanded(
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(vertical: 16),
          children: [
            NearbyPumpCard(
              imageUrl: 'http://ts4.mm.bing.net/th?id=OIP.b_xUmM609W7ZbvUAn2OsTgHaEe&pid=15.1',
              title: 'Knight Gas',
            ),
            NearbyPumpCard(
              imageUrl: 'http://ts2.mm.bing.net/th?id=OIP.3Od_9i6oa6wHvaknpYwz3gHaFj&pid=15.1',
              title: 'Harry Gas',
            ),
            NearbyPumpCard(
              imageUrl: 'https://www.team-bhp.com/forum/attachments/indian-car-scene/2056624d1600416757-my-companys-modern-petrol-pump-design-project-2ade6677cd6249b7a2b0c86640f9c2ff.jpeg',
              title: 'FuelPoint',
            ),
            NearbyPumpCard(
              imageUrl: 'https://hpcladmin.hindustanpetroleum.com/img/UploadedFiles/Videos/PhotoGalleryImage/871332f2131b4cf19bf6a025d83ac8dc.jpg',
              title: 'QuickFuel',
            ),
          ],
        ),
      ),
        ],
      ),
    );
  }
}

class FuelTypeCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  FuelTypeCard({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 91,
            width: 84,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.yellow[600], size: 48),
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class NearbyPumpCard extends StatelessWidget {
  final String imageUrl;
  final String title;

  NearbyPumpCard({required this.imageUrl, required this.title});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigate to the next page
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PumpDetailsScreen(
              imageUrl: imageUrl,
              title: title,
              distance: '2.5 km',
            ),
          ),
        );
      },
      child: Container(
        width: 180,
        margin: EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.0),
              blurRadius: 0,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                imageUrl,
                height: 135,
                width: 180,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
