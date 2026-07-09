import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/colors.dart';
import 'core/constants/onboarding_data.dart';
import 'features/onboarding/presentation/screens/splash_screen.dart';
import 'features/onboarding/presentation/screens/welcome_screen.dart';
import 'features/onboarding/presentation/screens/questionnaire_screen.dart';
import 'features/onboarding/presentation/screens/picker_screen.dart';
import 'features/onboarding/presentation/screens/processing_screen.dart';
import 'features/onboarding/providers/onboarding_provider.dart';
import 'features/auth/presentation/screens/sign_in_screen.dart';
import 'features/auth/presentation/screens/sign_up_screen.dart';
import 'features/dashboard/presentation/screens/dashboard_screen.dart';
import 'features/onboarding/presentation/screens/api_fetch_screen.dart';
import 'features/onboarding/presentation/screens/desired_weight_screen.dart';
import 'features/onboarding/presentation/screens/birth_year_screen.dart';
import 'features/onboarding/presentation/screens/encouragement_screen.dart';
import 'features/onboarding/presentation/screens/location_screen.dart';
import 'features/onboarding/presentation/screens/subscription_screen.dart';
import 'core/theme/theme_provider.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    return MaterialApp(
      title: 'Bitewise AI',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppColors.backgroundLight,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.textBlack,
          primary: AppColors.textBlack,
          secondary: AppColors.gold,
          surface: Colors.white,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.backgroundDark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.white,
          primary: Colors.white,
          secondary: AppColors.gold,
          surface: const Color(0xFF09090B),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const MainOrchestrator(),
      routes: {
        '/welcome': (context) => WelcomeScreen(onGetStarted: () {}, onSignIn: () {}),
        '/signup': (context) => const SignUpScreen(),
        '/signin': (context) => const SignInScreen(),
        '/dashboard': (context) => const DashboardScreen(generatedPlan: {}),
      },
    );
  }
}

class MainOrchestrator extends ConsumerStatefulWidget {
  const MainOrchestrator({super.key});

  @override
  ConsumerState<MainOrchestrator> createState() => _MainOrchestratorState();
}

class _MainOrchestratorState extends ConsumerState<MainOrchestrator> {
  final PageController _pageController = PageController();
  bool _showSplash = true;

  void _nextPage() {
    final state = ref.read(onboardingProvider);
    final currentStepId = onboardingData[state.currentStep].id;
    final notifier = ref.read(onboardingProvider.notifier);
    
    int jump = 1;
    if (currentStepId == 'height_weight') {
      final goal = state.responses['primary_goal'];
      if (goal == 'Maintain') {
        // Automatically set desired weight to current weight for Maintain goal
        final currentWeight = state.responses['weight'] ?? 70.0;
        notifier.setResponse('desired_weight', currentWeight);
        jump = 2; // Skip desired_weight (5) to encouragement (6)
      }
    }

    for (int i = 0; i < jump; i++) {
      notifier.nextStep();
    }
    
    _pageController.animateToPage(
      ref.read(onboardingProvider).currentStep,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _previousPage() {
    final state = ref.read(onboardingProvider);
    final currentStepId = onboardingData[state.currentStep].id;
    
    int jump = 1;
    if (currentStepId == 'encouragement') {
      final goal = state.responses['primary_goal'];
      if (goal == 'Maintain') {
        jump = 2; // Jump back from 6 to 4 (height_weight)
      }
    }

    for (int i = 0; i < jump; i++) {
      ref.read(onboardingProvider.notifier).previousStep();
    }

    _pageController.animateToPage(
      ref.read(onboardingProvider).currentStep,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _handleLocationCaptured(Map<String, dynamic> data) {
    final notifier = ref.read(onboardingProvider.notifier);
    notifier.setResponse('location_lat', data['latitude']);
    notifier.setResponse('location_lng', data['longitude']);
    notifier.setResponse('location_name', data['location_name']);
  }

  @override
  Widget build(BuildContext context) {
    if (_showSplash) {
      return SplashScreen(
        onFinish: () {
          setState(() {
            _showSplash = false;
          });
        },
      );
    }

    final state = ref.watch(onboardingProvider);
    final notifier = ref.read(onboardingProvider.notifier);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: onboardingData.map((step) {
          switch (step.type) {
            case QuestionType.welcome:
              return WelcomeScreen(
                onGetStarted: _nextPage,
                onSignIn: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const SignInScreen(),
                    ),
                  );
                },
              );
              
            case QuestionType.singleChoice:
              return QuestionnaireScreen(
                title: step.title,
                subtitle: step.subtitle,
                options: step.options,
                selectedOption: state.responses[step.id],
                onOptionSelected: (val) {
                  notifier.setResponse(step.id, val);
                },
                onContinue: _nextPage,
                onBack: _previousPage,
                progress: state.progress,
              );
              
            case QuestionType.heightWeight:
              return PickerScreen(
                initialHeight: state.responses['height'] ?? 170.0,
                initialWeight: state.responses['weight'] ?? 70.0,
                onValuesChanged: (h, w) {
                  notifier.setResponse('height', h);
                  notifier.setResponse('weight', w);
                },
                onContinue: _nextPage,
                onBack: _previousPage,
                progress: state.progress,
              );
              
            case QuestionType.processing:
              return ProcessingScreen(
                text: step.processingText,
                onComplete: _nextPage,
              );
              
            case QuestionType.desiredWeight:
              return DesiredWeightScreen(
                initialWeight: state.responses['desired_weight'] ?? (state.responses['weight'] ?? 70.0),
                goal: state.responses['primary_goal'] ?? 'Maintain',
                onWeightChanged: (val) {
                  notifier.setResponse('desired_weight', val);
                },
                onContinue: _nextPage,
                onBack: _previousPage,
                progress: state.progress,
              );

            case QuestionType.encouragement:
              return EncouragementScreen(
                currentWeight: state.responses['weight'] ?? 70.0,
                desiredWeight: state.responses['desired_weight'] ?? 70.0,
                goal: state.responses['primary_goal'] ?? 'Maintain',
                onContinue: _nextPage,
                onBack: _previousPage,
                progress: state.progress,
              );
              
            case QuestionType.birthYear:
              return BirthYearScreen(
                initialYear: state.responses['birth_year'] ?? 1995,
                onYearChanged: (val) {
                  notifier.setResponse('birth_year', val);
                },
                onContinue: _nextPage,
                onBack: _previousPage,
                progress: state.progress,
              );
              
            case QuestionType.location:
              return LocationScreen(
                onLocationCaptured: _handleLocationCaptured,
                onContinue: _nextPage,
                onBack: _previousPage,
                progress: state.progress,
              );
              
            case QuestionType.apiFetch:
              return ApiFetchScreen(
                responses: state.responses,
                text: step.processingText,
                onComplete: (plan) {
                  notifier.setResponse('generated_plan', plan);
                  _nextPage();
                },
              );
              
            case QuestionType.subscription:
              return SubscriptionScreen(
                onContinue: () {
                  notifier.setResponse('is_premium', true);
                  // Navigate to sign up after subscription
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => SignUpScreen(
                        generatedPlan: state.responses['generated_plan'],
                      ),
                    ),
                  );
                },
                onBack: _previousPage,
              );
              
            default:
              return const SizedBox();
          }
        }).toList(),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
