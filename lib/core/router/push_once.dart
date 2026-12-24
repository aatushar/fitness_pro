import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Pages that already pushed one page this frame (see [PushOnce]).
final _pushedThisFrame = Expando<bool>('pushOnce');

extension PushOnce on BuildContext {
  /// [push], but at most once per tap: ignored while this page is not the
  /// one on top (its first push is already opening), and for any second
  /// push from the same page before the next frame. So a double tap never
  /// stacks the same page twice. Completes with null when ignored.
  Future<T?> pushOnce<T extends Object?>(String location, {Object? extra}) {
    final route = ModalRoute.of(this);
    if (route != null) {
      if (!route.isCurrent || _pushedThisFrame[route] == true) {
        return Future<T?>.value();
      }
      _pushedThisFrame[route] = true;
      // By the next frame the new page is on top, and isCurrent takes over.
      SchedulerBinding.instance
          .addPostFrameCallback((_) => _pushedThisFrame[route] = null);
    }
    return push<T>(location, extra: extra);
  }
}
