package com.cartly.config;

import com.cartly.entity.Product;
import com.cartly.entity.ProductImage;
import com.cartly.entity.ProductModerationStatus;
import com.cartly.entity.User;
import com.cartly.entity.UserRole;
import com.cartly.entity.UserStatus;
import com.cartly.repository.ProductRepository;
import com.cartly.repository.UserRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

/**
 * Seeds real database-backed sample listings for a fresh Passu demo deployment.
 * Set PASSU_DEMO_CATALOG_ENABLED=false to disable this demo catalogue.
 */
@Component
public class DemoCatalogStartupRunner implements ApplicationRunner {

    private static final Logger log = LoggerFactory.getLogger(DemoCatalogStartupRunner.class);
    private static final String DEMO_SELLER_EMAIL = "demo.seller@passu.local";

    private final UserRepository userRepository;
    private final ProductRepository productRepository;
    private final PasswordEncoder passwordEncoder;

    @Value("${passu.demo.catalog.enabled:true}")
    private boolean enabled;

    public DemoCatalogStartupRunner(
            UserRepository userRepository,
            ProductRepository productRepository,
            PasswordEncoder passwordEncoder
    ) {
        this.userRepository = userRepository;
        this.productRepository = productRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    @Transactional
    public void run(ApplicationArguments args) {
        if (!enabled) {
            log.info("Passu demo catalogue seeding is disabled.");
            return;
        }

        User seller = userRepository.findByEmail(DEMO_SELLER_EMAIL).orElseGet(() ->
                userRepository.save(new User(
                        DEMO_SELLER_EMAIL,
                        passwordEncoder.encode(UUID.randomUUID().toString()),
                        "Passu Demo Store",
                        UserRole.SELLER,
                        UserStatus.ACTIVE
                ))
        );

        List<DemoProduct> catalogue = List.of(
                new DemoProduct("Wireless Bluetooth Headphones", "electronics", "1299.00", "1999.00", "PASSU-DEMO-001", 24, "Comfortable over-ear wireless headphones for music, calls and everyday listening.", "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Smart Fitness Watch", "electronics", "2499.00", "3499.00", "PASSU-DEMO-002", 18, "A lightweight fitness watch for daily activity, workouts and notifications.", "https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Classic Everyday Sneakers", "fashion", "1899.00", "2599.00", "PASSU-DEMO-003", 32, "Versatile everyday sneakers designed for casual outfits and comfortable walks.", "https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Minimal Leather Backpack", "fashion", "1599.00", "2299.00", "PASSU-DEMO-004", 15, "A clean, roomy backpack for commuting, college and weekend use.", "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Everyday Ceramic Coffee Mug Set", "home", "499.00", "799.00", "PASSU-DEMO-005", 40, "A set of simple ceramic mugs for coffee, tea and a relaxed morning routine.", "https://images.unsplash.com/photo-1514228742587-6b1558fcca3d?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Modern Desk Lamp", "home", "899.00", "1299.00", "PASSU-DEMO-006", 20, "A compact desk lamp for study tables, workspaces and bedside reading.", "https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Insulated Stainless Steel Bottle", "home", "599.00", "899.00", "PASSU-DEMO-007", 35, "A reusable insulated bottle for carrying water to class, work or the gym.", "https://images.unsplash.com/photo-1602143407151-7111542de6e8?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Skincare Essentials Kit", "beauty", "999.00", "1499.00", "PASSU-DEMO-008", 16, "A simple skincare starter kit for a daily personal-care routine.", "https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Classic Sunglasses", "fashion", "699.00", "1099.00", "PASSU-DEMO-009", 28, "Classic everyday sunglasses with a versatile, easy-to-style frame.", "https://images.unsplash.com/photo-1511499767150-a48a237f0083?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Portable Bluetooth Speaker", "electronics", "1199.00", "1799.00", "PASSU-DEMO-010", 22, "A compact portable speaker for podcasts, playlists and small gatherings.", "https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Yoga Mat", "sports", "799.00", "1199.00", "PASSU-DEMO-011", 26, "A supportive exercise mat for stretching, yoga and home workouts.", "https://images.unsplash.com/photo-1592432678016-e910b452f9a2?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Travel Weekender Bag", "fashion", "1399.00", "1999.00", "PASSU-DEMO-012", 14, "A practical weekender bag for short trips and overnight stays.", "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Mechanical Gaming Keyboard", "electronics", "2199.00", "2999.00", "PASSU-DEMO-013", 12, "A responsive keyboard for everyday typing, study and gaming setups.", "https://images.unsplash.com/photo-1587829741301-dc798b83add3?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Soft Cotton Cushion Cover Set", "home", "449.00", "699.00", "PASSU-DEMO-014", 30, "A set of soft cushion covers to refresh a sofa, chair or bedroom.", "https://images.unsplash.com/photo-1584100936595-c0654b55a2e2?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Running Sports Shoes", "sports", "1999.00", "2799.00", "PASSU-DEMO-015", 19, "Lightweight sports shoes for daily walks, jogging and active routines.", "https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=900&q=85"),
                new DemoProduct("Wireless Computer Mouse", "electronics", "549.00", "899.00", "PASSU-DEMO-016", 42, "A compact wireless mouse for laptops, desktops and everyday productivity.", "https://images.unsplash.com/photo-1527814050087-3793815479db?auto=format&fit=crop&w=900&q=85")
        );

        int inserted = 0;
        for (DemoProduct item : catalogue) {
            String slug = "demo-" + item.sku().toLowerCase();
            if (productRepository.existsBySlug(slug) || productRepository.existsBySku(item.sku())) {
                continue;
            }

            Product product = new Product();
            product.setSeller(seller);
            product.setName(item.name());
            product.setSlug(slug);
            product.setDescription(item.description());
            product.setPrice(new BigDecimal(item.price()));
            product.setOriginalPrice(new BigDecimal(item.originalPrice()));
            product.setCategory(item.category());
            product.setSku(item.sku());
            product.setStock(item.stock());
            product.setModerationStatus(ProductModerationStatus.APPROVED);
            product.addImage(new ProductImage(item.imageUrl(), true, 0));
            productRepository.save(product);
            inserted++;
        }

        log.info("Passu demo catalogue ready: {} new products added.", inserted);
    }

    private record DemoProduct(
            String name, String category, String price, String originalPrice,
            String sku, int stock, String description, String imageUrl
    ) {}
}
