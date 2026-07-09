import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../widgets/onboarding_scaffold.dart';
import '../widgets/custom_bottom_button.dart';

class LocationScreen extends StatefulWidget {
  final Function(Map<String, dynamic>) onLocationCaptured;
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final double progress;

  const LocationScreen({
    super.key,
    required this.onLocationCaptured,
    required this.onContinue,
    required this.onBack,
    required this.progress,
  });

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  bool _isLoading = false;
  String? _errorMessage;
  String? _detectedLocation;

  Future<void> _getLocation() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw 'Location services are disabled.';
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw 'Location permissions are denied';
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw 'Location permissions are permanently denied, we cannot request permissions.';
      }

      Position position = await Geolocator.getCurrentPosition();
      
      // Reverse geocoding to get city/country
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      String locationName = "Unknown Location";
      if (placemarks.isNotEmpty) {
        final pm = placemarks.first;
        locationName = "${pm.locality ?? pm.subAdministrativeArea ?? ''}, ${pm.country ?? ''}";
      }

      widget.onLocationCaptured({
        'latitude': position.latitude,
        'longitude': position.longitude,
        'location_name': locationName,
      });

      setState(() {
        _detectedLocation = locationName;
        _isLoading = false;
      });

      // Auto-continue after a brief delay to show success
      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) widget.onContinue();
      });

    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      title: "Where are you based?",
      subtitle: "We customize your diet based on local ingredients and regional African food staples.",
      progress: widget.progress,
      onBack: widget.onBack,
      child: Column(
        children: [
          const Gap(40),
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark 
                  ? Colors.white.withValues(alpha: 0.05) 
                  : AppColors.cardBackground,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Icon(
              LucideIcons.mapPin,
              size: 50,
              color: _detectedLocation != null 
                  ? AppColors.deepEmerald 
                  : Theme.of(context).colorScheme.onSurface,
            ),
          ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
          
          const Gap(40),
          
          if (_detectedLocation != null)
            Column(
              children: [
                Icon(Icons.check_circle_rounded, color: AppColors.deepEmerald, size: 24),
                const Gap(8),
                Text(
                  "Detected: $_detectedLocation",
                  textAlign: TextAlign.center,
                  style: AppTypography.theme.titleMedium?.copyWith(
                    color: AppColors.deepEmerald,
                  ),
                ),
              ],
            ).animate().fadeIn()
          else if (_errorMessage != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: AppTypography.theme.bodyMedium?.copyWith(
                  color: Colors.redAccent,
                ),
              ),
            ).animate().shake()
          else
            Text(
              "Your location helps us suggest local foods.",
              textAlign: TextAlign.center,
              style: AppTypography.theme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            
          const Gap(60),
          
          if (_isLoading)
            CircularProgressIndicator(color: Theme.of(context).colorScheme.onSurface)
          else ...[
            CustomBottomButton(
              text: _detectedLocation != null ? "Continue" : "Enable Location",
              onPressed: _getLocation,
            ).animate().fade(delay: 200.ms).slideY(begin: 0.1, end: 0),
            
            const Gap(16),
            
            CustomBottomButton(
              text: "Skip for now",
              isSecondary: true,
              onPressed: widget.onContinue,
            ).animate().fade(delay: 400.ms),
          ],
        ],
      ),
    );
  }
}
