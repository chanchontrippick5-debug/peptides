-- Create products table
CREATE TABLE products (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  price NUMERIC(10, 2) NOT NULL,
  image_url TEXT,
  category TEXT NOT NULL CHECK (category IN ('Electronics', 'Fashion', 'Home', 'Sports')),
  stock INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create categories table (optional, for dynamic categories)
CREATE TABLE categories (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL UNIQUE,
  icon TEXT,
  product_count INTEGER DEFAULT 0
);

-- Create orders table
CREATE TABLE orders (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_email TEXT,
  total_amount NUMERIC(10, 2) NOT NULL,
  status TEXT DEFAULT 'pending' CHECK (status IN ('pending', 'processing', 'shipped', 'delivered', 'cancelled')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create order_items table
CREATE TABLE order_items (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  order_id UUID REFERENCES orders(id) ON DELETE CASCADE,
  product_id UUID REFERENCES products(id),
  quantity INTEGER NOT NULL,
  price_at_time NUMERIC(10, 2) NOT NULL
);

-- Insert sample categories
INSERT INTO categories (name, icon, product_count) VALUES
  ('Electronics', '📱', 0),
  ('Fashion', '👕', 0),
  ('Home', '🏠', 0),
  ('Sports', '⚽', 0);

-- Insert sample products
INSERT INTO products (name, description, price, image_url, category, stock) VALUES
  ('Wireless Bluetooth Headphones', 'Premium over-ear headphones with active noise cancellation and 30-hour battery life.', 79.99, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400', 'Electronics', 50),
  ('Smart Watch Pro', 'Fitness tracker with heart rate monitor, GPS, and sleep tracking.', 249.99, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400', 'Electronics', 30),
  ('Running Shoes Elite', 'Lightweight running shoes with responsive cushioning.', 129.99, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400', 'Sports', 100),
  ('Ergonomic Laptop Stand', 'Adjustable aluminum stand for better posture and cooling.', 49.99, 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=400', 'Electronics', 75),
  ('Cotton T-Shirt Pack', 'Pack of 3 premium cotton t-shirts in various colors.', 39.99, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400', 'Fashion', 200),
  ('Minimalist Desk Lamp', 'LED desk lamp with touch controls and USB charging port.', 59.99, 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=400', 'Home', 40),
  ('Yoga Mat Premium', 'Non-slip yoga mat with carrying strap.', 35.99, 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=400', 'Sports', 80),
  ('Ceramic Coffee Mug Set', 'Set of 4 handmade ceramic coffee mugs.', 29.99, 'https://images.unsplash.com/photo-1514228742587-6b1558fcca3d?w=400', 'Home', 60),
  ('Leather Wallet', 'Genuine leather wallet with RFID blocking.', 45.99, 'https://images.unsplash.com/photo-1627123424574-724758594e93?w=400', 'Fashion', 45),
  ('Wireless Mouse', 'Ergonomic wireless mouse with precision tracking.', 29.99, 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=400', 'Electronics', 120);

-- Update category counts
UPDATE categories 
SET product_count = (
  SELECT COUNT(*) FROM products WHERE products.category = categories.name
);

-- Enable Row Level Security (RLS)
ALTER TABLE products ENABLE ROW LEVEL SECURITY;
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;

-- Create policies for public read access
CREATE POLICY "Allow public read access" ON products
  FOR SELECT USING (true);

CREATE POLICY "Allow public read access" ON categories
  FOR SELECT USING (true);

CREATE POLICY "Allow public read access" ON orders
  FOR SELECT USING (true);

CREATE POLICY "Allow public read access" ON order_items
  FOR SELECT USING (true);
