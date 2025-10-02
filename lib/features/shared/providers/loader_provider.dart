import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final loaderProvider =
    StateNotifierProvider<LoaderNotifier, LoaderState>((ref) {
  return LoaderNotifier();
});

class LoaderNotifier extends StateNotifier<LoaderState> {
  LoaderNotifier() : super(LoaderState());

  showLoader() {
    if (state.loadingNormal) return;
    FocusManager.instance.primaryFocus?.unfocus();

    state = state.copyWith(
      loadingNormal: true,
    );
  }

  showCambipointLoader() {
    if (state.loadingCambipoint) return;
    FocusManager.instance.primaryFocus?.unfocus();

    state = state.copyWith(
      loadingCambipoint: true,
    );
  }

  dismissLoader() {
    if (!state.loadingNormal) return;

    state = state.copyWith(
      loadingNormal: false,
    );
  }

  dismissCambipointLoader() {
    if (!state.loadingCambipoint) return;

    state = state.copyWith(
      loadingCambipoint: false,
    );
  }
}

class LoaderState {
  final bool loadingNormal;
  final bool loadingCambipoint;
  LoaderState({
    this.loadingNormal = false,
    this.loadingCambipoint = false,
  });

  LoaderState copyWith({
    bool? loadingNormal,
    bool? loadingCambipoint,
  }) =>
      LoaderState(
        loadingNormal: loadingNormal ?? this.loadingNormal,
        loadingCambipoint: loadingCambipoint ?? this.loadingCambipoint,
      );
}
