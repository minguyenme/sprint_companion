import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../active_session_view_model.dart';

class ActiveSessionResetButton extends StatelessWidget {
  const ActiveSessionResetButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64,
      child: OutlinedButton(
        onPressed: context.read<ActiveSessionViewModel>().handleReset,
        style: OutlinedButton.styleFrom(padding: EdgeInsets.zero),
        child: Icon(Icons.close_rounded, size: 24),
      ),
    );
  }
}
