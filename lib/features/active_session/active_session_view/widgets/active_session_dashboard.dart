import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../active_session_view_model.dart';
import '../../active_session_repository.dart';
import 'active_session_metric_card.dart';

class ActiveSessionDashboard extends StatelessWidget {
  const ActiveSessionDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final status = context.select<ActiveSessionViewModel, ActiveSessionStatus>(
      (viewModel) => viewModel.status,
    );

    final metrics = status == ActiveSessionStatus.analyzed
        ? context.read<ActiveSessionViewModel>().analysisUi
        : null;

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 2,
      children: [
        ActiveSessionMetricCard(
          title: 'Session Duration',
          value: metrics?.sessionDuration ?? '--',
        ),
        ActiveSessionMetricCard(
          title: 'Intense Duration',
          value: metrics?.intenseDuration ?? '--',
        ),
        ActiveSessionMetricCard(
          title: 'Max G-Force',
          value: metrics?.maxGForce ?? '--',
        ),
        ActiveSessionMetricCard(
          title: 'Max GPS Speed',
          value: metrics?.maxGpsSpeed ?? '--',
        ),
        ActiveSessionMetricCard(
          title: 'Fatigue Index',
          value: metrics?.fatigueIndex ?? '--',
        ),
        ActiveSessionMetricCard(
          title: 'Analysis version',
          value: metrics?.version ?? '--',
        ),
      ],
    );
  }
}
