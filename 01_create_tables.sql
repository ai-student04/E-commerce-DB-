
-- جدول المستخدمين: معلومات العملاء والمسؤولين
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    user_name VARCHAR(150) NOT NULL, -- الاسم الكامل للمستخدم
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    password_hash TEXT,
    user_role VARCHAR(20) DEFAULT 'customer' CHECK (user_role IN ('customer', 'admin')),
    active_user BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- جدول التصنيفات: لتصنيف المنتجات
CREATE TABLE categories (
    id BIGSERIAL PRIMARY KEY,
    cat_name VARCHAR(100) UNIQUE NOT NULL,
    cat_desc TEXT, -- وصف مختصر للتصنيف
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- جدول المنتجات: تفاصيل كل منتج
CREATE TABLE products (
    id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES categories(id),
    prod_name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL CHECK (price > 0),
    stock_qty INTEGER DEFAULT 0 CHECK (stock_qty >= 0),
    sku_code VARCHAR(50) UNIQUE, -- رمز المنتج الفريد
    available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- جدول الطلبات: لتسجيل طلبات الشراء
CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    user_ref BIGINT NOT NULL REFERENCES users(id),
    order_status VARCHAR(30) DEFAULT 'pending' CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'delivered', 'cancelled')),
    total_amount NUMERIC(12,2) DEFAULT 0 CHECK (total_amount >= 0),
    shipping_address TEXT NOT NULL,
    notes TEXT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_update TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- جدول عناصر الطلب: تفصيل المنتجات داخل كل طلب
CREATE TABLE order_items (
    item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(id),
    qty INTEGER NOT NULL CHECK (qty > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price > 0),
    sub_total NUMERIC(12,2) NOT NULL,
    -- لا نريد تكرار نفس المنتج في نفس الطلب
    UNIQUE (order_id, product_id)
);

-- جدول المدفوعات: لتسجيل تفاصيل الدفع لكل طلب
CREATE TABLE payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT UNIQUE NOT NULL REFERENCES orders(order_id),
    pay_method VARCHAR(30) CHECK (pay_method IN ('cash', 'card', 'bank_transfer', 'wallet')),
    pay_status VARCHAR(30) CHECK (pay_status IN ('pending', 'paid', 'failed', 'refunded')),
    amount_paid NUMERIC(12,2) NOT NULL CHECK (amount_paid > 0),
    transaction_ref VARCHAR(100) UNIQUE,
    paid_at TIMESTAMP,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
