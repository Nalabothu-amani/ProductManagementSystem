package com.demo.util;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class PasswordUtil {

    // Private constructor to prevent object creation
    private PasswordUtil() {

    }

    /**
     * Encrypts a password using SHA-256 algorithm.
     *
     * @param password Plain text password
     * @return Encrypted password (Hex String)
     */
    public static String encryptPassword(String password) {

        if (password == null || password.trim().isEmpty()) {
            return null;
        }

        try {

            MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");

            byte[] hashBytes = messageDigest.digest(password.getBytes(StandardCharsets.UTF_8));

            StringBuilder encryptedPassword = new StringBuilder();

            for (byte b : hashBytes) {

                encryptedPassword.append(String.format("%02x", b));

            }

            return encryptedPassword.toString();

        } catch (NoSuchAlgorithmException e) {

            throw new RuntimeException("Error while encrypting password", e);

        }
    }

    /**
     * Verifies whether the entered password matches the stored encrypted password.
     *
     * @param plainPassword Plain password entered by the user
     * @param encryptedPassword Password stored in database
     * @return true if passwords match, otherwise false
     */
    public static boolean verifyPassword(String plainPassword, String encryptedPassword) {

        String encryptedInput = encryptPassword(plainPassword);

        return encryptedInput != null && encryptedInput.equals(encryptedPassword);

    }

}