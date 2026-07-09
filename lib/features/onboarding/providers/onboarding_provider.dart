import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/onboarding_data.dart';

class OnboardingState {
  final int currentStep;
  final int totalSteps;
  final Map<String, dynamic> responses;

  const OnboardingState({
    this.currentStep = 0,
    this.totalSteps = 34,
    this.responses = const {},
  });

  OnboardingState copyWith({
    int? currentStep,
    int? totalSteps,
    Map<String, dynamic>? responses,
  }) {
    return OnboardingState(
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps ?? this.totalSteps,
      responses: responses ?? this.responses,
    );
  }

  double get progress => totalSteps <= 1 ? 0 : currentStep / (totalSteps - 1);
}

class OnboardingNotifier extends StateNotifier<OnboardingState> {
  OnboardingNotifier() : super(OnboardingState(totalSteps: onboardingData.length));

  void nextStep() {
    if (state.currentStep < state.totalSteps - 1) {
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void previousStep() {
    if (state.currentStep > 0) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }
  
  void setResponse(String key, dynamic value) {
    state = state.copyWith(
      responses: {
        ...state.responses,
        key: value,
      },
    );
  }
}

final onboardingProvider = StateNotifierProvider<OnboardingNotifier, OnboardingState>((ref) {
  return OnboardingNotifier();
});
