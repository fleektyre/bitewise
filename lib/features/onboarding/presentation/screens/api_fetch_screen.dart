import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:http/http.dart' as http;
import 'package:bitewise_ai/core/theme/typography.dart';

class ApiFetchScreen extends StatefulWidget {
  final Map<String, dynamic> responses;
  final String text;
  final Function(Map<String, dynamic>)? onComplete;

  const ApiFetchScreen({
    super.key,
    required this.responses,
    required this.text,
    this.onComplete,
  });

  @override
  State<ApiFetchScreen> createState() => _ApiFetchScreenState();
}

class _ApiFetchScreenState extends State<ApiFetchScreen> {
  @override
  void initState() {
    super.initState();
    _fetchPlan();
  }

  Future<void> _fetchPlan() async {
    try {
      // Connect to the local FastAPI python backend
      // Note: 10.0.2.2 is safe for Android Emulator, localhost for iOS simulator / web
      // Since it's web we use localhost or 127.0.0.1
      final res = await http.post(
        Uri.parse('http://127.0.0.1:8000/generate-plan'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'responses': widget.responses}),
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        if (mounted) {
          widget.onComplete?.call(data['plan'] ?? {});
        }
      } else {
        // Fallback for demo if backend is offline
        _goMock();
      }
    } catch (e) {
      _goMock();
    }
  }

  void _goMock() {
    if (mounted) {
      widget.onComplete?.call({});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).colorScheme.primary),
            ).animate().scale(duration: 400.ms),
            const Gap(32),
            Text(
              widget.text,
              style: AppTypography.heading2.copyWith(color: Theme.of(context).colorScheme.onSurface),
              textAlign: TextAlign.center,
            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
          ],
        ),
      ),
    );
  }
}
