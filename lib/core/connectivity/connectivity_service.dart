import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:content_schema/content_schema.dart';
import 'package:http/http.dart' as http;

enum ConnectivityStatus { online, offline, checking }

class ConnectivityService {
  new({required this.policy, Connectivity? connectivity, http.Client? client})
    : _connectivity = connectivity ?? Connectivity(),
      _client = client ?? http.Client();

  final ConnectivityPolicy policy;
  final Connectivity _connectivity;
  final http.Client _client;

  Stream<List<ConnectivityResult>> get changes =>
      _connectivity.onConnectivityChanged;

  Future<bool> hasNetworkInterface() async {
    final results = await _connectivity.checkConnectivity();
    return results.any((result) => result != ConnectivityResult.none);
  }

  Future<bool> probe() async {
    try {
      final response = await _client
          .get(Uri.parse(policy.probeUrl))
          .timeout(Duration(milliseconds: policy.timeoutMs));
      return response.statusCode >= 200 && response.statusCode < 400;
    } on Object {
      return false;
    }
  }

  Future<bool> isOnline() async {
    if (policy.policy == ConnectivityGatePolicy.off) return true;
    final hasInterface = await hasNetworkInterface();
    if (!hasInterface) return false;
    return await probe();
  }
}
