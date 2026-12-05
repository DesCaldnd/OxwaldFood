import java.nio.file.Files;
import java.nio.file.Path;
import java.security.DigestInputStream;
import java.security.KeyFactory;
import java.security.MessageDigest;
import java.security.PrivateKey;
import java.security.PublicKey;
import java.security.Signature;
import java.security.spec.PKCS8EncodedKeySpec;
import java.security.spec.X509EncodedKeySpec;
import java.io.OutputStream;
import java.util.Arrays;
import java.util.Base64;

/** Signs the raw 32-byte APK SHA-256 digest with a pinned Ed25519 key. */
public final class AndroidReleaseSignature {
    private static final String DEFAULT_PUBLIC_KEY = "ecosystem/oxwaldfood-release-ed25519.b64";

    public static void main(String[] args) throws Exception {
        PublicKey trusted = readPublicKey(publicKeyPath());
        if (args.length == 3 && args[0].equals("verify")) {
            Path signature = Path.of(args[2]);
            if (Files.size(signature) != 64) {
                throw new IllegalArgumentException("The Ed25519 release signature must contain 64 bytes.");
            }
            verify(trusted, digest(Path.of(args[1])), Files.readAllBytes(signature));
            return;
        }
        if (args.length == 4 && args[0].equals("sign")) {
            PrivateKey privateKey = readPrivateKey(Path.of(args[1]));
            byte[] digest = digest(Path.of(args[2]));
            Signature signer = Signature.getInstance("Ed25519");
            signer.initSign(privateKey);
            signer.update(digest);
            byte[] signature = signer.sign();
            verify(trusted, digest, signature);
            Files.write(Path.of(args[3]), signature);
            Arrays.fill(digest, (byte) 0);
            return;
        }
        throw new IllegalArgumentException("Use verify APK SIGNATURE or sign PKCS8_PRIVATE_KEY APK SIGNATURE.");
    }

    private static Path publicKeyPath() {
        String override = System.getenv("OXWALDFOOD_RELEASE_PUBLIC_KEY_PATH");
        return Path.of(override == null || override.isEmpty() ? DEFAULT_PUBLIC_KEY : override);
    }

    private static PrivateKey readPrivateKey(Path path) throws Exception {
        byte[] encoded = decodeKey(Files.readString(path));
        try {
            return KeyFactory.getInstance("Ed25519").generatePrivate(new PKCS8EncodedKeySpec(encoded));
        } finally {
            Arrays.fill(encoded, (byte) 0);
        }
    }

    private static PublicKey readPublicKey(Path path) throws Exception {
        byte[] raw = Base64.getDecoder().decode(Files.readString(path).strip());
        if (raw.length != 32) {
            throw new IllegalArgumentException("The trusted Ed25519 public key must contain 32 raw bytes in base64.");
        }
        // RFC 8410: SubjectPublicKeyInfo prefix followed by the raw Ed25519 key.
        byte[] encoded = new byte[44];
        byte[] prefix = Base64.getDecoder().decode("MCowBQYDK2VwAyEA");
        System.arraycopy(prefix, 0, encoded, 0, prefix.length);
        System.arraycopy(raw, 0, encoded, prefix.length, raw.length);
        PublicKey key = KeyFactory.getInstance("Ed25519").generatePublic(new X509EncodedKeySpec(encoded));
        if (!Arrays.equals(key.getEncoded(), encoded)) {
            throw new IllegalArgumentException("Invalid Ed25519 public key encoding.");
        }
        return key;
    }

    private static byte[] decodeKey(String text) {
        String normalized = text
                .replace("-----BEGIN PRIVATE KEY-----", "")
                .replace("-----END PRIVATE KEY-----", "")
                .replaceAll("\\s", "");
        return Base64.getDecoder().decode(normalized);
    }

    private static byte[] digest(Path apk) throws Exception {
        MessageDigest sha256 = MessageDigest.getInstance("SHA-256");
        try (DigestInputStream input = new DigestInputStream(Files.newInputStream(apk), sha256)) {
            input.transferTo(OutputStream.nullOutputStream());
        }
        return sha256.digest();
    }

    private static void verify(PublicKey key, byte[] digest, byte[] signed) throws Exception {
        if (digest.length != 32 || signed.length != 64) {
            throw new IllegalArgumentException("Expected a raw SHA-256 digest and a 64-byte Ed25519 signature.");
        }
        Signature verifier = Signature.getInstance("Ed25519");
        verifier.initVerify(key);
        verifier.update(digest);
        if (!verifier.verify(signed)) {
            throw new IllegalArgumentException("The Ed25519 release signature does not match the raw APK digest.");
        }
    }
}
