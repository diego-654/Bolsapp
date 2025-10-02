import 'dart:async';
import 'dart:ui_web' as ui;
import 'dart:html' as html;

dynamic listen(void Function(String? message) callback) {
  String? message;

  return html.window.onMessage.listen((msg) {
    message = msg.data;
    callback(message);
  });
}

void cancel(subscription) {
  try {
    if (subscription is StreamSubscription<html.MessageEvent>) {
      subscription.cancel();
    }
  } catch (_) {}
}

void createIframe(String src, String map) {
  ui.platformViewRegistry.registerViewFactory(
    map,
    (int viewId) => html.IFrameElement()
      ..style.height = '100%'
      ..style.width = '100%'
      ..src = src
      ..style.border = 'none',
  );
}

descargarPdf({
  required dynamic data,
  required String nombreArchivo,
}) {
  var url = html.Url.createObjectUrlFromBlob(html.Blob([data]));
  html.AnchorElement(href: url)
    ..setAttribute('download', nombreArchivo)
    ..click();
}
