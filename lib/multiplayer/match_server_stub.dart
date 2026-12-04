import '../models/multiplayer_models.dart';
import '../models/vedic_models.dart';

class MatchServer {
  static const int defaultPort = 8080;
  static const bool isSupported = false;

  final Duration graceWindow;
  final Duration advanceDelay;

  String matchId = '';
  String hostIp = '';
  int port = defaultPort;

  MatchServer({
    this.graceWindow = const Duration(milliseconds: 250),
    this.advanceDelay = const Duration(seconds: 2),
  });

  Future<String> getLocalWifiIp() async => '';

  Future<MatchSnapshot> startNewMatch({
    required VedicItem item,
    required Player hostPlayer,
    int totalQuestions = 25,
    int port = defaultPort,
  }) {
    throw UnsupportedError(
      'Hosting a WiFi match server is not supported in web browsers.',
    );
  }

  Future<MatchSnapshot?> resumeHostMatch(MatchSnapshot saved) async => null;

  Future<void> stop() async {}
}
