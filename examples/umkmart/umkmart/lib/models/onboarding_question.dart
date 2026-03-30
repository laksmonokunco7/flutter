class OnboardingQuestion {
  final int id;
  final String questionText;
  final QuestionType questionType;
  final List<QuestionOption> options;
  final String? category;
  final bool isRequired;
  final int order;
  final int scoringWeight;
  final String? helpText;

  OnboardingQuestion({
    required this.id,
    required this.questionText,
    required this.questionType,
    required this.options,
    this.category,
    this.isRequired = true,
    required this.order,
    this.scoringWeight = 1,
    this.helpText,
  });
}

class QuestionOption {
  final String value;
  final String label;
  final String? icon;
  final String? description;
  final int score;
  final List<QuestionOption>? subOptions;
  final bool requiresInput;
  final String? inputLabel;

  QuestionOption({
    required this.value,
    required this.label,
    this.icon,
    this.description,
    this.score = 1,
    this.subOptions,
    this.requiresInput = false,
    this.inputLabel,
  });
}

enum QuestionType {
  singleChoice,
  multipleChoice,
  text,
  number,
  range,
}

class OnboardingResponse {
  final int questionId;
  final dynamic value;
  final dynamic subValue;
  final String? additionalText;

  OnboardingResponse({
    required this.questionId,
    required this.value,
    this.subValue,
    this.additionalText,
  });

  Map<String, dynamic> toJson() => {
        'question_id': questionId,
        'value': value,
        'sub_value': subValue,
        'additional_text': additionalText,
      };
}

class SubscriptionPlan {
  final String id;
  final String name;
  final int priceMonthly;
  final int priceYearly;
  final int? maxProducts;
  final int? maxPhotosPerProduct;
  final int? maxMonthlyOrders;
  final List<String> features;
  final String tier;
  final String? category;

  SubscriptionPlan({
    required this.id,
    required this.name,
    required this.priceMonthly,
    required this.priceYearly,
    this.maxProducts,
    this.maxPhotosPerProduct,
    this.maxMonthlyOrders,
    required this.features,
    required this.tier,
    this.category,
  });
}

class OnboardingRecommendation {
  final int score;
  final String businessCategory;
  final SubscriptionPlan recommendedPlan;
  final String reason;
  final List<SubscriptionPlan> alternativePlans;

  OnboardingRecommendation({
    required this.score,
    required this.businessCategory,
    required this.recommendedPlan,
    required this.reason,
    this.alternativePlans = const [],
  });
}
