import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

import 'transport.dart';

typedef SourceImageKey = ({Uri url, int width, SourceTransport transport});

/// Les images partagent les limites réseau des catalogues et le cache Flutter.
/// Les paliers évitent de redécoder à chaque pixel de redimensionnement.
class SourceImage extends ImageProvider<SourceImageKey> {
  const SourceImage(this.url, this.transport, this.width);

  final Uri url;
  final SourceTransport transport;
  final double width;

  @override
  Future<SourceImageKey> obtainKey(ImageConfiguration configuration) {
    final pixels = width * (configuration.devicePixelRatio ?? 1);
    final target = const [
      192,
      384,
      640,
      960,
      1280,
      1600,
      2048,
    ].firstWhere((w) => w >= pixels, orElse: () => 2048);
    return SynchronousFuture((url: url, width: target, transport: transport));
  }

  @override
  ImageStreamCompleter loadImage(
    SourceImageKey key,
    ImageDecoderCallback decode,
  ) => MultiFrameImageStreamCompleter(codec: _load(key, decode), scale: 1);

  Future<ui.Codec> _load(
    SourceImageKey key,
    ImageDecoderCallback decode,
  ) async {
    try {
      final response = await transport.get(url);
      return await decode(
        await ui.ImmutableBuffer.fromUint8List(response.bytes),
        getTargetSize: (w, h) {
          // 8 millions de pixels maximum par planche, y compris les bandes verticales.
          final ratio = [
            1.0,
            key.width / w,
            8192 / h,
            math.sqrt(8000000 / (w * h)),
          ].reduce(math.min);
          return ui.TargetImageSize(
            width: math.max(1, (w * ratio).floor()),
            height: math.max(1, (h * ratio).floor()),
          );
        },
      );
    } catch (_) {
      scheduleMicrotask(() => PaintingBinding.instance.imageCache.evict(key));
      rethrow;
    }
  }
}
