import 'package:flutter_riverpod/flutter_riverpod.dart';




class xpState {
  final int currentXp;
  final int streak;

  const xpState({
    this.currentXp = 0,
    this.streak = 0,
  });

  xpState copyWith({
    int? currentXp,
    int? streak,
  }) => xpState(
    currentXp: currentXp ?? this.currentXp,
    streak: streak ?? this.streak,
  );
}


class XpNotifier extends StateNotifier<xpState> {
  XpNotifier() : super(const xpState());

  void addXp(int amount) {
    state = state.copyWith(currentXp: state.currentXp + amount);
  }

  void resetStreak() {
    state = state.copyWith(streak: 0);
  }

  void incrementStreak() {
    state = state.copyWith(streak: state.streak + 1);
  }

}

final xpProvider = StateNotifierProvider<XpNotifier, xpState>((ref) => XpNotifier());