-- Cartly demo catalog: 50 sample products across 8 shopping categories.
-- The catalog owner is deliberately suspended and has no usable password.
-- This prevents a shared demo seller login while satisfying the products.seller_id FK.
-- Remove this migration only before first deployment; Flyway migrations are immutable.

INSERT INTO users (email, password_hash, full_name, role, status)
VALUES ('cartly-demo-catalog@cartly.local', '!NO_LOGIN_DEMO_CATALOG_ACCOUNT!', 'Cartly Demo Catalog', 'SELLER', 'SUSPENDED')
ON DUPLICATE KEY UPDATE email = VALUES(email);

INSERT INTO products (
    seller_id, name, slug, description, price, original_price,
    category, sku, stock, moderation_status, specifications
)
SELECT
    owner.id, seed.name, seed.slug, seed.description, seed.price, seed.original_price,
    seed.category, seed.sku, seed.stock, 'APPROVED',
    JSON_OBJECT('catalog', 'Cartly demo', 'sampleProduct', true)
FROM users owner
CROSS JOIN (
SELECT 'wireless-bluetooth-headphones' AS slug, 'Wireless Bluetooth Headphones' AS name, 'Comfortable over-ear wireless headphones with clear sound and a foldable design.' AS description, 1499.00 AS price, 2499.00 AS original_price, 'Electronics' AS category, 'CR-WIRELESS-BLUETOOTH-HEADPHONES' AS sku, 32 AS stock, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'smart-fitness-watch' AS slug, 'Smart Fitness Watch' AS name, 'Track daily activity, heart rate, sleep and notifications on a bright display.' AS description, 2199.00 AS price, 3499.00 AS original_price, 'Electronics' AS category, 'CR-SMART-FITNESS-WATCH' AS sku, 24 AS stock, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'portable-bluetooth-speaker' AS slug, 'Portable Bluetooth Speaker' AS name, 'Compact portable speaker with rich audio for desk, travel and outdoor use.' AS description, 1299.00 AS price, 1999.00 AS original_price, 'Electronics' AS category, 'CR-PORTABLE-BLUETOOTH-SPEAKER' AS sku, 28 AS stock, 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'fast-charging-power-bank' AS slug, 'Fast Charging Power Bank 20000mAh' AS name, 'High-capacity power bank for charging phones and accessories on the go.' AS description, 1799.00 AS price, 2499.00 AS original_price, 'Electronics' AS category, 'CR-FAST-CHARGING-POWER-BANK' AS sku, 35 AS stock, 'https://images.unsplash.com/photo-1609592806596-b43bada2f4b4?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'wireless-mouse' AS slug, 'Ergonomic Wireless Mouse' AS name, 'A comfortable wireless mouse for study, office work and everyday browsing.' AS description, 599.00 AS price, 999.00 AS original_price, 'Electronics' AS category, 'CR-WIRELESS-MOUSE' AS sku, 45 AS stock, 'https://images.unsplash.com/photo-1527814050087-3793815479db?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'mechanical-keyboard' AS slug, 'Compact Mechanical Keyboard' AS name, 'Responsive mechanical keys in a compact layout for work and gaming.' AS description, 2499.00 AS price, 3299.00 AS original_price, 'Electronics' AS category, 'CR-MECHANICAL-KEYBOARD' AS sku, 18 AS stock, 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'hd-webcam' AS slug, 'Full HD USB Webcam' AS name, 'Plug-and-play webcam for online classes, meetings and video calls.' AS description, 1599.00 AS price, 2299.00 AS original_price, 'Electronics' AS category, 'CR-HD-WEBCAM' AS sku, 20 AS stock, 'https://images.unsplash.com/photo-1587825140708-dfaf72ae4b04?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'classic-cotton-tshirt' AS slug, 'Classic Cotton T-Shirt' AS name, 'Soft everyday cotton T-shirt with a clean regular fit.' AS description, 499.00 AS price, 799.00 AS original_price, 'Fashion' AS category, 'CR-CLASSIC-COTTON-TSHIRT' AS sku, 60 AS stock, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'oversized-graphic-tee' AS slug, 'Oversized Graphic T-Shirt' AS name, 'Relaxed streetwear fit with a minimal graphic print.' AS description, 699.00 AS price, 1099.00 AS original_price, 'Fashion' AS category, 'CR-OVERSIZED-GRAPHIC-TEE' AS sku, 42 AS stock, 'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'mens-casual-shirt' AS slug, 'Men''s Casual Shirt' AS name, 'Versatile button-down shirt for casual days and smart-casual outfits.' AS description, 899.00 AS price, 1499.00 AS original_price, 'Fashion' AS category, 'CR-MENS-CASUAL-SHIRT' AS sku, 30 AS stock, 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'womens-summer-dress' AS slug, 'Women''s Summer Dress' AS name, 'Lightweight summer dress designed for comfortable all-day wear.' AS description, 1299.00 AS price, 1999.00 AS original_price, 'Fashion' AS category, 'CR-WOMENS-SUMMER-DRESS' AS sku, 22 AS stock, 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'everyday-hoodie' AS slug, 'Everyday Fleece Hoodie' AS name, 'Warm fleece hoodie with a front pocket and adjustable drawstring.' AS description, 1199.00 AS price, 1799.00 AS original_price, 'Fashion' AS category, 'CR-EVERYDAY-HOODIE' AS sku, 26 AS stock, 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'slim-fit-jeans' AS slug, 'Slim Fit Denim Jeans' AS name, 'Stretch denim jeans with a modern slim fit and classic five-pocket style.' AS description, 1399.00 AS price, 2199.00 AS original_price, 'Fashion' AS category, 'CR-SLIM-FIT-JEANS' AS sku, 34 AS stock, 'https://images.unsplash.com/photo-1542272604-787c3835535d?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'minimalist-backpack' AS slug, 'Minimalist Everyday Backpack' AS name, 'Roomy everyday backpack with padded straps and organized compartments.' AS description, 999.00 AS price, 1599.00 AS original_price, 'Fashion' AS category, 'CR-MINIMALIST-BACKPACK' AS sku, 27 AS stock, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'mens-running-shoes' AS slug, 'Men''s Running Shoes' AS name, 'Lightweight cushioned running shoes for daily walks and training.' AS description, 1799.00 AS price, 2799.00 AS original_price, 'Footwear' AS category, 'CR-MENS-RUNNING-SHOES' AS sku, 25 AS stock, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'womens-white-sneakers' AS slug, 'Women''s White Sneakers' AS name, 'Clean low-top sneakers that pair easily with everyday outfits.' AS description, 1499.00 AS price, 2299.00 AS original_price, 'Footwear' AS category, 'CR-WOMENS-WHITE-SNEAKERS' AS sku, 20 AS stock, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'classic-canvas-sneakers' AS slug, 'Classic Canvas Sneakers' AS name, 'Simple canvas lace-up sneakers for casual everyday styling.' AS description, 899.00 AS price, 1399.00 AS original_price, 'Footwear' AS category, 'CR-CLASSIC-CANVAS-SNEAKERS' AS sku, 31 AS stock, 'https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'sports-training-shoes' AS slug, 'Sports Training Shoes' AS name, 'Stable training shoes for gym sessions and light workouts.' AS description, 1999.00 AS price, 2999.00 AS original_price, 'Footwear' AS category, 'CR-SPORTS-TRAINING-SHOES' AS sku, 18 AS stock, 'https://images.unsplash.com/photo-1539185441755-769473a23570?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'mens-casual-loafers' AS slug, 'Men''s Casual Loafers' AS name, 'Easy slip-on loafers for smart casual and weekend looks.' AS description, 1599.00 AS price, 2399.00 AS original_price, 'Footwear' AS category, 'CR-MENS-CASUAL-LOAFERS' AS sku, 16 AS stock, 'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'everyday-slide-sandals' AS slug, 'Everyday Slide Sandals' AS name, 'Comfortable lightweight slides for home and casual outings.' AS description, 499.00 AS price, 799.00 AS original_price, 'Footwear' AS category, 'CR-EVERYDAY-SLIDE-SANDALS' AS sku, 40 AS stock, 'https://images.unsplash.com/photo-1603487742131-4160ec999306?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'ceramic-coffee-mug' AS slug, 'Ceramic Coffee Mug' AS name, 'Minimal ceramic mug for coffee, tea and everyday desk use.' AS description, 349.00 AS price, 599.00 AS original_price, 'Home & Living' AS category, 'CR-CERAMIC-COFFEE-MUG' AS sku, 50 AS stock, 'https://images.unsplash.com/photo-1514228742587-6b1558fcca3d?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'insulated-water-bottle' AS slug, 'Stainless Steel Water Bottle' AS name, 'Reusable insulated bottle for keeping drinks handy throughout the day.' AS description, 699.00 AS price, 1099.00 AS original_price, 'Home & Living' AS category, 'CR-INSULATED-WATER-BOTTLE' AS sku, 38 AS stock, 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'soft-cushion-cover-set' AS slug, 'Soft Cushion Cover Set' AS name, 'Decorative cushion covers to refresh a sofa, chair or bedroom.' AS description, 599.00 AS price, 999.00 AS original_price, 'Home & Living' AS category, 'CR-SOFT-CUSHION-COVER-SET' AS sku, 24 AS stock, 'https://images.unsplash.com/photo-1584100936595-c0654b55a2e2?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'led-desk-lamp' AS slug, 'Modern LED Desk Lamp' AS name, 'Space-saving desk lamp for reading, studying and focused work.' AS description, 899.00 AS price, 1399.00 AS original_price, 'Home & Living' AS category, 'CR-LED-DESK-LAMP' AS sku, 21 AS stock, 'https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'cotton-bedsheet-set' AS slug, 'Printed Cotton Bedsheet Set' AS name, 'Comfortable cotton bedsheet set for a fresh bedroom look.' AS description, 1199.00 AS price, 1899.00 AS original_price, 'Home & Living' AS category, 'CR-COTTON-BEDSHEET-SET' AS sku, 17 AS stock, 'https://images.unsplash.com/photo-1616594039964-ae9021a400a0?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'wooden-serving-tray' AS slug, 'Wooden Serving Tray' AS name, 'Practical serving tray for breakfast, snacks and entertaining.' AS description, 749.00 AS price, 1199.00 AS original_price, 'Home & Living' AS category, 'CR-WOODEN-SERVING-TRAY' AS sku, 14 AS stock, 'https://images.unsplash.com/photo-1603199506016-b9a594b593c0?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'gentle-face-cleanser' AS slug, 'Gentle Daily Face Cleanser' AS name, 'Daily face cleanser designed to remove dirt and excess oil.' AS description, 299.00 AS price, 449.00 AS original_price, 'Beauty' AS category, 'CR-GENTLE-FACE-CLEANSER' AS sku, 45 AS stock, 'https://images.unsplash.com/photo-1556229010-6c3f2c9ca5f8?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'hydrating-face-moisturizer' AS slug, 'Hydrating Face Moisturizer' AS name, 'Lightweight daily moisturizer for a soft, comfortable skin feel.' AS description, 399.00 AS price, 599.00 AS original_price, 'Beauty' AS category, 'CR-HYDRATING-FACE-MOISTURIZER' AS sku, 38 AS stock, 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'vitamin-c-face-serum' AS slug, 'Vitamin C Face Serum' AS name, 'Easy-to-layer serum for a simple morning skincare routine.' AS description, 549.00 AS price, 899.00 AS original_price, 'Beauty' AS category, 'CR-VITAMIN-C-FACE-SERUM' AS sku, 26 AS stock, 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'sunscreen-spf-50' AS slug, 'Daily Sunscreen SPF 50' AS name, 'Everyday broad-spectrum sunscreen for outdoor protection.' AS description, 499.00 AS price, 749.00 AS original_price, 'Beauty' AS category, 'CR-SUNSCREEN-SPF-50' AS sku, 32 AS stock, 'https://images.unsplash.com/photo-1539185441755-769473a23570?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'herbal-shampoo' AS slug, 'Herbal Daily Shampoo' AS name, 'Gentle everyday shampoo for a clean and refreshed hair feel.' AS description, 349.00 AS price, 549.00 AS original_price, 'Beauty' AS category, 'CR-HERBAL-SHAMPOO' AS sku, 29 AS stock, 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'lip-care-balm-set' AS slug, 'Nourishing Lip Balm Set' AS name, 'Pocket-sized lip care essentials for everyday use.' AS description, 199.00 AS price, 299.00 AS original_price, 'Beauty' AS category, 'CR-LIP-CARE-BALM-SET' AS sku, 55 AS stock, 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'yoga-mat-non-slip' AS slug, 'Non-Slip Yoga Mat' AS name, 'Cushioned exercise mat with a textured surface for grip.' AS description, 799.00 AS price, 1299.00 AS original_price, 'Sports & Fitness' AS category, 'CR-YOGA-MAT-NON-SLIP' AS sku, 23 AS stock, 'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'adjustable-skipping-rope' AS slug, 'Adjustable Skipping Rope' AS name, 'Lightweight skipping rope for cardio and home workouts.' AS description, 249.00 AS price, 399.00 AS original_price, 'Sports & Fitness' AS category, 'CR-ADJUSTABLE-SKIPPING-ROPE' AS sku, 40 AS stock, 'https://images.unsplash.com/photo-1599058917212-d750089bc07e?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'stainless-steel-shaker' AS slug, 'Stainless Steel Gym Shaker' AS name, 'Leak-resistant shaker bottle for water and workout drinks.' AS description, 399.00 AS price, 649.00 AS original_price, 'Sports & Fitness' AS category, 'CR-STAINLESS-STEEL-SHAKER' AS sku, 33 AS stock, 'https://images.unsplash.com/photo-1517677208171-0bc6725a3e60?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'resistance-band-set' AS slug, 'Resistance Band Workout Set' AS name, 'Multi-resistance bands for strength training and mobility.' AS description, 499.00 AS price, 799.00 AS original_price, 'Sports & Fitness' AS category, 'CR-RESISTANCE-BAND-SET' AS sku, 27 AS stock, 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'insulated-sports-bottle' AS slug, 'Sports Water Bottle' AS name, 'Easy-carry sports bottle for gym sessions and outdoor activity.' AS description, 449.00 AS price, 699.00 AS original_price, 'Sports & Fitness' AS category, 'CR-INSULATED-SPORTS-BOTTLE' AS sku, 36 AS stock, 'https://images.unsplash.com/photo-1523362628745-0c100150b504?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'training-gym-gloves' AS slug, 'Workout Training Gloves' AS name, 'Padded training gloves for a more comfortable gym grip.' AS description, 599.00 AS price, 899.00 AS original_price, 'Sports & Fitness' AS category, 'CR-TRAINING-GYM-GLOVES' AS sku, 19 AS stock, 'https://images.unsplash.com/photo-1583454110551-21f2fa2afe61?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'daily-planner-notebook' AS slug, 'Undated Daily Planner' AS name, 'Plan tasks, priorities and notes with a clean undated layout.' AS description, 299.00 AS price, 449.00 AS original_price, 'Books & Stationery' AS category, 'CR-DAILY-PLANNER-NOTEBOOK' AS sku, 42 AS stock, 'https://images.unsplash.com/photo-1531346878377-a5be20888e57?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'premium-gel-pen-set' AS slug, 'Premium Gel Pen Set' AS name, 'Smooth-writing gel pens for notes, journaling and everyday writing.' AS description, 149.00 AS price, 249.00 AS original_price, 'Books & Stationery' AS category, 'CR-PREMIUM-GEL-PEN-SET' AS sku, 70 AS stock, 'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'hardcover-journal' AS slug, 'Hardcover Ruled Journal' AS name, 'Durable hardcover notebook for ideas, class notes and journaling.' AS description, 399.00 AS price, 599.00 AS original_price, 'Books & Stationery' AS category, 'CR-HARDCOVER-JOURNAL' AS sku, 30 AS stock, 'https://images.unsplash.com/photo-1517842645767-c639042777db?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'study-highlighter-pack' AS slug, 'Pastel Study Highlighter Pack' AS name, 'A colorful set of highlighters for revision and organized notes.' AS description, 199.00 AS price, 299.00 AS original_price, 'Books & Stationery' AS category, 'CR-STUDY-HIGHLIGHTER-PACK' AS sku, 48 AS stock, 'https://images.unsplash.com/photo-1603487742131-4160ec999306?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'desk-organizer' AS slug, 'Multi-Compartment Desk Organizer' AS name, 'Keep stationery and small desk essentials neatly arranged.' AS description, 549.00 AS price, 899.00 AS original_price, 'Books & Stationery' AS category, 'CR-DESK-ORGANIZER' AS sku, 16 AS stock, 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'sticky-notes-bundle' AS slug, 'Sticky Notes & Page Markers' AS name, 'Useful sticky notes and page markers for study and planning.' AS description, 179.00 AS price, 279.00 AS original_price, 'Books & Stationery' AS category, 'CR-STICKY-NOTES-BUNDLE' AS sku, 52 AS stock, 'https://images.unsplash.com/photo-1453738773917-9c3eff1db985?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'minimalist-analog-watch' AS slug, 'Minimalist Analog Watch' AS name, 'Classic analog watch with a versatile everyday design.' AS description, 1899.00 AS price, 2999.00 AS original_price, 'Accessories' AS category, 'CR-MINIMALIST-ANALOG-WATCH' AS sku, 15 AS stock, 'https://images.unsplash.com/photo-1524805444758-089113d48a6d?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'everyday-sunglasses' AS slug, 'Everyday UV Sunglasses' AS name, 'Lightweight sunglasses with a timeless frame shape.' AS description, 699.00 AS price, 1099.00 AS original_price, 'Accessories' AS category, 'CR-EVERYDAY-SUNGLASSES' AS sku, 24 AS stock, 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'leather-card-wallet' AS slug, 'Slim Card Wallet' AS name, 'Compact wallet for cards and a few folded notes.' AS description, 499.00 AS price, 799.00 AS original_price, 'Accessories' AS category, 'CR-LEATHER-CARD-WALLET' AS sku, 29 AS stock, 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'stainless-steel-chain' AS slug, 'Stainless Steel Chain Necklace' AS name, 'Simple stainless-steel chain for everyday styling.' AS description, 399.00 AS price, 699.00 AS original_price, 'Accessories' AS category, 'CR-STAINLESS-STEEL-CHAIN' AS sku, 32 AS stock, 'https://images.unsplash.com/photo-1616594039964-ae9021a400a0?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'travel-packing-cubes' AS slug, 'Travel Packing Cubes Set' AS name, 'Organize clothes and travel essentials with a set of packing cubes.' AS description, 649.00 AS price, 999.00 AS original_price, 'Accessories' AS category, 'CR-TRAVEL-PACKING-CUBES' AS sku, 21 AS stock, 'https://images.unsplash.com/photo-1553531384-411a247ccd73?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'reusable-tote-bag' AS slug, 'Reusable Everyday Tote Bag' AS name, 'Lightweight tote for shopping, books and daily essentials.' AS description, 299.00 AS price, 499.00 AS original_price, 'Accessories' AS category, 'CR-REUSABLE-TOTE-BAG' AS sku, 44 AS stock, 'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?auto=format&fit=crop&w=900&q=85' AS image_url
) seed
LEFT JOIN products existing ON existing.slug = seed.slug
WHERE owner.email = 'cartly-demo-catalog@cartly.local'
  AND existing.id IS NULL;

INSERT INTO product_images (product_id, image_url, is_primary, display_order)
SELECT p.id, seed.image_url, TRUE, 0
FROM products p
JOIN (
SELECT 'wireless-bluetooth-headphones' AS slug, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'smart-fitness-watch' AS slug, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'portable-bluetooth-speaker' AS slug, 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'fast-charging-power-bank' AS slug, 'https://images.unsplash.com/photo-1609592806596-b43bada2f4b4?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'wireless-mouse' AS slug, 'https://images.unsplash.com/photo-1527814050087-3793815479db?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'mechanical-keyboard' AS slug, 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'hd-webcam' AS slug, 'https://images.unsplash.com/photo-1587825140708-dfaf72ae4b04?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'classic-cotton-tshirt' AS slug, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'oversized-graphic-tee' AS slug, 'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'mens-casual-shirt' AS slug, 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'womens-summer-dress' AS slug, 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'everyday-hoodie' AS slug, 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'slim-fit-jeans' AS slug, 'https://images.unsplash.com/photo-1542272604-787c3835535d?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'minimalist-backpack' AS slug, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'mens-running-shoes' AS slug, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'womens-white-sneakers' AS slug, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'classic-canvas-sneakers' AS slug, 'https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'sports-training-shoes' AS slug, 'https://images.unsplash.com/photo-1539185441755-769473a23570?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'mens-casual-loafers' AS slug, 'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'everyday-slide-sandals' AS slug, 'https://images.unsplash.com/photo-1603487742131-4160ec999306?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'ceramic-coffee-mug' AS slug, 'https://images.unsplash.com/photo-1514228742587-6b1558fcca3d?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'insulated-water-bottle' AS slug, 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'soft-cushion-cover-set' AS slug, 'https://images.unsplash.com/photo-1584100936595-c0654b55a2e2?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'led-desk-lamp' AS slug, 'https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'cotton-bedsheet-set' AS slug, 'https://images.unsplash.com/photo-1616594039964-ae9021a400a0?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'wooden-serving-tray' AS slug, 'https://images.unsplash.com/photo-1603199506016-b9a594b593c0?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'gentle-face-cleanser' AS slug, 'https://images.unsplash.com/photo-1556229010-6c3f2c9ca5f8?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'hydrating-face-moisturizer' AS slug, 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'vitamin-c-face-serum' AS slug, 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'sunscreen-spf-50' AS slug, 'https://images.unsplash.com/photo-1539185441755-769473a23570?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'herbal-shampoo' AS slug, 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'lip-care-balm-set' AS slug, 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'yoga-mat-non-slip' AS slug, 'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'adjustable-skipping-rope' AS slug, 'https://images.unsplash.com/photo-1599058917212-d750089bc07e?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'stainless-steel-shaker' AS slug, 'https://images.unsplash.com/photo-1517677208171-0bc6725a3e60?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'resistance-band-set' AS slug, 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'insulated-sports-bottle' AS slug, 'https://images.unsplash.com/photo-1523362628745-0c100150b504?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'training-gym-gloves' AS slug, 'https://images.unsplash.com/photo-1583454110551-21f2fa2afe61?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'daily-planner-notebook' AS slug, 'https://images.unsplash.com/photo-1531346878377-a5be20888e57?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'premium-gel-pen-set' AS slug, 'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'hardcover-journal' AS slug, 'https://images.unsplash.com/photo-1517842645767-c639042777db?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'study-highlighter-pack' AS slug, 'https://images.unsplash.com/photo-1603487742131-4160ec999306?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'desk-organizer' AS slug, 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'sticky-notes-bundle' AS slug, 'https://images.unsplash.com/photo-1453738773917-9c3eff1db985?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'minimalist-analog-watch' AS slug, 'https://images.unsplash.com/photo-1524805444758-089113d48a6d?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'everyday-sunglasses' AS slug, 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'leather-card-wallet' AS slug, 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'stainless-steel-chain' AS slug, 'https://images.unsplash.com/photo-1616594039964-ae9021a400a0?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'travel-packing-cubes' AS slug, 'https://images.unsplash.com/photo-1553531384-411a247ccd73?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'reusable-tote-bag' AS slug, 'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?auto=format&fit=crop&w=900&q=85' AS image_url
) seed ON seed.slug = p.slug
WHERE NOT EXISTS (
    SELECT 1 FROM product_images pi WHERE pi.product_id = p.id AND pi.is_primary = TRUE
);
