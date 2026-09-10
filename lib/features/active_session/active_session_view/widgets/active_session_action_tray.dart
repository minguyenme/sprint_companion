import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../active_session_view_model.dart';
import '../../active_session_repository.dart';
import 'active_session_primary_button.dart';
import 'active_session_reset_button.dart';

class ActiveSessionActionTray extends StatelessWidget {
  const ActiveSessionActionTray({super.key});

  @override
  Widget build(BuildContext context) {
    final status = context.select<ActiveSessionViewModel, ActiveSessionStatus>(
      (viewModel) => viewModel.status,
    );

    if (status == ActiveSessionStatus.inactive ||
        status == ActiveSessionStatus.initializing ||
        status == ActiveSessionStatus.idle) {
      return const Row(
        children: [Expanded(child: ActiveSessionPrimaryButton())],
      );
    }

    return const Row(
      children: [
        ActiveSessionResetButton(),
        SizedBox(width: 16),
        Expanded(child: ActiveSessionPrimaryButton()),
      ],
    );
  }
}
