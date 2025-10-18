import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rafuel/dbhelper.dart';
import 'package:rafuel/model/fuelorder.dart';
import 'package:rafuel/screens/fuelorder_screen.dart';

class LocationScreen extends StatefulWidget {
  final String fuelType;

  LocationScreen({required this.fuelType});

  @override
  _LocationScreenState createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  TextEditingController _fuelTypeController = TextEditingController();
  TextEditingController _addressController = TextEditingController();
  TextEditingController _quantityController = TextEditingController();

  final DbHelper _dbHelper = DbHelper();

  @override
  void initState() {
    super.initState();
    _fuelTypeController.text = widget.fuelType;
  }

  void _submitOrder() async {
    String fuelType = _fuelTypeController.text;
    String address = _addressController.text;
    double? quantity = double.tryParse(_quantityController.text);

    if (fuelType.isEmpty || address.isEmpty || quantity == null || quantity <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please fill all fields with valid values')));
      return;
    }

    FuelOrder order = FuelOrder(
      fuelType: fuelType,
      quantity: quantity,
      address: address,
    );

    await _dbHelper.insert(order);

    // Replace the LocationScreen with the DeliveryStatusPage
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => DeliveryStatusPage(
          fuelType: fuelType,
          address: address,
          quantity: quantity,
        ),
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              'https://images.alphacoders.com/701/thumb-1920-701648.jpg',
              // 'https://thumbs.dreamstime.com/b/gps-navigation-background-road-map-vector-illustration-your-design-95559060.jpg',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.5),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    margin: EdgeInsets.only(bottom: 16.0),
                    child: TextField(
                      controller: _fuelTypeController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.local_gas_station_sharp, color: Colors.white),
                        hintText: "Enter Fuel Type",
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.8),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(bottom: 16.0),
                    child: TextField(
                      controller: _addressController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.location_on, color: Colors.white),
                        hintText: "Enter Address",
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.8),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(bottom: 24.0),
                    child: TextField(
                      controller: _quantityController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: Colors.white),
                        hintText: "Enter Quantity in Liters",
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.8),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _submitOrder,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.yellow,
                        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        "Submit",
                        style: TextStyle(color: Colors.black, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
