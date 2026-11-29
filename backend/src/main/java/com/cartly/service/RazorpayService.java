package com.cartly.service;

import com.cartly.entity.Order;
import com.cartly.exception.BadRequestException;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpHeaders;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientResponseException;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.math.BigDecimal;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.HexFormat;
import java.util.Map;

@Service
public class RazorpayService {
    private final String keyId;
    private final String keySecret;
    private final RestClient client = RestClient.create("https://api.razorpay.com/v1");

    public RazorpayService(@Value("\u0024{cartly.razorpay.key-id:}") String keyId,
                           @Value("\u0024{cartly.razorpay.key-secret:}") String keySecret) {
        this.keyId = keyId;
        this.keySecret = keySecret;
    }

    public Map<String, Object> createOrder(Order order) {
        requireConfigured();
        long amount = order.getTotalAmount().multiply(new BigDecimal("100")).longValueExact();
        Map<String, Object> payload = Map.of(
                "amount", amount,
                "currency", "INR",
                "receipt", order.getOrderNumber(),
                "notes", Map.of("cartlyOrderId", order.getId().toString())
        );
        try {
            Map response = client.post().uri("/orders")
                    .headers(headers -> headers.setBasicAuth(keyId, keySecret))
                    .body(payload).retrieve().body(Map.class);
            if (response == null || response.get("id") == null) {
                throw new BadRequestException("Razorpay did not return a valid order.");
            }
            return Map.of("keyId", keyId, "razorpayOrderId", response.get("id"),
                    "amount", amount, "currency", "INR");
        } catch (RestClientResponseException ex) {
            throw new BadRequestException("Unable to start Razorpay checkout. Please try again.");
        }
    }

    public boolean verifySignature(String orderId, String paymentId, String signature) {
        requireConfigured();
        try {
            Mac mac = Mac.getInstance("HmacSHA256");
            mac.init(new SecretKeySpec(keySecret.getBytes(StandardCharsets.UTF_8), "HmacSHA256"));
            byte[] digest = mac.doFinal((orderId + "|" + paymentId).getBytes(StandardCharsets.UTF_8));
            byte[] expected = HexFormat.of().formatHex(digest).getBytes(StandardCharsets.UTF_8);
            byte[] supplied = signature == null ? new byte[0] : signature.getBytes(StandardCharsets.UTF_8);
            return MessageDigest.isEqual(expected, supplied);
        } catch (Exception ex) {
            throw new BadRequestException("Payment signature verification failed.");
        }
    }

    private void requireConfigured() {
        if (keyId == null || keyId.isBlank() || keySecret == null || keySecret.isBlank()) {
            throw new BadRequestException("Online payments are not configured yet. Please choose Cash on Delivery.");
        }
    }
}
