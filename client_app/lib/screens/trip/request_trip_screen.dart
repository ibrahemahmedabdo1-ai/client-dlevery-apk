import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../config/constants.dart';
import '../../config/theme.dart';
import '../../models/order_model.dart';
import '../../services/socket_service.dart';
import '../../l10n/app_localizations.dart';

class RequestTripScreen extends StatefulWidget {
  final OrderType type;
  const RequestTripScreen({super.key, required this.type});

  @override
  State<RequestTripScreen> createState() => _RequestTripScreenState();
}

class _RequestTripScreenState extends State<RequestTripScreen> {
  final _priceController = TextEditingController();
  String _governorate = AppConstants.egyptGovernorates.first;
  final List<BidModel> _bids = [];
  bool _isBidding = false;
  String? _orderId;

  void _submitOrder() {
    // TODO: نداء حقيقي لإنشاء الطلب عبر ApiService ثم فتح اتصال السوكيت
    setState(() {
      _isBidding = true;
      _orderId = 'temp-order-id';
    });

    // مثال محاكاة استقبال عروض السائقين لحظياً عبر السوكيت
    SocketService().listenForBids(_orderId!, (data) {
      setState(() {
        _bids.add(BidModel.fromJson(Map<String, dynamic>.from(data)));
      });
    });
  }

  void _acceptBid(BidModel bid) {
    SocketService().acceptBid(_orderId!, bid.id);
    // التنقل لشاشة تتبع الرحلة الحية بعد قبول العرض
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(_titleFor(widget.type, t))),
      body: Column(
        children: [
          SizedBox(
            height: 260,
            child: GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: LatLng(30.0444, 31.2357), // القاهرة كموقع افتراضي
                zoom: 13,
              ),
              myLocationEnabled: true,
              onMapCreated: (_) {},
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.governorate, style: Theme.of(context).textTheme.labelLarge),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _governorate,
                    items: AppConstants.egyptGovernorates
                        .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                        .toList(),
                    onChanged: (v) => setState(() => _governorate = v!),
                  ),
                  const SizedBox(height: 16),
                  Text(t.offerPrice, style: Theme.of(context).textTheme.labelLarge),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _priceController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(suffixText: 'ج.م'),
                  ),
                  const SizedBox(height: 20),
                  if (!_isBidding)
                    ElevatedButton(onPressed: _submitOrder, child: Text(t.submit)),
                  if (_isBidding) ...[
                    Text(t.driverOffers, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    if (_bids.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Row(
                          children: [
                            const SizedBox(
                                width: 18, height: 18,
                                child: CircularProgressIndicator(strokeWidth: 2)),
                            const SizedBox(width: 12),
                            Text(t.waitingDrivers),
                          ],
                        ),
                      ),
                    ..._bids.map((bid) => Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            leading: const CircleAvatar(child: Icon(Icons.person)),
                            title: Text(bid.driverName),
                            subtitle: Text('⭐ ${bid.driverRating} • ${bid.vehicleInfo} • ${bid.etaMinutes} دقيقة'),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('${bid.price} ج.م',
                                    style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary)),
                                TextButton(
                                  onPressed: () => _acceptBid(bid),
                                  child: Text(t.accept),
                                ),
                              ],
                            ),
                          ),
                        )),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _titleFor(OrderType type, AppLocalizations t) {
    switch (type) {
      case OrderType.ride:
        return t.requestRide;
      case OrderType.parcel:
        return t.requestParcel;
      case OrderType.market:
        return t.requestMarket;
    }
  }
}
