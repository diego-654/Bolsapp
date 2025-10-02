import 'dart:async';
import 'dart:convert';
import 'package:sab_bolsapp/constants/environment.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

enum CircuitState { closed, open, halfOpen }

class SocketService {
  final String url;
  final Duration resetTimeout;
  final int failureThreshold;
  final int retryLimit;

  WebSocketChannel? _channel;
  StreamSubscription? _subscription;

  CircuitState _state = CircuitState.closed;
  int _failureCount = 0;
  int _retryCount = 0;
  Timer? _resetTimer;
  bool _isPaused = false;

  Function(String message)? onMessage;
  Function(Object error)? onError;
  Function()? onConnected;
  Function()? onDisconnected;

  SocketService({
    required this.url,
    this.resetTimeout = const Duration(seconds: 10),
    this.failureThreshold = 3,
    this.retryLimit = 5,
  });

  CircuitState get state => _state;
  WebSocketChannel? get channel => _channel;

  void connect() {
    if (_state == CircuitState.open) {
      print("Circuit is OPEN. Cannot connect now.");
      return;
    }

    _tryConnect();
  }

  void _tryConnect() {
    try {
      _channel = IOWebSocketChannel.connect(
        Uri.parse(url),
        headers: {
          "Sec-WebSocket-Version": "13",
          // "Sec-WebSocket-Key": "JcOet+S8WkCcVIh/GnGemA==",
          "Connection": "Upgrade",
          "Upgrade": "websocket",
          "Authorization": Environment.userAuthorization,
          "Sec-WebSocket-Extensions":
              "permessage-deflate; client_max_window_bits",
          "Host": "apps2.grupocoril.com",
        },
      );
      _state = (_state == CircuitState.halfOpen) ? CircuitState.closed : _state;
      _retryCount = 0;

      onConnected?.call();

      _subscription = _channel!.stream.listen(
        (message) {
          _failureCount = 0; // reset on success
          onMessage?.call(message);
        },
        onError: (error) {
          _handleFailure(error);
        },
        onDone: () {
          _handleFailure("Connection closed unexpectedly");
        },
        cancelOnError: true,
      );
    } catch (e) {
      _handleFailure(e);
    }
  }

  void _handleFailure(Object error) {
    _failureCount++;
    _retryCount++;
    onError?.call(error);
    disconnect();

    if (_failureCount >= failureThreshold) {
      _openCircuit();
    } else if (_retryCount < retryLimit) {
      Future.delayed(const Duration(seconds: 2), connect);
    }
  }

  void _openCircuit() {
    _state = CircuitState.open;
    print("Circuit OPENED due to repeated failures.");

    _resetTimer = Timer(resetTimeout, () {
      _state = CircuitState.halfOpen;
      print("Circuit is HALF-OPEN. Trying to reconnect...");
      connect();
    });
  }

  void send({
    // required String operationType,
    required String moneda1,
    required String moneda2,
  }) {
    if (_state == CircuitState.closed && _channel != null) {
      _channel!.sink.add(jsonEncode({
        'baseCurrency': 'USD',
        'quoteCurrency': 'PEN',
        // 'operationType': 'BUY',
        'baseAmount': moneda1,
        'quoteAmount': moneda2,
      }));
    } else {
      print("Cannot send message WebSocket. Circuit is not CLOSED.");
    }
  }

  /// Pausa la recepción de mensajes (y opcionalmente la conexión).
  void pause() {
    if (_isPaused || _channel == null) return;
    print("WebSocket pausado");
    _isPaused = true;
    _subscription?.pause(); // Pausa la recepción de eventos
    // Si quieres cerrar la conexión completamente, también podrías hacer:
    // disconnect();
  }

  /// Reanuda la recepción de mensajes (o reconecta si fue desconectado).
  void resume() {
    if (!_isPaused) return;
    print("WebSocket reanudado");
    _isPaused = false;

    if (_channel != null) {
      _subscription?.resume(); // Reanuda si solo pausaste
    } else if (_state != CircuitState.open) {
      connect(); // Reconecta si cerraste
    }
  }

  void disconnect() {
    _subscription?.cancel();
    _channel?.sink.close();
    _channel = null;
    onDisconnected?.call();
  }

  void dispose() {
    disconnect();
    _resetTimer?.cancel();
  }
}
