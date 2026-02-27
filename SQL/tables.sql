CREATE TABLE ecommerce.users (
    user_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE ecommerce.products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    price NUMERIC(10,2) NOT NULL CHECK (price > 0),
    stock_quantity INT NOT NULL CHECK (stock_quantity >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE ecommerce.orders (
    order_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) DEFAULT 'PENDING',
    total_amount NUMERIC(12,2) CHECK (total_amount >= 0),

    CONSTRAINT fk_user
        FOREIGN KEY (user_id)
        REFERENCES ecommerce.users(user_id)
        ON DELETE CASCADE
);

CREATE TABLE ecommerce.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT CHECK (quantity > 0),
    price_per_unit NUMERIC(10,2) CHECK (price_per_unit > 0),

    CONSTRAINT fk_order
        FOREIGN KEY (order_id)
        REFERENCES ecommerce.orders(order_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_product
        FOREIGN KEY (product_id)
        REFERENCES ecommerce.products(product_id)
);

CREATE TABLE ecommerce.payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT UNIQUE,
    payment_method VARCHAR(50),
    payment_status VARCHAR(50),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_payment_order
        FOREIGN KEY (order_id)
        REFERENCES ecommerce.orders(order_id)
        ON DELETE CASCADE
);

CREATE TABLE ecommerce.audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(10),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO ecommerce.users (full_name, email, phone)
SELECT 
    'User_' || gs,
    'user' || gs || '@gmail.com',
    '9' || LPAD((RANDOM()*1000000000)::TEXT,9,'0')
FROM generate_series(1,5000) gs;

SELECT COUNT(*) FROM ecommerce.users;

INSERT INTO ecommerce.products (product_name, category, price, stock_quantity)
SELECT
    'Product_' || gs,
    CASE 
        WHEN gs % 3 = 0 THEN 'Electronics'
        WHEN gs % 3 = 1 THEN 'Clothing'
        ELSE 'Home'
    END,
    ROUND((RANDOM() * 1000 + 10)::NUMERIC,2),
    (RANDOM() * 500)::INT
FROM generate_series(1,2000) gs;

SELECT COUNT(*) FROM ecommerce.products;

INSERT INTO ecommerce.orders (user_id, order_status, total_amount)
SELECT
    (RANDOM() * 4999 + 1)::INT,
    CASE 
        WHEN RANDOM() < 0.7 THEN 'COMPLETED'
        WHEN RANDOM() < 0.9 THEN 'PENDING'
        ELSE 'CANCELLED'
    END,
    ROUND((RANDOM() * 5000 + 100)::NUMERIC,2)
FROM generate_series(1,20000);

SELECT COUNT(*) FROM ecommerce.orders;

INSERT INTO ecommerce.order_items (order_id, product_id, quantity, price_per_unit)
SELECT
    (RANDOM() * 19999 + 1)::INT,
    (RANDOM() * 1999 + 1)::INT,
    (RANDOM() * 5 + 1)::INT,
    ROUND((RANDOM() * 1000 + 10)::NUMERIC,2)
FROM generate_series(1,50000);

INSERT INTO ecommerce.payments (order_id, payment_method, payment_status)
SELECT
    order_id,
    CASE 
        WHEN RANDOM() < 0.5 THEN 'UPI'
        WHEN RANDOM() < 0.8 THEN 'CARD'
        ELSE 'NETBANKING'
    END,
    CASE
        WHEN RANDOM() < 0.8 THEN 'SUCCESS'
        ELSE 'FAILED'
    END
FROM ecommerce.orders;

SELECT 
    (SELECT COUNT(*) FROM ecommerce.users) AS users,
    (SELECT COUNT(*) FROM ecommerce.products) AS products,
    (SELECT COUNT(*) FROM ecommerce.orders) AS orders,
    (SELECT COUNT(*) FROM ecommerce.order_items) AS order_items,
    (SELECT COUNT(*) FROM ecommerce.payments) AS payments;