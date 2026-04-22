package utils;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import com.google.zxing.MultiFormatWriter;
import com.google.zxing.client.j2se.MatrixToImageWriter;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.qrcode.decoder.ErrorCorrectionLevel;

import java.io.ByteArrayOutputStream;
import java.util.EnumMap;
import java.util.Map;

/**
 * Génère des QR codes PNG en mémoire via ZXing.
 * Le contenu encodé est la référence unique du ticket.
 * Un HMAC-SHA256 est concaténé pour empêcher la falsification.
 */
public class QRCodeGenerator {

    /**
     * Clé secrète HMAC — à externaliser en variable d'environnement en production.
     * Valeur par défaut pour développement.
     */
    private static final String HMAC_KEY =
        System.getenv("QR_HMAC_KEY") != null
            ? System.getenv("QR_HMAC_KEY")
            : "EventPlatform_Secret_2025_GLSI";

    /**
     * Génère un QR code PNG pour la référence donnée.
     * Contenu encodé : "reference|HMAC-SHA256(reference)"
     *
     * @param reference  La référence unique du ticket (UUID)
     * @param taille     Largeur/hauteur du QR en pixels (ex: 300)
     * @return           Tableau d'octets du PNG
     * @throws Exception En cas d'erreur de génération
     */
    public static byte[] generer(String reference, int taille) throws Exception {
        String signature = hmacSha256(reference, HMAC_KEY);
        String contenu = reference + "|" + signature;

        Map<EncodeHintType, Object> hints = new EnumMap<>(EncodeHintType.class);
        hints.put(EncodeHintType.ERROR_CORRECTION, ErrorCorrectionLevel.H);
        hints.put(EncodeHintType.CHARACTER_SET, "UTF-8");
        hints.put(EncodeHintType.MARGIN, 2);

        BitMatrix matrix = new MultiFormatWriter()
            .encode(contenu, BarcodeFormat.QR_CODE, taille, taille, hints);

        ByteArrayOutputStream out = new ByteArrayOutputStream();
        MatrixToImageWriter.writeToStream(matrix, "PNG", out);
        return out.toByteArray();
    }

    /**
     * Valide le contenu scanné d'un QR code.
     * Retourne la référence du ticket si valide, null sinon.
     *
     * @param contenuScan Contenu brut lu par le scanner
     * @return La référence du ticket ou null si signature invalide
     */
    public static String validerEtExtraireReference(String contenuScan) {
        if (contenuScan == null || !contenuScan.contains("|")) return null;
        String[] parts = contenuScan.split("\\|", 2);
        if (parts.length != 2) return null;

        String reference = parts[0];
        String sigRecue  = parts[1];

        try {
            String sigAttendue = hmacSha256(reference, HMAC_KEY);
            return sigAttendue.equals(sigRecue) ? reference : null;
        } catch (Exception e) {
            return null;
        }
    }

    /**
     * Convertit un tableau d'octets PNG en chaîne Base64
     * pour affichage inline dans les pages XHTML.
     */
    public static String toBase64(byte[] pngBytes) {
        return java.util.Base64.getEncoder().encodeToString(pngBytes);
    }

    // ---- HMAC-SHA256 ----
    private static String hmacSha256(String data, String key) throws Exception {
        javax.crypto.Mac mac = javax.crypto.Mac.getInstance("HmacSHA256");
        mac.init(new javax.crypto.spec.SecretKeySpec(
            key.getBytes(java.nio.charset.StandardCharsets.UTF_8), "HmacSHA256"));
        byte[] raw = mac.doFinal(data.getBytes(java.nio.charset.StandardCharsets.UTF_8));
        return java.util.Base64.getUrlEncoder().withoutPadding().encodeToString(raw);
    }
}
