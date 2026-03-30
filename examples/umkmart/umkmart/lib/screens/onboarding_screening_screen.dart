import 'package:flutter/material.dart';
import '../models/onboarding_question.dart';
import '../services/onboarding_service.dart';
import 'onboarding_recommendation_screen.dart';

class OnboardingScreeningScreen extends StatefulWidget {
  final String storeName;
  final String storeCategory;

  const OnboardingScreeningScreen({
    super.key,
    required this.storeName,
    required this.storeCategory,
  });

  @override
  State<OnboardingScreeningScreen> createState() =>
      _OnboardingScreeningScreenState();
}

class _OnboardingScreeningScreenState extends State<OnboardingScreeningScreen> {
  final PageController _pageController = PageController();
  final List<OnboardingQuestion> _questions = OnboardingService.getQuestions();
  final Map<int, OnboardingResponse> _responses = {};

  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _questions.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _submit();
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _submit() {
    final responseList = _responses.values.toList();
    final recommendation = OnboardingService.recommendPlan(responseList);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OnboardingRecommendationScreen(
          recommendation: recommendation,
          storeName: widget.storeName,
        ),
      ),
    );
  }

  bool _canProceed() {
    final currentQuestion = _questions[_currentPage];
    return _responses.containsKey(currentQuestion.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text('Profil Usaha'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Progress Bar
          Container(
            color: const Color(0xFF4CAF50),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Langkah ${_currentPage + 1} dari ${_questions.length}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: (_currentPage + 1) / _questions.length,
                          backgroundColor: Colors.white30,
                          valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                          minHeight: 8,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Questions
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemCount: _questions.length,
              itemBuilder: (context, index) {
                final question = _questions[index];
                return _buildQuestionPage(question);
              },
            ),
          ),

          // Navigation Buttons
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  if (_currentPage > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _previousPage,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: const BorderSide(color: Color(0xFF4CAF50)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Kembali',
                          style: TextStyle(
                            color: Color(0xFF4CAF50),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  if (_currentPage > 0) const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: _canProceed() ? _nextPage : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4CAF50),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                        disabledBackgroundColor: Colors.grey.shade300,
                      ),
                      child: Text(
                        _currentPage < _questions.length - 1 ? 'Lanjut' : 'Selesai',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionPage(OnboardingQuestion question) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Question Text
          Text(
            question.questionText,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          if (question.helpText != null) ...[
            const SizedBox(height: 8),
            Text(
              question.helpText!,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),
          ],
          const SizedBox(height: 24),

          // Options
          if (question.questionType == QuestionType.singleChoice)
            _buildSingleChoiceOptions(question),
        ],
      ),
    );
  }

  Widget _buildSingleChoiceOptions(OnboardingQuestion question) {
    final currentResponse = _responses[question.id];

    return Column(
      children: [
        ...question.options.map((option) {
          final isSelected = currentResponse?.value == option.value;

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () {
                setState(() {
                  _responses[question.id] = OnboardingResponse(
                    questionId: question.id,
                    value: option.value,
                  );
                });
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF4CAF50).withOpacity(0.1) : Colors.white,
                  border: Border.all(
                    color: isSelected ? const Color(0xFF4CAF50) : Colors.grey.shade300,
                    width: isSelected ? 2 : 1,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    if (option.icon != null) ...[
                      Text(
                        option.icon!,
                        style: const TextStyle(fontSize: 32),
                      ),
                      const SizedBox(width: 16),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            option.label,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isSelected ? const Color(0xFF4CAF50) : Colors.black87,
                            ),
                          ),
                          if (option.description != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              option.description!,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (isSelected)
                      const Icon(
                        Icons.check_circle,
                        color: Color(0xFF4CAF50),
                        size: 28,
                      ),
                  ],
                ),
              ),
            ),
          );
        }),

        // Sub-options for selected option
        if (currentResponse != null && 
            question.options.any((o) => o.value == currentResponse.value && o.subOptions != null)) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF4CAF50).withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pilih sub-kategori:',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
                ),
                const SizedBox(height: 12),
                ...question.options
                    .firstWhere((o) => o.value == currentResponse.value)
                    .subOptions!
                    .map((subOption) {
                  final isSubSelected = currentResponse.subValue == subOption.value;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _responses[question.id] = OnboardingResponse(
                            questionId: question.id,
                            value: currentResponse.value,
                            subValue: subOption.value,
                          );
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isSubSelected ? const Color(0xFF4CAF50) : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSubSelected 
                                ? const Color(0xFF4CAF50) 
                                : Colors.grey.shade300,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                subOption.label,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: isSubSelected ? FontWeight.w600 : FontWeight.normal,
                                  color: isSubSelected ? Colors.white : Colors.black87,
                                ),
                              ),
                            ),
                            if (isSubSelected)
                              const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 20,
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
