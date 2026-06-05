import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'provider/dashboard_provider.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

@override
Widget build(BuildContext context, WidgetRef ref) {
  final data = ref.watch(dashboardProvider);

  return Scaffold(
    backgroundColor: AppColors.background,
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

              // GREETING
              const Text(
                "Good Morning, Anshika ☀️",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 4),

              const Text(
                "Your Money. Your Control.",
                style: TextStyle(
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 20),

ElevatedButton(
  onPressed: () {
    ref.read(dashboardProvider.notifier).updateExpense(500);
  },
  child: const Text("Add ₹500 Expense"),
),

              // TOTAL SPENDING CARD
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Total Spending",
                      style: TextStyle(color: Colors.white70),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "₹${data.totalSpent.toStringAsFixed(0)}",
                      style: TextStyle(
                        fontSize: 28,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // FINANCIAL HEALTH SCORE
              _infoCard(
                title: "Financial Health",
                value: "${data.healthScore} / 100",
                subtitle: "Excellent spending control",
              ),

              const SizedBox(height: 10),

              // AI INSIGHT
              _infoCard(
                title: "AI Insight",
                value: "Food +22%",
                subtitle: "Compared to last month",
              ),

              const SizedBox(height: 10),

              // SAVINGS PREDICTOR
              _infoCard(
                title: "Savings Predictor",
                value: "₹${data.savings.toStringAsFixed(0)}",
                subtitle: "Expected savings this month",
              ),

              const SizedBox(height: 20),

              // QUICK ACTIONS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _action(Icons.camera_alt, "Scan"),
                  _action(Icons.mic, "Voice"),
                  _action(Icons.add, "Add"),
                  _action(Icons.insights, "AI"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard({
    required String title,
    required String value,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _action(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: Colors.white,
          child: Icon(icon, color: AppColors.primary),
        ),
        const SizedBox(height: 5),
        Text(label),
      ],
    );
  }
}