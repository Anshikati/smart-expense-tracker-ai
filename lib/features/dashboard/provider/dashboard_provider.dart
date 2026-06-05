import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardState {
  final double totalSpent;
  final int healthScore;
  final double savings;

  DashboardState({
    required this.totalSpent,
    required this.healthScore,
    required this.savings,
  });
}

class DashboardNotifier extends StateNotifier<DashboardState> {
  DashboardNotifier()
      : super(
          DashboardState(
            totalSpent: 12450,
            healthScore: 82,
            savings: 4250,
          ),
        );

  void updateExpense(double amount) {
    state = DashboardState(
      totalSpent: state.totalSpent + amount,
      healthScore: state.healthScore - 1,
      savings: state.savings - (amount * 0.1),
    );
  }
}

final dashboardProvider =
    StateNotifierProvider<DashboardNotifier, DashboardState>(
  (ref) => DashboardNotifier(),
);