enum QuestionType {
  welcome,
  singleChoice,
  heightWeight,
  processing,
  completion,
  apiFetch,
  desiredWeight,
  birthYear,
  encouragement,
  location,
  subscription,
}

class OnboardingStep {
  final String id;
  final QuestionType type;
  final String title;
  final String subtitle;
  final List<Map<String, dynamic>> options;
  final String processingText;

  const OnboardingStep({
    required this.id,
    required this.type,
    this.title = '',
    this.subtitle = '',
    this.options = const [],
    this.processingText = '',
  });
}

final List<OnboardingStep> onboardingData = [
  const OnboardingStep(id: 'welcome', type: QuestionType.welcome), // 0
  const OnboardingStep(
      id: 'gender',
      type: QuestionType.singleChoice,
      title: 'Choose your Gender',
      subtitle: 'This helps us calibrate your custom plan.',
      options: [
        {'title': 'Male', 'icon': 'male'},
        {'title': 'Female', 'icon': 'female'},
        {'title': 'Other', 'icon': 'other'}
      ]), // 1
  const OnboardingStep(
      id: 'primary_goal',
      type: QuestionType.singleChoice,
      title: 'What is your goal?',
      subtitle: 'This helps us generate a plan for your calorie intake.',
      options: [
        {'title': 'Gain weight', 'icon': 'build muscle'},
        {'title': 'Maintain', 'icon': 'maintain health'},
        {'title': 'Lose weight', 'icon': 'lose weight'}
      ]), // 2
  const OnboardingStep(
      id: 'referral_source',
      type: QuestionType.singleChoice,
      title: 'Where did you hear about us?',
      subtitle: 'Help us grow our community.',
      options: [
        {'title': 'Instagram', 'icon': 'instagram'},
        {'title': 'TikTok', 'icon': 'tiktok'},
        {'title': 'Facebook', 'icon': 'facebook'},
        {'title': 'YouTube', 'icon': 'youtube'},
        {'title': 'Snapchat', 'icon': 'snapchat'},
        {'title': 'Google Search', 'icon': 'google search'},
        {'title': 'Friend/Family', 'icon': 'friend/family'},
        {'title': 'Other', 'icon': 'other'}
      ]), // 3
  const OnboardingStep(id: 'height_weight', type: QuestionType.heightWeight), // 4
  const OnboardingStep(
      id: 'desired_weight',
      type: QuestionType.desiredWeight,
      title: 'What is your desired weight?',
      subtitle: 'Set a target weight for your plan.'), // 5
  const OnboardingStep(
      id: 'encouragement',
      type: QuestionType.encouragement,
      title: 'Realistic Target',
      subtitle: ''), // 6
  const OnboardingStep(
      id: 'birth_year',
      type: QuestionType.birthYear,
      title: 'When were you born?',
      subtitle: 'This helps us refine your metabolic calculations.'), // 7
  const OnboardingStep(
      id: 'location',
      type: QuestionType.location,
      title: 'Where are you based?',
      subtitle: 'We customize your diet based on local ingredients.'), // 8
  const OnboardingStep(
      id: 'activity_level',
      type: QuestionType.singleChoice,
      title: 'How active are you daily?',
      subtitle: 'Outside of dedicated workouts.',
      options: [
        {'title': 'Sedentary', 'subtitle': 'Desk job, mostly sitting'},
        {'title': 'Lightly Active', 'subtitle': 'On my feet often'},
        {'title': 'Very Active', 'subtitle': 'Physical job or constant movement'}
      ]), // 9
  const OnboardingStep(
      id: 'processing',
      type: QuestionType.processing,
      processingText: 'Building your personalized Bitewise AI plan...'), // 10
  const OnboardingStep(
      id: 'apiFetch',
      type: QuestionType.apiFetch,
      processingText: 'Finalizing your personalized plan...'), // 11
  const OnboardingStep(
    id: 'subscription',
    type: QuestionType.subscription,
    title: "Unlock Premium Access",
    subtitle: "Get the most out of BiteWise AI with full access to personalized plans and local insights.",
  ), // 12
];
