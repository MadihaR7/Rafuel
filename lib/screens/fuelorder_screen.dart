import 'package:flutter/material.dart';
import 'dart:ui';

class DeliveryStatusPage extends StatefulWidget {
  final String fuelType;
  final String address;
  final double quantity;

  const DeliveryStatusPage({
    required this.fuelType,
    required this.address,
    required this.quantity,
  });

  @override
  State<DeliveryStatusPage> createState() => _DeliveryStatusPageState();
}

class _DeliveryStatusPageState extends State<DeliveryStatusPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            // Pop the current page off the navigation stack
            Navigator.pop(context);
          },
        ),
      ),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.network(
              'https://s.hdnux.com/photos/71/17/42/15005844/4/1200x0.jpg',
              // 'https://static.vecteezy.com/system/resources/previews/011/532/956/original/3d-map-with-gps-destination-target-point-009-vector.jpg',
              fit: BoxFit.cover,
              height: 330,
              width: double.infinity,
            ),
          ),
          Positioned(
            top: 329,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Delivery Status
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    width: double.infinity,
                    height: 260,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 60,),
                        Text(
                          "Delivery Status",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            Column(
                              children: [
                                Icon(
                                  Icons.check_circle,
                                  color: Colors.yellow,
                                ),
                                SizedBox(height: 8),
                                Text("Ordered"),
                              ],
                            ),
                            Expanded(
                              child: Divider(
                                color: Colors.grey,
                                thickness: 2,
                              ),
                            ),
                            Column(
                              children: [
                                Icon(
                                  Icons.radio_button_unchecked,
                                  color: Colors.grey,
                                ),
                                SizedBox(height: 8),
                                Text("Out for Delivery"),
                              ],
                            ),
                            Expanded(
                              child: Divider(
                                color: Colors.grey,
                                thickness: 2,
                              ),
                            ),
                            // Delivered Status
                            Column(
                              children: [
                                Icon(
                                  Icons.radio_button_unchecked,
                                  color: Colors.grey,
                                ),
                                SizedBox(height: 8),
                                Text("Delivered"),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    width: double.infinity,
                    height: 240,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Address Info",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Address: ${widget.address} \nFuel Type: ${widget.fuelType}\nQuantity: ${widget.quantity} Liters",
                          style: TextStyle(
                            fontSize: 16,
                          ),
                        ),
                      ],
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
