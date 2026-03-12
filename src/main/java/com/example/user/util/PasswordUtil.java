package main.java.com.example.user.util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Base64;

/**
 * 密码加密工具类
 */
public class PasswordUtil {
    
    /**
     * 使用SHA-256加密密码
     */
    public static String encrypt(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(password.getBytes());
            return Base64.getEncoder().encodeToString(hash);
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("密码加密失败", e);
        }
    }
    
    /**
     * 验证密码
     */
    public static boolean verify(String inputPassword, String storedPassword) {
        String encryptedInput = encrypt(inputPassword);
        return encryptedInput.equals(storedPassword);
    }
    
    /**
     * 生成简单的密码（用于测试）
     */
    public static String generateSimpleHash(String password) {
        // 简单哈希，实际项目中应该使用更安全的加密方式
        return "hash_" + password.hashCode();
    }
    
    /**
     * 验证简单密码
     */
    public static boolean verifySimple(String inputPassword, String storedPassword) {
        String generated = generateSimpleHash(inputPassword);
        return generated.equals(storedPassword);
    }
}