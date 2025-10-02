import 'package:flutter_riverpod/flutter_riverpod.dart';

final tooltipProvider =
    StateNotifierProvider<TooltipNotifier, TooltipState>((ref) {
  return TooltipNotifier();
});

class TooltipNotifier extends StateNotifier<TooltipState> {
  TooltipNotifier() : super(TooltipState());

  showTooltip(String message) {
    state = state.copyWith(showTooltip: true, message: message);
    state = state.copyWith(showTooltip: false);
  }
}

class TooltipState {
  final bool showTooltip;
  final String message;

  TooltipState({
    this.showTooltip = false,
    this.message = '',
  });

  TooltipState copyWith({
    bool? showTooltip,
    String? message,
  }) =>
      TooltipState(
        showTooltip: showTooltip ?? this.showTooltip,
        message: message ?? this.message,
      );
}
