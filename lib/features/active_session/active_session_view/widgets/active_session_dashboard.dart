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

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ActiveSessionMetricCard(
                title: 'Session Duration',
                value: metrics?.sessionDuration ?? '--',
              ),
            ),
            Expanded(
              child: ActiveSessionMetricCard(
                title: 'Intense Duration',
                value: metrics?.intenseDuration ?? '--',
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: ActiveSessionMetricCard(
                title: 'Max G-Force',
                value: metrics?.maxGForce ?? '--',
              ),
            ),
            Expanded(
              child: ActiveSessionMetricCard(
                title: 'Max GPS Speed',
                value: metrics?.maxGpsSpeed ?? '--',
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: ActiveSessionMetricCard(
                title: 'Fatigue Index',
                value: metrics?.fatigueIndex ?? '--',
              ),
            ),
            Expanded(
              child: ActiveSessionMetricCard(
                title: 'Analysis version',
                value: metrics?.version ?? '--',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
