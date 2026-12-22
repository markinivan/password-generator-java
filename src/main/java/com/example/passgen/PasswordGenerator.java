package com.example.passgen;

import java.security.SecureRandom;

public class PasswordGenerator {
    private static final String LOWER = "abcdefghijklmnopqrstuvwxyz";
    private static final String UPPER = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    private static final String DIGITS = "0123456789";
    private static final String SPECIAL = "!@#$%^&*()-_=+[]{}";

    private final SecureRandom rnd = new SecureRandom();

    public String generate(int length, boolean useUpper, boolean useDigits, boolean useSpecial) {
        if (length < 4) throw new IllegalArgumentException("length must be >= 4");
        String alphabet = LOWER;
        if (useUpper)   alphabet += UPPER;
        if (useDigits)  alphabet += DIGITS;
        if (useSpecial) alphabet += SPECIAL;
        StringBuilder sb = new StringBuilder(length);
        for (int i = 0; i < length; i++) {
            sb.append(alphabet.charAt(rnd.nextInt(alphabet.length())));
        }
        return sb.toString();
    }
}