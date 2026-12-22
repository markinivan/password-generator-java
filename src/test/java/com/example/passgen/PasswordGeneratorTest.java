package com.example.passgen;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class PasswordGeneratorTest {
    private final PasswordGenerator gen = new PasswordGenerator();

    @Test
    void generatesRequestedLength() {
        assertEquals(12, gen.generate(12, true, true, true).length());
    }

    @Test
    void throwsOnTooShort() {
        assertThrows(IllegalArgumentException.class,
                     () -> gen.generate(3, true, true, true));
    }

    @Test
    void onlyLowercaseWhenAllOff() {
        String p = gen.generate(50, false, false, false);
        assertTrue(p.matches("[a-z]+"));
    }
}