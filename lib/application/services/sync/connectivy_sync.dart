import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  final _conn = Connectivity();
  StreamSubscription? _sub;

  void listen({required Future<void> Function() onReconnect}) {
    _sub?.cancel();
    _sub = _conn.onConnectivityChanged.listen((r) async {
      final online = r != ConnectivityResult.none;
      if (online) await onReconnect();
    });
  }

  void dispose() => _sub?.cancel();
}
