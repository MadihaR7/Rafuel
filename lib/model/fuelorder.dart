class FuelOrder {
  final int? id;
  final String fuelType;
  final double quantity;  // Make sure this is a double
  final String address;

  FuelOrder({
    this.id,
    required this.fuelType,
    required this.quantity,
    required this.address,
  });

  // Convert a FuelOrder object into a map (for database insertion)
  Map<String, dynamic> toMap() {
    return {
      'fuelType': fuelType,
      'quantity': quantity,
      'address': address,
    };
  }

  // Create a FuelOrder object from a map (for database retrieval)
  factory FuelOrder.fromMap(Map<String, dynamic> map) {
    return FuelOrder(
      id: map['id'],
      fuelType: map['fuelType'],
      quantity: map['quantity'],
      address: map['address'],
    );
  }
}


