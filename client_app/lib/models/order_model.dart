import '../config/constants.dart';

class OrderModel {
  final String id;
  final OrderType type;
  final String pickupAddress;
  final double pickupLat;
  final double pickupLng;
  final String? destAddress;
  final double? destLat;
  final double? destLng;
  final double suggestedPrice;
  final String governorate;
  final OrderStatus status;

  OrderModel({
    required this.id,
    required this.type,
    required this.pickupAddress,
    required this.pickupLat,
    required this.pickupLng,
    this.destAddress,
    this.destLat,
    this.destLng,
    required this.suggestedPrice,
    required this.governorate,
    required this.status,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      type: OrderType.values.firstWhere((e) => e.name == json['type']),
      pickupAddress: json['pickup_address'],
      pickupLat: (json['pickup_lat'] as num).toDouble(),
      pickupLng: (json['pickup_lng'] as num).toDouble(),
      destAddress: json['dest_address'],
      destLat: json['dest_lat'] != null ? (json['dest_lat'] as num).toDouble() : null,
      destLng: json['dest_lng'] != null ? (json['dest_lng'] as num).toDouble() : null,
      suggestedPrice: (json['suggested_price'] as num).toDouble(),
      governorate: json['governorate'],
      status: OrderStatus.values.firstWhere((e) => e.name == json['status']),
    );
  }

  Map<String, dynamic> toJson() => {
        'type': type.name,
        'pickup_address': pickupAddress,
        'pickup_lat': pickupLat,
        'pickup_lng': pickupLng,
        'dest_address': destAddress,
        'dest_lat': destLat,
        'dest_lng': destLng,
        'suggested_price': suggestedPrice,
        'governorate': governorate,
      };
}

class BidModel {
  final String id;
  final String driverId;
  final String driverName;
  final double driverRating;
  final String vehicleInfo;
  final double price;
  final int etaMinutes;

  BidModel({
    required this.id,
    required this.driverId,
    required this.driverName,
    required this.driverRating,
    required this.vehicleInfo,
    required this.price,
    required this.etaMinutes,
  });

  factory BidModel.fromJson(Map<String, dynamic> json) {
    return BidModel(
      id: json['id'],
      driverId: json['driver_id'],
      driverName: json['driver_name'],
      driverRating: (json['driver_rating'] as num).toDouble(),
      vehicleInfo: json['vehicle_info'],
      price: (json['price'] as num).toDouble(),
      etaMinutes: json['eta_minutes'],
    );
  }
}
