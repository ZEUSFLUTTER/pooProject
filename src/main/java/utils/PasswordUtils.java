package utils;

import org.mindrot.jbcrypt.BCrypt;

/**
 * Utilitaire pour le hachage sécurisé des mots de passe.
 * Utilise BCrypt (sel automatique, résistant aux attaques brute-force).
 *
 * MIGRATION depuis SHA-256 :
 *   - Les anciens hashes SHA-256 (ne commencent PAS par "$2a$")
 *     sont détectés automatiquement en fallback.
 *   - A la prochaine connexion réussie, re-hacher en BCrypt.
 */
public class PasswordUtils {

    private static final int BCRYPT_ROUNDS = 10;

    public static String hashPassword(String password) {
        if (password == null || password.isEmpty()) {
            throw new IllegalArgumentException("Le mot de passe ne peut pas etre vide");
        }
        return BCrypt.hashpw(password, BCrypt.gensalt(BCRYPT_ROUNDS));
    }

    public static boolean verifyPassword(String password, String storedHash) {
        if (password == null || storedHash == null) return false;
        try {
            if (storedHash.startsWith("$2a$") || storedHash.startsWith("$2b$")) {
                return BCrypt.checkpw(password, storedHash);
            } else {
                return sha256Legacy(password).equals(storedHash);
            }
        } catch (Exception e) {
            return false;
        }
    }

    public static boolean isBcryptHash(String storedHash) {
        return storedHash != null &&
               (storedHash.startsWith("$2a$") || storedHash.startsWith("$2b$"));
    }

    private static String sha256Legacy(String password) {
        try {
            java.security.MessageDigest digest =
                java.security.MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest(password.getBytes(java.nio.charset.StandardCharsets.UTF_8));
            StringBuilder hex = new StringBuilder();
            for (byte b : hash) {
                String h = Integer.toHexString(0xff & b);
                if (h.length() == 1) hex.append('0');
                hex.append(h);
            }
            return hex.toString();
        } catch (java.security.NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 non disponible", e);
        }
    }
}
