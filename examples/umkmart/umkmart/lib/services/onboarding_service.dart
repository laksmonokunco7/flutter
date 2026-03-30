import '../models/onboarding_question.dart';

class OnboardingService {
  // Data pertanyaan screening
  static List<OnboardingQuestion> getQuestions() {
    return [
      // Q1: Kategori Usaha
      OnboardingQuestion(
        id: 1,
        order: 1,
        questionText: 'Kategori usaha Anda?',
        questionType: QuestionType.singleChoice,
        scoringWeight: 10,
        helpText: 'Pilih kategori yang paling sesuai dengan bisnis Anda',
        options: [
          QuestionOption(
            value: 'kuliner',
            label: 'Kuliner (Makanan & Minuman)',
            icon: '🍜',
            score: 1,
            subOptions: [
              QuestionOption(value: 'kuliner_rumahan', label: 'Kuliner Rumahan', score: 1),
              QuestionOption(value: 'warung', label: 'Warung/Kaki Lima', score: 2),
              QuestionOption(value: 'restoran', label: 'Restoran/Kafe', score: 5),
              QuestionOption(value: 'bakery', label: 'Toko Roti/Bakery/Pastry', score: 5),
              QuestionOption(value: 'catering', label: 'Catering', score: 5),
              QuestionOption(value: 'frozen_food', label: 'Frozen Food', score: 3),
              QuestionOption(value: 'minuman', label: 'Minuman/Coffee Shop', score: 4),
            ],
          ),
          QuestionOption(
            value: 'jasa',
            label: 'Jasa & Layanan',
            icon: '🔧',
            score: 1,
            subOptions: [
              QuestionOption(value: 'jasa_cleaning', label: 'Cleaning Service', score: 2),
              QuestionOption(value: 'jasa_laundry', label: 'Laundry', score: 3),
              QuestionOption(value: 'jasa_event', label: 'Event Organizer', score: 5),
              QuestionOption(value: 'jasa_fotografi', label: 'Fotografi/Videografi', score: 4),
              QuestionOption(value: 'jasa_desain', label: 'Desain Grafis', score: 3),
              QuestionOption(value: 'jasa_reparasi', label: 'Reparasi/Service', score: 3),
              QuestionOption(value: 'jasa_lainnya', label: 'Jasa Lainnya', score: 2),
            ],
          ),
        ],
      ),

      // Q2: Skala Bisnis
      OnboardingQuestion(
        id: 2,
        order: 2,
        questionText: 'Skala bisnis Anda saat ini?',
        questionType: QuestionType.singleChoice,
        scoringWeight: 20,
        helpText: 'Pilih skala yang paling mendekati kondisi usaha Anda',
        options: [
          QuestionOption(
            value: 'home_based',
            label: 'Usaha Rumahan',
            description: 'Produksi di rumah, dijual online/offline',
            icon: '🏠',
            score: 1,
          ),
          QuestionOption(
            value: 'kiosk',
            label: 'Kios/Stand',
            description: 'Punya tempat kecil di pasar/mall',
            icon: '🏪',
            score: 3,
          ),
          QuestionOption(
            value: 'store',
            label: 'Toko',
            description: 'Toko permanen dengan karyawan',
            icon: '🏬',
            score: 5,
          ),
          QuestionOption(
            value: 'warehouse',
            label: 'Gudang/Pabrik Kecil',
            description: 'Produksi skala menengah',
            icon: '🏭',
            score: 7,
          ),
          QuestionOption(
            value: 'factory',
            label: 'Pabrik',
            description: 'Produksi skala besar',
            icon: '🏗️',
            score: 10,
          ),
        ],
      ),

      // Q3: Omzet Bulanan
      OnboardingQuestion(
        id: 3,
        order: 3,
        questionText: 'Estimasi omzet penjualan per bulan?',
        questionType: QuestionType.singleChoice,
        scoringWeight: 25,
        helpText: 'Berdasarkan rata-rata 3 bulan terakhir',
        options: [
          QuestionOption(value: 'under_5m', label: 'Di bawah Rp 5 juta', score: 1),
          QuestionOption(value: '5m_20m', label: 'Rp 5 juta - Rp 20 juta', score: 3),
          QuestionOption(value: '20m_50m', label: 'Rp 20 juta - Rp 50 juta', score: 5),
          QuestionOption(value: '50m_100m', label: 'Rp 50 juta - Rp 100 juta', score: 7),
          QuestionOption(value: 'over_100m', label: 'Di atas Rp 100 juta', score: 10),
        ],
      ),

      // Q4: Jumlah Produk
      OnboardingQuestion(
        id: 4,
        order: 4,
        questionText: 'Berapa jumlah produk yang akan Anda jual?',
        questionType: QuestionType.singleChoice,
        scoringWeight: 15,
        helpText: 'Estimasi total produk/varian yang akan didaftarkan',
        options: [
          QuestionOption(value: '1_10', label: '1 - 10 produk', score: 1),
          QuestionOption(value: '11_30', label: '11 - 30 produk', score: 2),
          QuestionOption(value: '31_50', label: '31 - 50 produk', score: 3),
          QuestionOption(value: '51_100', label: '51 - 100 produk', score: 5),
          QuestionOption(value: 'over_100', label: 'Lebih dari 100 produk', score: 8),
        ],
      ),

      // Q5: Toko Fisik
      OnboardingQuestion(
        id: 5,
        order: 5,
        questionText: 'Apakah Anda memiliki toko fisik?',
        questionType: QuestionType.singleChoice,
        scoringWeight: 10,
        options: [
          QuestionOption(value: 'no', label: 'Tidak, hanya online', score: 1),
          QuestionOption(value: 'sometimes', label: 'Kadang buka stand/bazar', score: 2),
          QuestionOption(value: 'yes', label: 'Ya, punya toko fisik permanen', score: 5),
        ],
      ),

      // Q6: Lama Usaha
      OnboardingQuestion(
        id: 6,
        order: 6,
        questionText: 'Sudah berapa lama usaha Anda berjalan?',
        questionType: QuestionType.singleChoice,
        scoringWeight: 5,
        options: [
          QuestionOption(value: 'under_1year', label: 'Kurang dari 1 tahun (Baru mulai)', score: 1),
          QuestionOption(value: '1_3years', label: '1 - 3 tahun', score: 3),
          QuestionOption(value: '3_5years', label: '3 - 5 tahun', score: 5),
          QuestionOption(value: 'over_5years', label: 'Lebih dari 5 tahun', score: 7),
        ],
      ),

      // Q7: Kapasitas Harian
      OnboardingQuestion(
        id: 7,
        order: 7,
        questionText: 'Berapa pesanan yang bisa Anda tangani per hari?',
        questionType: QuestionType.singleChoice,
        scoringWeight: 12,
        helpText: 'Kapasitas maksimal produksi/pengiriman per hari',
        options: [
          QuestionOption(value: '1_10', label: '1 - 10 pesanan/hari', score: 1),
          QuestionOption(value: '11_30', label: '11 - 30 pesanan/hari', score: 3),
          QuestionOption(value: '31_100', label: '31 - 100 pesanan/hari', score: 5),
          QuestionOption(value: 'over_100', label: 'Lebih dari 100 pesanan/hari', score: 10),
        ],
      ),
    ];
  }

  // Data subscription plans
  static List<SubscriptionPlan> getSubscriptionPlans() {
    return [
      // KULINER PLANS
      SubscriptionPlan(
        id: 'kuliner_basic',
        name: 'Basic',
        category: 'kuliner',
        tier: 'basic',
        priceMonthly: 20000,
        priceYearly: 200000,
        maxProducts: 20,
        maxPhotosPerProduct: 3,
        maxMonthlyOrders: 100,
        features: [
          'Maksimal 20 menu/produk',
          '3 foto per produk',
          'Chat dengan pelanggan',
          'Notifikasi pesanan',
          'Komisi platform 10%',
        ],
      ),
      SubscriptionPlan(
        id: 'kuliner_standard',
        name: 'Standard',
        category: 'kuliner',
        tier: 'standard',
        priceMonthly: 50000,
        priceYearly: 500000,
        maxProducts: 50,
        maxPhotosPerProduct: 5,
        maxMonthlyOrders: 300,
        features: [
          'Maksimal 50 menu/produk',
          '5 foto per produk',
          'Analytics dashboard',
          'Promo/diskon tools',
          'Laporan penjualan',
          'Komisi platform 8%',
        ],
      ),
      SubscriptionPlan(
        id: 'kuliner_pro',
        name: 'Pro',
        category: 'kuliner',
        tier: 'pro',
        priceMonthly: 100000,
        priceYearly: 1000000,
        maxProducts: 100,
        maxPhotosPerProduct: 10,
        maxMonthlyOrders: null,
        features: [
          'Maksimal 100 menu/produk',
          '10 foto per produk',
          'Pre-order system',
          'Inventory real-time',
          'Schedule delivery',
          'Priority support',
          'Badge "Verified Store"',
          'Komisi platform 5%',
        ],
      ),
      SubscriptionPlan(
        id: 'kuliner_premium',
        name: 'Premium',
        category: 'kuliner',
        tier: 'premium',
        priceMonthly: 200000,
        priceYearly: 2000000,
        maxProducts: null,
        maxPhotosPerProduct: 20,
        maxMonthlyOrders: null,
        features: [
          'Unlimited menu/produk',
          'Unlimited foto per produk',
          'Multi-cabang support',
          'API integration',
          'Custom domain',
          'Dedicated account manager',
          'Advanced analytics',
          'Komisi platform 3%',
        ],
      ),

      // JASA PLANS
      SubscriptionPlan(
        id: 'jasa_basic',
        name: 'Basic',
        category: 'jasa',
        tier: 'basic',
        priceMonthly: 25000,
        priceYearly: 250000,
        maxProducts: 15,
        maxPhotosPerProduct: 5,
        maxMonthlyOrders: 50,
        features: [
          'Maksimal 15 layanan',
          '5 foto per layanan',
          'Booking system dasar',
          'Chat dengan klien',
          'Komisi platform 10%',
        ],
      ),
      SubscriptionPlan(
        id: 'jasa_standard',
        name: 'Standard',
        category: 'jasa',
        tier: 'standard',
        priceMonthly: 60000,
        priceYearly: 600000,
        maxProducts: 40,
        maxPhotosPerProduct: 10,
        maxMonthlyOrders: 150,
        features: [
          'Maksimal 40 layanan',
          '10 foto per layanan',
          'Portfolio showcase',
          'Booking calendar',
          'Review & rating',
          'Komisi platform 8%',
        ],
      ),
      SubscriptionPlan(
        id: 'jasa_pro',
        name: 'Pro',
        category: 'jasa',
        tier: 'pro',
        priceMonthly: 120000,
        priceYearly: 1200000,
        maxProducts: null,
        maxPhotosPerProduct: 20,
        maxMonthlyOrders: null,
        features: [
          'Unlimited layanan',
          '20 foto per layanan',
          'Advanced booking system',
          'Team management',
          'Video portfolio',
          'Priority listing',
          'Komisi platform 5%',
        ],
      ),
      SubscriptionPlan(
        id: 'jasa_premium',
        name: 'Premium',
        category: 'jasa',
        tier: 'premium',
        priceMonthly: 250000,
        priceYearly: 2500000,
        maxProducts: null,
        maxPhotosPerProduct: null,
        maxMonthlyOrders: null,
        features: [
          'Unlimited semua fitur',
          'Unlimited foto & video',
          'Custom booking flow',
          'Multi-staff scheduling',
          'API integration',
          'White-label solution',
          'Dedicated support',
          'Komisi platform 3%',
        ],
      ),
    ];
  }

  // Calculate score dari responses
  static int calculateScore(List<OnboardingResponse> responses) {
    final questions = getQuestions();
    int totalScore = 0;
    int maxPossibleScore = 0;

    for (var response in responses) {
      final question = questions.firstWhere((q) => q.id == response.questionId);
      final option = question.options.firstWhere((o) => o.value == response.value);

      int optionScore = option.score;

      // Check sub-option score if exists
      if (response.subValue != null && option.subOptions != null) {
        final subOption = option.subOptions!
            .firstWhere((so) => so.value == response.subValue, orElse: () => option);
        optionScore = subOption.score;
      }

      totalScore += optionScore * question.scoringWeight;
      maxPossibleScore += 10 * question.scoringWeight;
    }

    // Return percentage score (0-100)
    return maxPossibleScore > 0 ? ((totalScore / maxPossibleScore) * 100).round() : 0;
  }

  // Recommend plan based on responses
  static OnboardingRecommendation recommendPlan(List<OnboardingResponse> responses) {
    int score = calculateScore(responses);
    final plans = getSubscriptionPlans();

    // Determine business category from responses
    String businessCategory = _determineBusinessCategory(score);

    // Get main category from first question
    final categoryResponse = responses.firstWhere((r) => r.questionId == 1);
    final mainCategory = categoryResponse.value;
    final subCategory = categoryResponse.subValue;

    // Special handling for specific sub-categories
    if (subCategory == 'restoran' || subCategory == 'catering') {
      final plan = plans.firstWhere((p) => p.id == 'kuliner_pro');
      return OnboardingRecommendation(
        score: score,
        businessCategory: businessCategory,
        recommendedPlan: plan,
        reason: 'Bisnis dengan skala menengah-besar butuh fitur inventory real-time, pre-order system, dan schedule delivery untuk kelancaran operasional',
        alternativePlans: plans
            .where((p) => p.category == 'kuliner' && p.id != 'kuliner_pro')
            .toList(),
      );
    }

    if (subCategory == 'jasa_event' || subCategory == 'jasa_fotografi') {
      final plan = plans.firstWhere((p) => p.id == 'jasa_pro');
      return OnboardingRecommendation(
        score: score,
        businessCategory: businessCategory,
        recommendedPlan: plan,
        reason: 'Jasa profesional membutuhkan portfolio showcase yang maksimal dengan unlimited layanan dan video support',
        alternativePlans: plans
            .where((p) => p.category == 'jasa' && p.id != 'jasa_pro')
            .toList(),
      );
    }

    // General recommendation based on category and tier
    String planCategory = mainCategory; // kuliner atau jasa

    String planTier;
    if (businessCategory == 'micro') {
      planTier = 'basic';
    } else if (businessCategory == 'small') {
      planTier = 'standard';
    } else if (businessCategory == 'medium') {
      planTier = 'pro';
    } else {
      planTier = 'premium';
    }

    final recommendedPlan = plans.firstWhere(
      (p) => p.category == planCategory && p.tier == planTier,
      orElse: () => plans.firstWhere((p) => p.category == planCategory && p.tier == 'basic'),
    );

    final alternativePlans = plans
        .where((p) => p.category == planCategory && p.id != recommendedPlan.id)
        .take(3)
        .toList();

    String reason = _generateReason(responses, businessCategory);

    return OnboardingRecommendation(
      score: score,
      businessCategory: businessCategory,
      recommendedPlan: recommendedPlan,
      reason: reason,
      alternativePlans: alternativePlans,
    );
  }

  static String _determineBusinessCategory(int score) {
    if (score < 30) {
      return 'micro';
    } else if (score < 50) {
      return 'small';
    } else if (score < 75) {
      return 'medium';
    } else {
      return 'large';
    }
  }

  static String _generateReason(List<OnboardingResponse> responses, String category) {
    final reasons = <String>[];

    // Check revenue
    final revenueResponse = responses.firstWhere((r) => r.questionId == 3, orElse: () => 
        OnboardingResponse(questionId: 3, value: 'under_5m'));
    if (revenueResponse.value == 'over_100m' || revenueResponse.value == '50m_100m') {
      reasons.add('Omzet tinggi membutuhkan fitur analytics dan management lengkap');
    }

    // Check products
    final productsResponse = responses.firstWhere((r) => r.questionId == 4, orElse: () =>
        OnboardingResponse(questionId: 4, value: '1_10'));
    if (productsResponse.value == 'over_100' || productsResponse.value == '51_100') {
      reasons.add('Banyak produk butuh limit yang lebih besar');
    }

    // Check capacity
    final capacityResponse = responses.firstWhere((r) => r.questionId == 7, orElse: () =>
        OnboardingResponse(questionId: 7, value: '1_10'));
    if (capacityResponse.value == 'over_100' || capacityResponse.value == '31_100') {
      reasons.add('Kapasitas besar perlu order management advanced');
    }

    if (category == 'micro') {
      reasons.add('Paket hemat untuk UMKM pemula');
    }

    return reasons.isEmpty 
        ? 'Paket yang sesuai dengan skala bisnis Anda' 
        : reasons.join('. ');
  }
}
