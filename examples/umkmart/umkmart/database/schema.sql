-- =============================================
-- UMKMART Database Schema - PostgreSQL
-- Created: 2026-03-12
-- Description: Complete database schema for UMKM Marketplace
-- Focus: Kuliner & Jasa categories
-- Total Tables: 32
-- =============================================

-- =============================================
-- ENUM TYPES
-- =============================================

CREATE TYPE user_role AS ENUM ('buyer', 'seller', 'admin');
CREATE TYPE order_status AS ENUM ('pending', 'paid', 'processing', 'shipped', 'completed', 'cancelled');
CREATE TYPE payment_status AS ENUM ('unpaid', 'paid', 'failed', 'refunded');
CREATE TYPE payment_method_type AS ENUM ('bank_transfer', 'ewallet', 'cod', 'qris', 'credit_card');
CREATE TYPE payment_method_enum AS ENUM ('transfer_bank', 'ewallet', 'cod', 'qris', 'credit_card');
CREATE TYPE payment_status_enum AS ENUM ('pending', 'success', 'failed', 'expired', 'cancelled');
CREATE TYPE settlement_status AS ENUM ('pending', 'processing', 'completed', 'failed');
CREATE TYPE transaction_type AS ENUM ('payment_received', 'settlement_payout', 'refund', 'platform_fee', 'shipping_fee');
CREATE TYPE subscription_category AS ENUM ('kuliner', 'jasa');
CREATE TYPE subscription_tier AS ENUM ('basic', 'standard', 'pro', 'premium');
CREATE TYPE subscription_status AS ENUM ('active', 'expired', 'cancelled', 'suspended');
CREATE TYPE subscription_payment_status AS ENUM ('pending', 'paid', 'failed');
CREATE TYPE question_type AS ENUM ('single_choice', 'multiple_choice', 'text', 'number', 'range');
CREATE TYPE business_scale AS ENUM ('home_based', 'kiosk', 'store', 'warehouse', 'factory');
CREATE TYPE monthly_revenue_range AS ENUM ('under_5m', '5m_20m', '20m_50m', '50m_100m', 'over_100m');
CREATE TYPE business_duration AS ENUM ('under_1year', '1_3years', '3_5years', 'over_5years');
CREATE TYPE target_market AS ENUM ('local', 'regional', 'national');
CREATE TYPE production_type AS ENUM ('ready_stock', 'pre_order', 'custom_order', 'mixed');
CREATE TYPE business_category AS ENUM ('micro', 'small', 'medium', 'large');
CREATE TYPE verification_type AS ENUM ('business_license', 'tax_id', 'bank_statement', 'certificate', 'store_photo');
CREATE TYPE verification_status AS ENUM ('pending', 'approved', 'rejected');
CREATE TYPE notification_type AS ENUM ('order', 'promo', 'system', 'chat', 'subscription', 'payment', 'review');
CREATE TYPE banner_target_type AS ENUM ('all', 'category', 'store', 'product');
CREATE TYPE address_label AS ENUM ('home', 'office', 'other');

-- =============================================
-- 1. USERS & AUTHENTICATION
-- =============================================

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    profile_image VARCHAR(500),
    role user_role DEFAULT 'buyer',
    email_verified_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);

-- =============================================
-- 2. STORES & SELLER MANAGEMENT
-- =============================================

CREATE TABLE stores (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    store_name VARCHAR(255) NOT NULL,
    description TEXT,
    logo VARCHAR(10) DEFAULT '🏪',
    address TEXT,
    latitude DECIMAL(10, 8),
    longitude DECIMAL(11, 8),
    phone VARCHAR(20),
    email VARCHAR(255),
    is_open BOOLEAN DEFAULT TRUE,
    auto_reply BOOLEAN DEFAULT FALSE,
    rating DECIMAL(3, 2) DEFAULT 0.00,
    total_reviews INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_stores_user_id ON stores(user_id);
CREATE INDEX idx_stores_store_name ON stores(store_name);
CREATE INDEX idx_stores_rating ON stores(rating);
CREATE INDEX idx_stores_location ON stores(latitude, longitude);

COMMENT ON TABLE stores IS 'Store information for sellers';

CREATE TABLE operational_hours (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    store_id UUID NOT NULL REFERENCES stores(id) ON DELETE CASCADE,
    day_of_week SMALLINT NOT NULL CHECK (day_of_week BETWEEN 0 AND 6),
    open_time TIME,
    close_time TIME,
    is_open BOOLEAN DEFAULT TRUE
);

CREATE INDEX idx_operational_hours_store_day ON operational_hours(store_id, day_of_week);

COMMENT ON COLUMN operational_hours.day_of_week IS '0=Sunday, 1=Monday, ..., 6=Saturday';

CREATE TABLE store_bank_accounts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    store_id UUID NOT NULL REFERENCES stores(id) ON DELETE CASCADE,
    bank_name VARCHAR(100) NOT NULL,
    account_number VARCHAR(50) NOT NULL,
    account_holder_name VARCHAR(255) NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE,
    is_primary BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_store_bank_accounts_store_id ON store_bank_accounts(store_id);
CREATE INDEX idx_store_bank_accounts_is_primary ON store_bank_accounts(is_primary);

-- =============================================
-- 3. CATEGORIES & PRODUCTS
-- =============================================

CREATE TABLE categories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL,
    icon VARCHAR(10),
    parent_id UUID REFERENCES categories(id) ON DELETE SET NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_categories_parent_id ON categories(parent_id);

COMMENT ON COLUMN categories.parent_id IS 'For sub-categories';

CREATE TABLE products (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    store_id UUID NOT NULL REFERENCES stores(id) ON DELETE CASCADE,
    category_id UUID NOT NULL REFERENCES categories(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(15, 2) NOT NULL,
    stock INT DEFAULT 0,
    image_url VARCHAR(500),
    rating DECIMAL(3, 2) DEFAULT 0.00,
    total_reviews INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_products_store_id ON products(store_id);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_products_is_active ON products(is_active);
CREATE INDEX idx_products_rating ON products(rating);
CREATE INDEX idx_products_price ON products(price);

CREATE TABLE product_images (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    image_url VARCHAR(500) NOT NULL,
    is_primary BOOLEAN DEFAULT FALSE,
    display_order INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_product_images_product_id ON product_images(product_id);
CREATE INDEX idx_product_images_display_order ON product_images(display_order);

-- =============================================
-- 4. SHOPPING CART
-- =============================================

CREATE TABLE carts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    quantity INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_user_product UNIQUE (user_id, product_id)
);

CREATE INDEX idx_carts_user_id ON carts(user_id);

-- =============================================
-- 5. ORDERS & TRANSACTIONS
-- =============================================

CREATE TABLE orders (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    order_number VARCHAR(50) UNIQUE NOT NULL,
    total_amount DECIMAL(15, 2) NOT NULL,
    status order_status DEFAULT 'pending',
    payment_method VARCHAR(50),
    payment_status payment_status DEFAULT 'unpaid',
    shipping_address TEXT,
    shipping_cost DECIMAL(10, 2) DEFAULT 0.00,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_orders_order_number ON orders(order_number);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_orders_payment_status ON orders(payment_status);
CREATE INDEX idx_orders_created_at ON orders(created_at);

CREATE TABLE order_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    product_id UUID NOT NULL REFERENCES products(id),
    store_id UUID NOT NULL REFERENCES stores(id),
    quantity INT NOT NULL,
    price DECIMAL(15, 2) NOT NULL,
    subtotal DECIMAL(15, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_order_items_store_id ON order_items(store_id);

-- =============================================
-- 6. PAYMENT SYSTEM
-- =============================================

CREATE TABLE payment_methods (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    type payment_method_type NOT NULL,
    provider VARCHAR(100),
    icon_url VARCHAR(500),
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    admin_fee DECIMAL(10, 2) DEFAULT 0.00,
    display_order INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_payment_methods_code ON payment_methods(code);
CREATE INDEX idx_payment_methods_type ON payment_methods(type);
CREATE INDEX idx_payment_methods_is_active ON payment_methods(is_active);

CREATE TABLE payments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    payment_number VARCHAR(50) UNIQUE NOT NULL,
    amount DECIMAL(15, 2) NOT NULL,
    payment_method payment_method_enum NOT NULL,
    payment_provider VARCHAR(100),
    status payment_status_enum DEFAULT 'pending',
    payment_proof_url VARCHAR(500),
    payment_date TIMESTAMP NULL,
    expired_at TIMESTAMP NULL,
    transaction_id VARCHAR(255),
    response_data JSONB,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_payments_order_id ON payments(order_id);
CREATE INDEX idx_payments_payment_number ON payments(payment_number);
CREATE INDEX idx_payments_status ON payments(status);
CREATE INDEX idx_payments_payment_date ON payments(payment_date);

-- =============================================
-- 7. SETTLEMENT & WALLET SYSTEM (ESCROW)
-- =============================================

CREATE TABLE platform_wallets (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    store_id UUID NOT NULL REFERENCES stores(id) ON DELETE CASCADE,
    balance DECIMAL(15, 2) DEFAULT 0.00,
    on_hold_balance DECIMAL(15, 2) DEFAULT 0.00,
    available_balance DECIMAL(15, 2) DEFAULT 0.00,
    total_withdrawn DECIMAL(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_store_wallet UNIQUE (store_id)
);

CREATE INDEX idx_platform_wallets_available_balance ON platform_wallets(available_balance);

COMMENT ON COLUMN platform_wallets.on_hold_balance IS 'Uang dari order yang belum completed';
COMMENT ON COLUMN platform_wallets.available_balance IS 'Bisa ditarik';

CREATE TABLE settlements (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    store_id UUID NOT NULL REFERENCES stores(id) ON DELETE CASCADE,
    settlement_number VARCHAR(50) UNIQUE NOT NULL,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    total_amount DECIMAL(15, 2) NOT NULL,
    platform_fee_percent DECIMAL(5, 2) NOT NULL,
    platform_fee_amount DECIMAL(15, 2) NOT NULL,
    net_amount DECIMAL(15, 2) NOT NULL,
    status settlement_status DEFAULT 'pending',
    bank_account_id UUID REFERENCES store_bank_accounts(id),
    paid_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_settlements_store_id ON settlements(store_id);
CREATE INDEX idx_settlements_settlement_number ON settlements(settlement_number);
CREATE INDEX idx_settlements_status ON settlements(status);
CREATE INDEX idx_settlements_period ON settlements(period_start, period_end);

CREATE TABLE settlement_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    settlement_id UUID NOT NULL REFERENCES settlements(id) ON DELETE CASCADE,
    order_id UUID NOT NULL REFERENCES orders(id),
    payment_id UUID NOT NULL REFERENCES payments(id),
    order_amount DECIMAL(15, 2) NOT NULL,
    platform_fee DECIMAL(15, 2) NOT NULL,
    net_amount DECIMAL(15, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_settlement_items_settlement_id ON settlement_items(settlement_id);
CREATE INDEX idx_settlement_items_order_id ON settlement_items(order_id);

CREATE TABLE transactions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id),
    store_id UUID REFERENCES stores(id),
    order_id UUID REFERENCES orders(id),
    payment_id UUID REFERENCES payments(id),
    settlement_id UUID REFERENCES settlements(id),
    type transaction_type NOT NULL,
    amount DECIMAL(15, 2) NOT NULL,
    balance_before DECIMAL(15, 2),
    balance_after DECIMAL(15, 2),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_transactions_user_id ON transactions(user_id);
CREATE INDEX idx_transactions_store_id ON transactions(store_id);
CREATE INDEX idx_transactions_type ON transactions(type);
CREATE INDEX idx_transactions_created_at ON transactions(created_at);

-- =============================================
-- 8. SUBSCRIPTION SYSTEM
-- =============================================

CREATE TABLE subscription_plans (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL,
    category subscription_category NOT NULL,
    tier subscription_tier NOT NULL,
    price_monthly DECIMAL(10, 2) NOT NULL,
    price_yearly DECIMAL(10, 2) NOT NULL,
    max_products INT NULL,
    max_photos_per_product INT NOT NULL,
    max_monthly_orders INT NULL,
    commission_percent DECIMAL(5, 2) NOT NULL,
    features JSONB NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_category_tier UNIQUE (category, tier)
);

CREATE INDEX idx_subscription_plans_category ON subscription_plans(category);
CREATE INDEX idx_subscription_plans_tier ON subscription_plans(tier);
CREATE INDEX idx_subscription_plans_is_active ON subscription_plans(is_active);

COMMENT ON COLUMN subscription_plans.max_products IS 'NULL = unlimited';
COMMENT ON COLUMN subscription_plans.max_monthly_orders IS 'NULL = unlimited';

CREATE TABLE store_subscriptions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    store_id UUID NOT NULL REFERENCES stores(id) ON DELETE CASCADE,
    subscription_plan_id UUID NOT NULL REFERENCES subscription_plans(id),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status subscription_status DEFAULT 'active',
    auto_renew BOOLEAN DEFAULT TRUE,
    payment_method VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_store_subscriptions_store_id ON store_subscriptions(store_id);
CREATE INDEX idx_store_subscriptions_plan_id ON store_subscriptions(subscription_plan_id);
CREATE INDEX idx_store_subscriptions_status ON store_subscriptions(status);
CREATE INDEX idx_store_subscriptions_dates ON store_subscriptions(start_date, end_date);

CREATE TABLE subscription_payments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    store_subscription_id UUID NOT NULL REFERENCES store_subscriptions(id) ON DELETE CASCADE,
    payment_id UUID REFERENCES payments(id),
    amount DECIMAL(10, 2) NOT NULL,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    status subscription_payment_status DEFAULT 'pending',
    paid_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_subscription_payments_subscription_id ON subscription_payments(store_subscription_id);
CREATE INDEX idx_subscription_payments_status ON subscription_payments(status);
CREATE INDEX idx_subscription_payments_period ON subscription_payments(period_start, period_end);

-- =============================================
-- 9. ONBOARDING & PROFILING
-- =============================================

CREATE TABLE onboarding_questions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    question_text TEXT NOT NULL,
    question_type question_type NOT NULL,
    options JSONB,
    category VARCHAR(50),
    is_required BOOLEAN DEFAULT TRUE,
    display_order INT NOT NULL,
    scoring_weight INT DEFAULT 1,
    help_text TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_onboarding_questions_display_order ON onboarding_questions(display_order);
CREATE INDEX idx_onboarding_questions_is_active ON onboarding_questions(is_active);

CREATE TABLE store_onboarding_responses (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    store_id UUID NOT NULL REFERENCES stores(id) ON DELETE CASCADE,
    question_id UUID NOT NULL REFERENCES onboarding_questions(id),
    response_value TEXT,
    response_data JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_store_onboarding_responses_store_id ON store_onboarding_responses(store_id);
CREATE INDEX idx_store_onboarding_responses_question_id ON store_onboarding_responses(question_id);

CREATE TABLE store_profiles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    store_id UUID NOT NULL REFERENCES stores(id) ON DELETE CASCADE,
    business_scale business_scale,
    monthly_revenue_range monthly_revenue_range,
    estimated_products_count INT,
    has_physical_store BOOLEAN DEFAULT FALSE,
    physical_store_address TEXT,
    business_duration business_duration,
    employee_count INT,
    has_business_license BOOLEAN DEFAULT FALSE,
    business_license_number VARCHAR(100),
    has_npwp BOOLEAN DEFAULT FALSE,
    npwp_number VARCHAR(50),
    primary_target_market target_market,
    average_order_value DECIMAL(15, 2),
    daily_capacity INT,
    production_type production_type,
    delivery_methods JSONB,
    certifications JSONB,
    social_media_links JSONB,
    onboarding_score INT,
    business_category business_category,
    recommended_plan_id UUID REFERENCES subscription_plans(id),
    completed_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_store_profile UNIQUE (store_id)
);

CREATE INDEX idx_store_profiles_business_scale ON store_profiles(business_scale);
CREATE INDEX idx_store_profiles_business_category ON store_profiles(business_category);

CREATE TABLE business_verifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    store_id UUID NOT NULL REFERENCES stores(id) ON DELETE CASCADE,
    verification_type verification_type NOT NULL,
    document_url VARCHAR(500),
    verified_business_scale business_category,
    verified_monthly_revenue DECIMAL(15, 2),
    verified_by UUID REFERENCES users(id),
    status verification_status DEFAULT 'pending',
    rejection_reason TEXT,
    notes TEXT,
    verified_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_business_verifications_store_id ON business_verifications(store_id);
CREATE INDEX idx_business_verifications_status ON business_verifications(status);
CREATE INDEX idx_business_verifications_verification_type ON business_verifications(verification_type);

COMMENT ON COLUMN business_verifications.verified_by IS 'Admin user ID';

-- =============================================
-- 10. REVIEWS & RATINGS
-- =============================================

CREATE TABLE reviews (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    product_id UUID REFERENCES products(id) ON DELETE CASCADE,
    store_id UUID REFERENCES stores(id) ON DELETE CASCADE,
    order_id UUID REFERENCES orders(id),
    rating SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    images JSONB,
    is_verified_purchase BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_reviews_user_id ON reviews(user_id);
CREATE INDEX idx_reviews_product_id ON reviews(product_id);
CREATE INDEX idx_reviews_store_id ON reviews(store_id);
CREATE INDEX idx_reviews_rating ON reviews(rating);
CREATE INDEX idx_reviews_created_at ON reviews(created_at);

-- =============================================
-- 11. FAVORITES
-- =============================================

CREATE TABLE favorites (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_user_product_favorite UNIQUE (user_id, product_id)
);

CREATE INDEX idx_favorites_user_id ON favorites(user_id);
CREATE INDEX idx_favorites_product_id ON favorites(product_id);

-- =============================================
-- 12. KOMUNITAS (MARKETPLACE HUB)
-- =============================================

CREATE TABLE komunitas (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    image VARCHAR(10),
    address TEXT,
    latitude DECIMAL(10, 8),
    longitude DECIMAL(11, 8),
    is_open BOOLEAN DEFAULT TRUE,
    rating DECIMAL(3, 2) DEFAULT 0.00,
    total_members INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_komunitas_name ON komunitas(name);
CREATE INDEX idx_komunitas_rating ON komunitas(rating);
CREATE INDEX idx_komunitas_location ON komunitas(latitude, longitude);

CREATE TABLE komunitas_stores (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    komunitas_id UUID NOT NULL REFERENCES komunitas(id) ON DELETE CASCADE,
    store_id UUID NOT NULL REFERENCES stores(id) ON DELETE CASCADE,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_komunitas_store UNIQUE (komunitas_id, store_id)
);

CREATE INDEX idx_komunitas_stores_komunitas_id ON komunitas_stores(komunitas_id);
CREATE INDEX idx_komunitas_stores_store_id ON komunitas_stores(store_id);

CREATE TABLE komunitas_categories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    komunitas_id UUID NOT NULL REFERENCES komunitas(id) ON DELETE CASCADE,
    category_id UUID NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
    CONSTRAINT unique_komunitas_category UNIQUE (komunitas_id, category_id)
);

CREATE INDEX idx_komunitas_categories_komunitas_id ON komunitas_categories(komunitas_id);
CREATE INDEX idx_komunitas_categories_category_id ON komunitas_categories(category_id);

-- =============================================
-- 13. NOTIFICATIONS
-- =============================================

CREATE TABLE notifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    type notification_type NOT NULL,
    is_read BOOLEAN DEFAULT FALSE,
    data JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_notifications_user_id ON notifications(user_id);
CREATE INDEX idx_notifications_is_read ON notifications(is_read);
CREATE INDEX idx_notifications_type ON notifications(type);
CREATE INDEX idx_notifications_created_at ON notifications(created_at);

-- =============================================
-- 14. BANNERS & PROMOTIONS
-- =============================================

CREATE TABLE banners (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title VARCHAR(255) NOT NULL,
    subtitle VARCHAR(255),
    image_url VARCHAR(500),
    link_url VARCHAR(500),
    target_type banner_target_type DEFAULT 'all',
    target_id UUID NULL,
    is_active BOOLEAN DEFAULT TRUE,
    start_date DATE,
    end_date DATE,
    display_order INT DEFAULT 0,
    total_clicks INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_banners_is_active ON banners(is_active);
CREATE INDEX idx_banners_dates ON banners(start_date, end_date);
CREATE INDEX idx_banners_display_order ON banners(display_order);

-- =============================================
-- 15. USER ADDRESSES
-- =============================================

CREATE TABLE addresses (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    label address_label DEFAULT 'home',
    recipient_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    address TEXT NOT NULL,
    district VARCHAR(100),
    city VARCHAR(100),
    province VARCHAR(100),
    postal_code VARCHAR(10),
    latitude DECIMAL(10, 8),
    longitude DECIMAL(11, 8),
    is_primary BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_addresses_user_id ON addresses(user_id);
CREATE INDEX idx_addresses_is_primary ON addresses(is_primary);

-- =============================================
-- 16. METRICS & ANALYTICS
-- =============================================

CREATE TABLE store_metrics (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    store_id UUID NOT NULL REFERENCES stores(id) ON DELETE CASCADE,
    year INT NOT NULL,
    month SMALLINT NOT NULL CHECK (month BETWEEN 1 AND 12),
    total_revenue DECIMAL(15, 2) DEFAULT 0.00,
    total_orders INT DEFAULT 0,
    total_products INT DEFAULT 0,
    total_views INT DEFAULT 0,
    total_customers INT DEFAULT 0,
    conversion_rate DECIMAL(5, 2) DEFAULT 0.00,
    average_order_value DECIMAL(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_store_period UNIQUE (store_id, year, month)
);

CREATE INDEX idx_store_metrics_store_id ON store_metrics(store_id);
CREATE INDEX idx_store_metrics_period ON store_metrics(year, month);

-- =============================================
-- SUMMARY OF TABLES (32 total)
-- =============================================
-- 1. users - User accounts (buyer/seller/admin)
-- 2. stores - Store information
-- 3. operational_hours - Store operating hours
-- 4. store_bank_accounts - Store bank account for settlements
-- 5. categories - Product categories (Kuliner & Jasa)
-- 6. products - Product listings
-- 7. product_images - Product photo gallery
-- 8. carts - Shopping cart
-- 9. orders - Customer orders
-- 10. order_items - Order detail items
-- 11. payment_methods - Available payment methods
-- 12. payments - Payment transactions
-- 13. platform_wallets - Store wallet (escrow system)
-- 14. settlements - Seller payout settlements
-- 15. settlement_items - Settlement detail
-- 16. transactions - All transaction logs
-- 17. subscription_plans - Subscription tiers (Basic/Standard/Pro/Premium)
-- 18. store_subscriptions - Active subscriptions
-- 19. subscription_payments - Subscription payment records
-- 20. onboarding_questions - Screening questions
-- 21. store_onboarding_responses - Screening answers
-- 22. store_profiles - Business profile from onboarding
-- 23. business_verifications - Document verification
-- 24. reviews - Product/Store reviews
-- 25. favorites - User wishlist
-- 26. komunitas - UMKM communities/hubs
-- 27. komunitas_stores - Community members
-- 28. komunitas_categories - Community categories
-- 29. notifications - User notifications
-- 30. banners - Promotional banners
-- 31. addresses - User delivery addresses
-- 32. store_metrics - Store analytics & metrics
