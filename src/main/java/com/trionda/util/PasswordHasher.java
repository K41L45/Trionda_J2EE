package com.trionda.util;

import com.password4j.Argon2Function;
import com.password4j.Password;
import com.password4j.types.Argon2;

public final class PasswordHasher {

    private static final Argon2Function ARGON2ID =
            Argon2Function.getInstance(19 * 1024, 2, 1, 32, Argon2.ID);

    private PasswordHasher() {
    }

    public static String hash(String password) {
        return Password.hash(password)
                .addRandomSalt(16)
                .with(ARGON2ID)
                .getResult();
    }

    public static boolean verify(String password, String storedHash) {
        if (password == null || storedHash == null || !storedHash.startsWith("$argon2id$")) {
            return false;
        }
        return Password.check(password, storedHash).with(ARGON2ID);
    }
}
