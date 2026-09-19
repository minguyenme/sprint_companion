import 'package:flutter/material.dart';

class ActiveSessionMetricCard extends StatelessWidget {
  final String title;
  final String value;

  const ActiveSessionMetricCard({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      child: Column(children: [Text(title), Text(value)]),
    );
  }
}
