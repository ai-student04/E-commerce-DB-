-- ملف تجربة البيانات - متجر إلكتروني

-- إضافة شوية مستخدمين (مدير وكم عميل)
INSERT INTO users (user_name, email, phone, password_hash, user_role, active_user)
VALUES
    ('أحمد علي بن محمد', 'ahmad.ali@example.com', '0791234567', 'p@ssw0rd123', 'admin', TRUE),
    ('فاطمة حسن', 'fatima.h@example.com', '0782345678', 'fatima_secure', 'customer', TRUE),
    ('محمد خالد', 'mohammad.k@gmail.com', '0773456789', 'mohammad2024', 'customer', TRUE),
    ('سارة محمود', 'sara.m@outlook.com', '0794567890', 'sara_pass', 'customer', TRUE),
    ('يوسف طارق', 'yousef.t@example.com', '0785678901', 'yousef_123', 'customer', TRUE),
    ('ليلى جمال', 'layla.j@example.com', '0776789012', 'layla_safe', 'customer', TRUE),
    ('عمر فادي', 'omar.f@yahoo.com', '0797890123', 'omar_password', 'customer', TRUE),
    ('نور هشام', 'nour.h@example.com', '0788901234', 'nour_secret', 'customer', TRUE);

-- التصنيفات الأساسية
INSERT INTO categories (cat_name, cat_desc, is_active)
VALUES
    ('أجهزة حاسوب', 'لابتوبات، ديسكتوب، وإكسسوارات الكمبيوتر', TRUE),
    ('هواتف ذكية', 'موبايلات وتابلت', TRUE),
    ('إلكترونيات عامة', 'شواحن، كابلات، وماوسات', TRUE),
    ('صوتيات', 'سماعات ومايكات', TRUE),
    ('ألعاب', 'جيمينج وإكسسوارات بلايستيشن', TRUE);

-- عينة من المنتجات (بعضها متوفر وبعضها مخلص)
INSERT INTO products (category_id, prod_name, description, price, stock_qty, sku_code, available)
VALUES
    (1, 'لابتوب ديل XPS 13', 'جهاز قوي جداً ونحيف', 1250.50, 5, 'DELL-XPS-01', TRUE),
    (1, 'شاشة سامسونج 27', 'شاشة منحنية للألعاب', 299.99, 12, 'SAM-MON-27', TRUE),
    (1, 'تابلت هواوي MatePad', 'مناسب جداً للدراسة والرسم', 420.00, 8, 'HUA-TAB-10', TRUE),
    (1, 'لابتوب لينوفو IdeaPad', 'نسخة اقتصادية للطلاب', 650.00, 0, 'LEN-IDP-05', FALSE),
    (2, 'آيفون 15 برو', 'أحدث إصدار من شركة آبل', 1100.00, 20, 'IPH-15P-BLK', TRUE),
    (2, 'سامسونج S24 الترا', 'كاميرا احترافية وشاشة ممتازة', 950.00, 15, 'SAM-S24-ULT', TRUE),
    (2, 'ساعة آبل الجيل التاسع', 'ساعة ذكية لمتابعة الصحة', 380.00, 10, 'APL-WAT-S9', TRUE),
    (2, 'هاتف شاومي Redmi', 'سعر اقتصادي مقابل أداء جيد', 220.00, 0, 'XIA-RED-12', FALSE),
    (3, 'كيبورد ميكانيكي RGB', 'إضاءة خلفية ومفاتيح مريحة', 85.00, 30, 'KEY-MECH-01', TRUE),
    (3, 'ماوس لوجيتك لاسلكي', 'دقة عالية وبطارية تدوم طويلاً', 35.50, 50, 'LOG-MOU-WRL', TRUE),
    (3, 'شاحن أنكر 65 واط', 'شحن سريع جداً لجميع الأجهزة', 45.00, 40, 'ANK-CHR-65', TRUE),
    (3, 'سلك USB-C أصلي', 'طول 2 متر، جودة عالية', 12.00, 100, 'USB-C-2M', TRUE),
    (4, 'سماعة سوني XM5', 'عزل ضوضاء احترافي', 160.00, 15, 'SON-HPH-XM5', TRUE),
    (4, 'مايك رود NT1', 'لتسجيل البودكاست والأغاني', 135.00, 10, 'ROD-MIC-NT1', TRUE),
    (4, 'سماعات إيربودز برو', 'نسخة 2023 مع شحن لاسلكي', 75.00, 25, 'APL-AIR-P2', TRUE),
    (5, 'يد تحكم PS5', 'لون أبيض أصلي', 65.00, 20, 'PS5-CTRL-W', TRUE),
    (5, 'سماعة ريزر كراكن', 'سماعة ألعاب محيطية', 95.00, 12, 'RZR-KRK-G', TRUE),
    (5, 'ماوس باد كبير جداً', 'يغطي المكتب بالكامل', 18.00, 40, 'GMP-XL-BLK', TRUE),
    (3, 'وصلة USB Hub', 'منفذ واحد لـ 4 منافذ', 28.00, 25, 'USB-HUB-04', TRUE),
    (2, 'ستيكر حماية شاشة', 'ضد الكسر والخدش', 8.50, 150, 'SCR-PRO-UNI', TRUE);

-- طلبات تجريبية
INSERT INTO orders (user_ref, order_status, shipping_address, notes)
VALUES
    (2, 'delivered', 'عمان - شارع وصفي التل - بناية 12', 'يرجى الاتصال قبل الوصول بـ 10 دقائق'),
    (3, 'shipped', 'إربد - بجانب جامعة اليرموك', 'تغليف الطلب كهدية من فضلك'),
    (4, 'processing', 'الزرقاء - حي معصوم', NULL),
    (5, 'confirmed', 'عمان - عبدون - خلف السفارة البريطانية', 'الرجاء ترك الطلب عند الحارس'),
    (6, 'pending', 'عمان - تلاع العلي', 'طلب مستعجل'),
    (2, 'cancelled', 'عمان - شارع وصفي التل', 'العميل غير رأيه'),
    (3, 'delivered', 'إربد - شارع الجامعة', 'تم الاستلام بنجاح'),
    (7, 'pending', 'عمان - الجاردنز', 'الدفع عند الاستلام');

-- تفاصيل المنتجات في الطلبات (عناصر الطلب)
INSERT INTO order_items (order_id, product_id, qty, unit_price, sub_total)
VALUES
    (1, 1, 1, 1250.50, 1250.50),
    (1, 7, 1, 380.00, 380.00),
    (1, 10, 2, 35.50, 71.00),
    (2, 5, 1, 1100.00, 1100.00),
    (2, 12, 3, 12.00, 36.00),
    (3, 9, 1, 85.00, 85.00),
    (3, 11, 1, 45.00, 45.00),
    (4, 13, 1, 160.00, 160.00),
    (4, 15, 1, 75.00, 75.00),
    (5, 1, 1, 1250.50, 1250.50),
    (6, 1, 1, 1250.50, 1250.50), -- طلب ملغي
    (7, 2, 1, 299.99, 299.99),
    (8, 6, 1, 950.00, 950.00);

-- سجل المدفوعات
INSERT INTO payments (order_id, pay_method, pay_status, amount_paid, transaction_ref, paid_at)
VALUES
    (1, 'card', 'paid', 1701.50, 'AUTH-99281', NOW()),
    (2, 'bank_transfer', 'paid', 1136.00, 'BANK-REF-X2', NOW()),
    (3, 'cash', 'pending', 130.00, NULL, NULL),
    (4, 'wallet', 'paid', 235.00, 'WAL-P-552', NOW()),
    (6, 'card', 'refunded', 1250.50, 'REFUND-112', NOW()),
    (7, 'cash', 'paid', 299.99, 'CASH-001', NOW());

-- تحديث إجمالي الطلب بناءً على العناصر المضافة
-- ملاحظة للمبرمج: لازم نراجع هذي الحسبة بعدين عشان نتأكد من الضريبة
UPDATE orders
SET total_amount = (SELECT SUM(sub_total) FROM order_items WHERE order_items.order_id = orders.order_id)
WHERE order_id IN (1, 2, 3, 4, 5, 6, 7, 8);
