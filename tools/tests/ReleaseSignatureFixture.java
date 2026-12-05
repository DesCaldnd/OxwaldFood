import java.nio.file.Files;
import java.nio.file.Path;
import java.security.KeyPairGenerator;
import java.security.spec.ECGenParameterSpec;
import java.util.Base64;

/** Generates disposable keys only in the caller-provided code-rules-tools directory. */
public final class ReleaseSignatureFixture {
    public static void main(String[] args) throws Exception {
        Path tool = Path.of(args[0]);
        Path directory = Path.of(args[1]);
        var generator = KeyPairGenerator.getInstance("Ed25519");
        var pair = generator.generateKeyPair();
        byte[] publicSpki = pair.getPublic().getEncoded();
        byte[] rawPublic = new byte[32];
        System.arraycopy(publicSpki, publicSpki.length - 32, rawPublic, 0, 32);
        Path publicKey = directory.resolve("public.b64");
        Path privateKey = directory.resolve("private.pem");
        Path apk = directory.resolve("OxwaldFood-android.apk");
        Path signature = directory.resolve("OxwaldFood-android.apk.sig");
        Files.writeString(publicKey, Base64.getEncoder().encodeToString(rawPublic) + "\n");
        String pem = "-----BEGIN PRIVATE KEY-----\n" + Base64.getMimeEncoder(64, new byte[]{'\n'})
                .encodeToString(pair.getPrivate().getEncoded()) + "\n-----END PRIVATE KEY-----\n";
        Files.writeString(privateKey, pem);
        Files.write(apk, new byte[]{1, 2, 3, 4});
        run(tool, directory, publicKey, "sign", privateKey.toString(), apk.toString(), signature.toString());
        run(tool, directory, publicKey, "verify", apk.toString(), signature.toString());
        Files.write(apk, new byte[]{1, 2, 3, 5});
        if (run(tool, directory, publicKey, "verify", apk.toString(), signature.toString()) == 0) {
            throw new AssertionError("Tampered APK was accepted");
        }
    }

    private static int run(Path tool, Path directory, Path publicKey, String... arguments) throws Exception {
        String[] command = new String[arguments.length + 2];
        command[0] = "java";
        command[1] = tool.toString();
        System.arraycopy(arguments, 0, command, 2, arguments.length);
        ProcessBuilder builder = new ProcessBuilder(command).redirectErrorStream(true);
        builder.environment().put("OXWALDFOOD_RELEASE_PUBLIC_KEY_PATH", publicKey.toString());
        Process process = builder.start();
        process.getInputStream().transferTo(System.out);
        return process.waitFor();
    }
}
