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

    final canReset =
        status != ActiveSessionStatus.inactive &&
        status != ActiveSessionStatus.initializing &&
        status != ActiveSessionStatus.idle;

    return Stack(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 250),
            opacity: canReset ? 1 : 0,
            child: const ActiveSessionResetButton(),
          ),
        ),
        AnimatedPadding(
          duration: const Duration(milliseconds: 250),
          curve: Curves.ease,
          padding: EdgeInsets.only(left: canReset ? 80 : 0),
          child: const SizedBox(
            width: double.infinity,
            child: ActiveSessionPrimaryButton(),
          ),
        ),
      ],
    );
  }
}
