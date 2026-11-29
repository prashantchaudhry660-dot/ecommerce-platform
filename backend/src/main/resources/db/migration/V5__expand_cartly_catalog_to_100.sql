-- Cartly catalog expansion: add 50 more demo products (100 total with V3).
-- Uses the dedicated suspended demo seller and is safe to run only once via Flyway.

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
SELECT 'noise-cancelling-earbuds' AS slug, 'Noise Cancelling Wireless Earbuds' AS name, 'Compact wireless earbuds with clear calls, a charging case and everyday noise reduction.' AS description, 1899.00 AS price, 2999.00 AS original_price, 'Electronics' AS category, 'CR-NOISE-CANCELLING-EARBUDS' AS sku, 28 AS stock, 'https://images.unsplash.com/photo-1606220945770-b5b6c2c55bf1?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'usb-c-hub-7-in-1' AS slug, '7-in-1 USB-C Hub' AS name, 'Multiport USB-C hub with HDMI, USB and card-reader connections for a tidy desk.' AS description, 1299.00 AS price, 1999.00 AS original_price, 'Electronics' AS category, 'CR-USB-C-HUB-7-IN-1' AS sku, 22 AS stock, 'https://images.unsplash.com/photo-1625842268584-8f3296236761?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'laptop-stand-aluminium' AS slug, 'Adjustable Aluminium Laptop Stand' AS name, 'Foldable ergonomic laptop stand for a more comfortable desk setup.' AS description, 999.00 AS price, 1599.00 AS original_price, 'Electronics' AS category, 'CR-LAPTOP-STAND-ALUMINIUM' AS sku, 31 AS stock, 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'portable-ssd-1tb' AS slug, 'Portable SSD 1TB' AS name, 'Pocket-sized solid state drive for fast everyday file transfers and backups.' AS description, 5499.00 AS price, 6999.00 AS original_price, 'Electronics' AS category, 'CR-PORTABLE-SSD-1TB' AS sku, 12 AS stock, 'https://images.unsplash.com/photo-1597872200969-2b65d56bd16b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'smartphone-tripod' AS slug, 'Flexible Smartphone Tripod' AS name, 'Adjustable phone tripod for video calls, content and hands-free viewing.' AS description, 699.00 AS price, 1099.00 AS original_price, 'Electronics' AS category, 'CR-SMARTPHONE-TRIPOD' AS sku, 35 AS stock, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'desk-led-light' AS slug, 'USB LED Desk Light' AS name, 'Compact LED desk light with adjustable angle for study and work.' AS description, 599.00 AS price, 899.00 AS original_price, 'Electronics' AS category, 'CR-DESK-LED-LIGHT' AS sku, 26 AS stock, 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'gaming-mousepad-xl' AS slug, 'Extended Gaming Mouse Pad' AS name, 'Large smooth mouse mat with stitched edges for gaming and office desks.' AS description, 449.00 AS price, 699.00 AS original_price, 'Electronics' AS category, 'CR-GAMING-MOUSEPAD-XL' AS sku, 40 AS stock, 'https://images.unsplash.com/photo-1615663245857-ac93bb7c39e7?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'phone-fast-charger-30w' AS slug, '30W USB-C Fast Charger' AS name, 'Compact 30W wall charger for compatible phones, tablets and accessories.' AS description, 799.00 AS price, 1199.00 AS original_price, 'Electronics' AS category, 'CR-PHONE-FAST-CHARGER-30W' AS sku, 38 AS stock, 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'linen-casual-shirt' AS slug, 'Men''s Linen Casual Shirt' AS name, 'Breathable linen-blend shirt for warm days and relaxed smart-casual outfits.' AS description, 1099.00 AS price, 1699.00 AS original_price, 'Fashion' AS category, 'CR-LINEN-CASUAL-SHIRT' AS sku, 24 AS stock, 'https://images.unsplash.com/photo-1608228088998-57828365d486?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'women-ribbed-top' AS slug, 'Women''s Ribbed Everyday Top' AS name, 'Soft ribbed top with a versatile fit for casual daily styling.' AS description, 599.00 AS price, 999.00 AS original_price, 'Fashion' AS category, 'CR-WOMEN-RIBBED-TOP' AS sku, 32 AS stock, 'https://images.unsplash.com/photo-1564557287817-3785e38ec1f5?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'classic-denim-jacket' AS slug, 'Classic Denim Jacket' AS name, 'Layer-ready denim jacket with a timeless everyday silhouette.' AS description, 1899.00 AS price, 2799.00 AS original_price, 'Fashion' AS category, 'CR-CLASSIC-DENIM-JACKET' AS sku, 15 AS stock, 'https://images.unsplash.com/photo-1543076447-215ad9ba6923?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'cotton-joggers' AS slug, 'Unisex Cotton Joggers' AS name, 'Comfortable cotton-blend joggers with an adjustable waist.' AS description, 899.00 AS price, 1399.00 AS original_price, 'Fashion' AS category, 'CR-COTTON-JOGGERS' AS sku, 29 AS stock, 'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'women-wide-leg-trousers' AS slug, 'Women''s Wide-Leg Trousers' AS name, 'Easy-to-style wide-leg trousers for work, college and weekends.' AS description, 1199.00 AS price, 1799.00 AS original_price, 'Fashion' AS category, 'CR-WOMEN-WIDE-LEG-TROUSERS' AS sku, 18 AS stock, 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'mens-polo-tshirt' AS slug, 'Men''s Classic Polo T-Shirt' AS name, 'Everyday polo shirt with a neat collar and comfortable regular fit.' AS description, 699.00 AS price, 1099.00 AS original_price, 'Fashion' AS category, 'CR-MENS-POLO-TSHIRT' AS sku, 36 AS stock, 'https://images.unsplash.com/photo-1625910513413-5fc45e2d7c5a?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'knit-cardigan' AS slug, 'Women''s Knit Cardigan' AS name, 'Lightweight knit cardigan for layering through the day.' AS description, 1399.00 AS price, 2199.00 AS original_price, 'Fashion' AS category, 'CR-KNIT-CARDIGAN' AS sku, 17 AS stock, 'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'cotton-socks-pack' AS slug, 'Cotton Ankle Socks 5-Pack' AS name, 'Soft everyday ankle socks in a convenient five-pair pack.' AS description, 299.00 AS price, 499.00 AS original_price, 'Fashion' AS category, 'CR-COTTON-SOCKS-PACK' AS sku, 55 AS stock, 'https://images.unsplash.com/photo-1586350977771-b3b0ab7a6e26?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'running-shoes-mesh' AS slug, 'Breathable Mesh Running Shoes' AS name, 'Lightweight mesh running shoes with cushioned soles for daily movement.' AS description, 1999.00 AS price, 2999.00 AS original_price, 'Footwear' AS category, 'CR-RUNNING-SHOES-MESH' AS sku, 20 AS stock, 'https://images.unsplash.com/photo-1495555961986-6d4c1ecb7be3?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'womens-sports-sneakers' AS slug, 'Women''s Sports Sneakers' AS name, 'Versatile low-profile sneakers for walks and everyday outfits.' AS description, 1699.00 AS price, 2499.00 AS original_price, 'Footwear' AS category, 'CR-WOMENS-SPORTS-SNEAKERS' AS sku, 18 AS stock, 'https://images.unsplash.com/photo-1460353581641-37baddab0fa2?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'mens-formal-derby' AS slug, 'Men''s Formal Derby Shoes' AS name, 'Classic lace-up formal shoes for office wear and special occasions.' AS description, 2299.00 AS price, 3299.00 AS original_price, 'Footwear' AS category, 'CR-MENS-FORMAL-DERBY' AS sku, 13 AS stock, 'https://images.unsplash.com/photo-1614252369475-5316a6f6b6b8?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'foam-house-slippers' AS slug, 'Memory Foam House Slippers' AS name, 'Soft cushioned indoor slippers for relaxed comfort at home.' AS description, 399.00 AS price, 699.00 AS original_price, 'Footwear' AS category, 'CR-FOAM-HOUSE-SLIPPERS' AS sku, 42 AS stock, 'https://images.unsplash.com/photo-1616406432452-07bc5938759d?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'everyday-backless-clogs' AS slug, 'Everyday Comfort Clogs' AS name, 'Lightweight easy-clean clogs for home, garden and quick errands.' AS description, 599.00 AS price, 999.00 AS original_price, 'Footwear' AS category, 'CR-EVERYDAY-BACKLESS-CLOGS' AS sku, 27 AS stock, 'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'ceramic-planter-set' AS slug, 'Ceramic Mini Planter Set' AS name, 'Set of decorative ceramic planters for desks, shelves and windowsills.' AS description, 699.00 AS price, 1099.00 AS original_price, 'Home & Living' AS category, 'CR-CERAMIC-PLANTER-SET' AS sku, 19 AS stock, 'https://images.unsplash.com/photo-1485955900006-10f4d324d411?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'minimal-wall-clock' AS slug, 'Minimal Wall Clock' AS name, 'Quiet modern wall clock with a clean face for home or office.' AS description, 899.00 AS price, 1399.00 AS original_price, 'Home & Living' AS category, 'CR-MINIMAL-WALL-CLOCK' AS sku, 14 AS stock, 'https://images.unsplash.com/photo-1563861826100-9cb868fdbe1c?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'cotton-bath-towel-set' AS slug, 'Cotton Bath Towel Set' AS name, 'Soft absorbent cotton towels for everyday bathroom use.' AS description, 999.00 AS price, 1599.00 AS original_price, 'Home & Living' AS category, 'CR-COTTON-BATH-TOWEL-SET' AS sku, 23 AS stock, 'https://images.unsplash.com/photo-1600369671236-e74521d4b6ad?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'glass-food-storage-set' AS slug, 'Glass Food Storage Set' AS name, 'Reusable glass containers with lids for kitchen storage and meal prep.' AS description, 799.00 AS price, 1299.00 AS original_price, 'Home & Living' AS category, 'CR-GLASS-FOOD-STORAGE-SET' AS sku, 25 AS stock, 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'tabletop-photo-frame' AS slug, 'Wooden Tabletop Photo Frame' AS name, 'Simple wooden frame for displaying favourite photos at home.' AS description, 349.00 AS price, 599.00 AS original_price, 'Home & Living' AS category, 'CR-TABLETOP-PHOTO-FRAME' AS sku, 33 AS stock, 'https://images.unsplash.com/photo-1513519245088-0e12902e5a38?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'soft-throw-blanket' AS slug, 'Soft Textured Throw Blanket' AS name, 'Cozy lightweight throw blanket for a sofa, chair or bedroom.' AS description, 1199.00 AS price, 1899.00 AS original_price, 'Home & Living' AS category, 'CR-SOFT-THROW-BLANKET' AS sku, 16 AS stock, 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'rechargeable-night-lamp' AS slug, 'Rechargeable Bedside Night Lamp' AS name, 'Small ambient bedside lamp with a rechargeable design.' AS description, 749.00 AS price, 1199.00 AS original_price, 'Home & Living' AS category, 'CR-RECHARGEABLE-NIGHT-LAMP' AS sku, 21 AS stock, 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'niacinamide-face-serum' AS slug, 'Niacinamide Face Serum' AS name, 'Lightweight face serum for a simple daily skincare routine.' AS description, 449.00 AS price, 699.00 AS original_price, 'Beauty' AS category, 'CR-NIACINAMIDE-FACE-SERUM' AS sku, 34 AS stock, 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'gentle-body-wash' AS slug, 'Gentle Daily Body Wash' AS name, 'Everyday body wash with a fresh clean feel.' AS description, 299.00 AS price, 449.00 AS original_price, 'Beauty' AS category, 'CR-GENTLE-BODY-WASH' AS sku, 41 AS stock, 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'hair-conditioning-mask' AS slug, 'Nourishing Hair Mask' AS name, 'Wash-off conditioning hair mask for a simple weekly hair-care routine.' AS description, 499.00 AS price, 799.00 AS original_price, 'Beauty' AS category, 'CR-HAIR-CONDITIONING-MASK' AS sku, 22 AS stock, 'https://images.unsplash.com/photo-1527799820374-dcf8d9d4a388?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'makeup-brush-set' AS slug, 'Everyday Makeup Brush Set' AS name, 'Essential makeup brushes for blending and everyday application.' AS description, 599.00 AS price, 999.00 AS original_price, 'Beauty' AS category, 'CR-MAKEUP-BRUSH-SET' AS sku, 18 AS stock, 'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'body-lotion-daily' AS slug, 'Daily Moisturising Body Lotion' AS name, 'Lightweight body lotion for daily skin hydration.' AS description, 349.00 AS price, 549.00 AS original_price, 'Beauty' AS category, 'CR-BODY-LOTION-DAILY' AS sku, 37 AS stock, 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'travel-toiletry-bag' AS slug, 'Travel Toiletry Organizer' AS name, 'Compact zip pouch to organize toiletries and small travel essentials.' AS description, 499.00 AS price, 799.00 AS original_price, 'Beauty' AS category, 'CR-TRAVEL-TOILETRY-BAG' AS sku, 26 AS stock, 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'foam-roller-fitness' AS slug, 'Textured Fitness Foam Roller' AS name, 'Recovery roller for warm-ups, stretching and post-workout routines.' AS description, 899.00 AS price, 1399.00 AS original_price, 'Sports & Fitness' AS category, 'CR-FOAM-ROLLER-FITNESS' AS sku, 15 AS stock, 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'adjustable-dumbbell-5kg' AS slug, 'Adjustable Hand Weight Set' AS name, 'Compact adjustable hand weights for simple home workouts.' AS description, 1499.00 AS price, 2299.00 AS original_price, 'Sports & Fitness' AS category, 'CR-ADJUSTABLE-DUMBBELL-5KG' AS sku, 12 AS stock, 'https://images.unsplash.com/photo-1583454110551-21f2fa2afe61?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'sports-duffel-bag' AS slug, 'Sports Gym Duffel Bag' AS name, 'Roomy carry bag with space for gym clothes and daily essentials.' AS description, 999.00 AS price, 1599.00 AS original_price, 'Sports & Fitness' AS category, 'CR-SPORTS-DUFFEL-BAG' AS sku, 20 AS stock, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'yoga-block-pair' AS slug, 'Yoga Block Pair' AS name, 'Supportive foam yoga blocks for balance, stretching and home practice.' AS description, 399.00 AS price, 649.00 AS original_price, 'Sports & Fitness' AS category, 'CR-YOGA-BLOCK-PAIR' AS sku, 28 AS stock, 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'push-up-bars' AS slug, 'Ergonomic Push-Up Bars' AS name, 'Stable push-up handles designed for home strength workouts.' AS description, 549.00 AS price, 899.00 AS original_price, 'Sports & Fitness' AS category, 'CR-PUSH-UP-BARS' AS sku, 24 AS stock, 'https://images.unsplash.com/photo-1599058917212-d750089bc07e?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'sports-cap-adjustable' AS slug, 'Adjustable Sports Cap' AS name, 'Lightweight cap for outdoor walks, running and casual wear.' AS description, 399.00 AS price, 649.00 AS original_price, 'Sports & Fitness' AS category, 'CR-SPORTS-CAP-ADJUSTABLE' AS sku, 31 AS stock, 'https://images.unsplash.com/photo-1588850561407-ed78c282e89b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'weekly-planner-pad' AS slug, 'Weekly Desk Planner Pad' AS name, 'Undated weekly planner sheets to organize classes, work and tasks.' AS description, 249.00 AS price, 399.00 AS original_price, 'Books & Stationery' AS category, 'CR-WEEKLY-PLANNER-PAD' AS sku, 45 AS stock, 'https://images.unsplash.com/photo-1517842645767-c639042777db?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'watercolor-pencil-set' AS slug, 'Watercolour Pencil Set' AS name, 'Colour pencil set for sketching, journaling and creative projects.' AS description, 399.00 AS price, 649.00 AS original_price, 'Books & Stationery' AS category, 'CR-WATERCOLOR-PENCIL-SET' AS sku, 27 AS stock, 'https://images.unsplash.com/photo-1513364776144-60967b0f800f?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'a5-notebook-bundle' AS slug, 'A5 Ruled Notebook Bundle' AS name, 'Everyday ruled notebooks for class notes, lists and journaling.' AS description, 299.00 AS price, 499.00 AS original_price, 'Books & Stationery' AS category, 'CR-A5-NOTEBOOK-BUNDLE' AS sku, 50 AS stock, 'https://images.unsplash.com/photo-1531346878377-a5be20888e57?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'desk-mouse-wrist-rest' AS slug, 'Memory Foam Wrist Rest' AS name, 'Soft wrist rest pad for comfortable typing and mouse use.' AS description, 349.00 AS price, 599.00 AS original_price, 'Books & Stationery' AS category, 'CR-DESK-MOUSE-WRIST-REST' AS sku, 23 AS stock, 'https://images.unsplash.com/photo-1527814050087-3793815479db?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'document-folder-set' AS slug, 'A4 Document Folder Set' AS name, 'Reusable folders to keep study notes and papers organized.' AS description, 199.00 AS price, 349.00 AS original_price, 'Books & Stationery' AS category, 'CR-DOCUMENT-FOLDER-SET' AS sku, 38 AS stock, 'https://images.unsplash.com/photo-1455390582262-044cdead277a?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'minimalist-leather-belt' AS slug, 'Classic Faux Leather Belt' AS name, 'Versatile belt with a simple buckle for everyday outfits.' AS description, 499.00 AS price, 799.00 AS original_price, 'Accessories' AS category, 'CR-MINIMALIST-LEATHER-BELT' AS sku, 26 AS stock, 'https://images.unsplash.com/photo-1624222247344-550fb8f3bb8a?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'canvas-crossbody-bag' AS slug, 'Canvas Crossbody Sling Bag' AS name, 'Compact crossbody bag for carrying phone, wallet and daily essentials.' AS description, 799.00 AS price, 1299.00 AS original_price, 'Accessories' AS category, 'CR-CANVAS-CROSSBODY-BAG' AS sku, 19 AS stock, 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'metal-keychain-set' AS slug, 'Minimal Metal Keychain Set' AS name, 'Simple metal keychains for keys, bags and everyday carry.' AS description, 199.00 AS price, 349.00 AS original_price, 'Accessories' AS category, 'CR-METAL-KEYCHAIN-SET' AS sku, 44 AS stock, 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'everyday-hair-claw-clips' AS slug, 'Everyday Hair Claw Clip Set' AS name, 'Set of practical hair clips for quick everyday styling.' AS description, 249.00 AS price, 399.00 AS original_price, 'Accessories' AS category, 'CR-EVERYDAY-HAIR-CLAW-CLIPS' AS sku, 35 AS stock, 'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'travel-neck-pillow' AS slug, 'Memory Foam Travel Neck Pillow' AS name, 'Supportive travel pillow for comfortable journeys and long commutes.' AS description, 699.00 AS price, 1099.00 AS original_price, 'Accessories' AS category, 'CR-TRAVEL-NECK-PILLOW' AS sku, 17 AS stock, 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=900&q=85' AS image_url
) seed
LEFT JOIN products existing ON existing.slug = seed.slug
WHERE owner.email = 'cartly-demo-catalog@cartly.local'
  AND existing.id IS NULL;

INSERT INTO product_images (product_id, image_url, is_primary, display_order)
SELECT p.id, seed.image_url, TRUE, 0
FROM products p
JOIN (
SELECT 'noise-cancelling-earbuds' AS slug, 'https://images.unsplash.com/photo-1606220945770-b5b6c2c55bf1?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'usb-c-hub-7-in-1' AS slug, 'https://images.unsplash.com/photo-1625842268584-8f3296236761?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'laptop-stand-aluminium' AS slug, 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'portable-ssd-1tb' AS slug, 'https://images.unsplash.com/photo-1597872200969-2b65d56bd16b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'smartphone-tripod' AS slug, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'desk-led-light' AS slug, 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'gaming-mousepad-xl' AS slug, 'https://images.unsplash.com/photo-1615663245857-ac93bb7c39e7?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'phone-fast-charger-30w' AS slug, 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'linen-casual-shirt' AS slug, 'https://images.unsplash.com/photo-1608228088998-57828365d486?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'women-ribbed-top' AS slug, 'https://images.unsplash.com/photo-1564557287817-3785e38ec1f5?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'classic-denim-jacket' AS slug, 'https://images.unsplash.com/photo-1543076447-215ad9ba6923?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'cotton-joggers' AS slug, 'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'women-wide-leg-trousers' AS slug, 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'mens-polo-tshirt' AS slug, 'https://images.unsplash.com/photo-1625910513413-5fc45e2d7c5a?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'knit-cardigan' AS slug, 'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'cotton-socks-pack' AS slug, 'https://images.unsplash.com/photo-1586350977771-b3b0ab7a6e26?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'running-shoes-mesh' AS slug, 'https://images.unsplash.com/photo-1495555961986-6d4c1ecb7be3?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'womens-sports-sneakers' AS slug, 'https://images.unsplash.com/photo-1460353581641-37baddab0fa2?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'mens-formal-derby' AS slug, 'https://images.unsplash.com/photo-1614252369475-5316a6f6b6b8?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'foam-house-slippers' AS slug, 'https://images.unsplash.com/photo-1616406432452-07bc5938759d?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'everyday-backless-clogs' AS slug, 'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'ceramic-planter-set' AS slug, 'https://images.unsplash.com/photo-1485955900006-10f4d324d411?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'minimal-wall-clock' AS slug, 'https://images.unsplash.com/photo-1563861826100-9cb868fdbe1c?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'cotton-bath-towel-set' AS slug, 'https://images.unsplash.com/photo-1600369671236-e74521d4b6ad?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'glass-food-storage-set' AS slug, 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'tabletop-photo-frame' AS slug, 'https://images.unsplash.com/photo-1513519245088-0e12902e5a38?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'soft-throw-blanket' AS slug, 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'rechargeable-night-lamp' AS slug, 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'niacinamide-face-serum' AS slug, 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'gentle-body-wash' AS slug, 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'hair-conditioning-mask' AS slug, 'https://images.unsplash.com/photo-1527799820374-dcf8d9d4a388?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'makeup-brush-set' AS slug, 'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'body-lotion-daily' AS slug, 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'travel-toiletry-bag' AS slug, 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'foam-roller-fitness' AS slug, 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'adjustable-dumbbell-5kg' AS slug, 'https://images.unsplash.com/photo-1583454110551-21f2fa2afe61?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'sports-duffel-bag' AS slug, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'yoga-block-pair' AS slug, 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'push-up-bars' AS slug, 'https://images.unsplash.com/photo-1599058917212-d750089bc07e?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'sports-cap-adjustable' AS slug, 'https://images.unsplash.com/photo-1588850561407-ed78c282e89b?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'weekly-planner-pad' AS slug, 'https://images.unsplash.com/photo-1517842645767-c639042777db?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'watercolor-pencil-set' AS slug, 'https://images.unsplash.com/photo-1513364776144-60967b0f800f?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'a5-notebook-bundle' AS slug, 'https://images.unsplash.com/photo-1531346878377-a5be20888e57?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'desk-mouse-wrist-rest' AS slug, 'https://images.unsplash.com/photo-1527814050087-3793815479db?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'document-folder-set' AS slug, 'https://images.unsplash.com/photo-1455390582262-044cdead277a?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'minimalist-leather-belt' AS slug, 'https://images.unsplash.com/photo-1624222247344-550fb8f3bb8a?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'canvas-crossbody-bag' AS slug, 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'metal-keychain-set' AS slug, 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'everyday-hair-claw-clips' AS slug, 'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?auto=format&fit=crop&w=900&q=85' AS image_url
UNION ALL
SELECT 'travel-neck-pillow' AS slug, 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=900&q=85' AS image_url
) seed ON seed.slug = p.slug
WHERE NOT EXISTS (
    SELECT 1 FROM product_images pi WHERE pi.product_id = p.id AND pi.is_primary = TRUE
);
