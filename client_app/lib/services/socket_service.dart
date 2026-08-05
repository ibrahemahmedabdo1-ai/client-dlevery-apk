import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../config/constants.dart';

class SocketService {
  static final SocketService _instance = SocketService._internal();
  factory SocketService() => _instance;
  SocketService._internal();

  IO.Socket? socket;

  void connect(String token) {
    socket = IO.io(
      AppConstants.socketUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .setAuth({'token': token})
          .build(),
    );
    socket!.connect();
  }

  // العميل يستمع لعروض السائقين الجديدة على طلبه
  void listenForBids(String orderId, Function(dynamic) onBid) {
    socket?.on('order:$orderId:new_bid', onBid);
  }

  // العميل يستمع لموقع السائق أثناء الرحلة
  void listenForDriverLocation(String orderId, Function(dynamic) onLocation) {
    socket?.on('order:$orderId:driver_location', onLocation);
  }

  void emitOrderRequest(Map<String, dynamic> orderData) {
    socket?.emit('order:create', orderData);
  }

  void acceptBid(String orderId, String bidId) {
    socket?.emit('order:accept_bid', {'orderId': orderId, 'bidId': bidId});
  }

  void disconnect() {
    socket?.disconnect();
  }
}
