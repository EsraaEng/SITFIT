import 'package:flutter/material.dart';
import '../widgets/active_session_timer_card.dart';
import '../widgets/session_metrics_row.dart';
import '../widgets/correct_percentage_card.dart';

class LiveMonitoringScreen extends StatelessWidget {
  const LiveMonitoringScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF1E2A38)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Active Session',
          style: TextStyle(
            color: Color(0xFF1E2A38),
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            children: const [
              ActiveSessionTimerCard(),
              SizedBox(height: 24),
              SessionMetricsRow(),
              SizedBox(height: 16),
              CorrectPercentageCard(),
              SizedBox(height: 30),
              _EndSessionButton(),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _EndSessionButton extends StatelessWidget {
  const _EndSessionButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pop(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFDE8E8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.stop_rounded, color: Color(0xFFB91C1C), size: 20),
            SizedBox(width: 8),
            Text(
              'End Session',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xFFB91C1C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}