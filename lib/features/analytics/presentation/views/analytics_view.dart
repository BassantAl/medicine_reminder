import 'package:flutter/material.dart';
import 'package:medicine_reminder/features/analytics/presentation/views/widgets/analytics_view_body.dart';

class AnalyticsView extends StatelessWidget {
  const AnalyticsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: AnalyticsViewBody()));
  }
}
