import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  final _controller = StreamController<bool>.broadcast();

  Stream<bool> get onInternetChanged => _controller.stream;

  ConnectivityService() {
    Connectivity().onConnectivityChanged.listen((results) async {
      final hasInternet = results.any((r) => r != ConnectivityResult.none);
      if (hasInternet) {
        // Optional: verify by pinging a server
        final ok = await checkInternet();
        _controller.add(ok);
      } else {
        _controller.add(false);
      }
    });
  }

  Future<bool> checkInternet() async {
    try {
      final res = await http.get(Uri.parse('https://google.com')).timeout(Duration(seconds: 5));
      return res.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

}
