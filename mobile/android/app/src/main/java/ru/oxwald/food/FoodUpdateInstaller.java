package ru.oxwald.food;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;

import androidx.core.content.FileProvider;

import java.io.File;
import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

final class FoodUpdateInstaller {
    private static final String APK_NAME = "OxwaldFood-android.apk";
    private static final long MAX_APK_BYTES = 256L * 1024L * 1024L;

    private FoodUpdateInstaller() {}

    static Long installedBuild(Context context, String certificateSha256) {
        if (!validCertificate(certificateSha256)) return null;
        try {
            PackageInfo installed = context.getPackageManager().getPackageInfo(
                    context.getPackageName(), signingFlags());
            if (!isTrustedSigner(signers(installed), certificateSha256)) return null;
            return versionCode(installed);
        } catch (PackageManager.NameNotFoundException ignored) {
            return null;
        }
    }

    static boolean install(Activity activity, String path, long expectedBuild,
            String expectedVersion, String certificateSha256) throws Exception {
        File archive = validate(activity, path, expectedBuild, expectedVersion,
                certificateSha256);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O
                && !activity.getPackageManager().canRequestPackageInstalls()) {
            activity.startActivity(new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                    Uri.parse("package:" + activity.getPackageName())));
            return false;
        }
        Uri uri = FileProvider.getUriForFile(
                activity, activity.getPackageName() + ".updates", archive);
        activity.startActivity(new Intent(Intent.ACTION_VIEW)
                .setDataAndType(uri, "application/vnd.android.package-archive")
                .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION));
        return true;
    }

    @SuppressWarnings("deprecation")
    private static File validate(Context context, String path, long expectedBuild,
            String expectedVersion, String certificateSha256) throws Exception {
        if (path == null || expectedBuild < 1 || expectedVersion == null
                || !validCertificate(certificateSha256)) {
            throw new IllegalArgumentException("Invalid update arguments");
        }
        File storage = new File(context.getCacheDir(), "updates/food").getCanonicalFile();
        File archive = new File(path).getCanonicalFile();
        if (!storage.equals(archive.getParentFile()) || !APK_NAME.equals(archive.getName())
                || !archive.isFile() || archive.length() < 1
                || archive.length() > MAX_APK_BYTES) {
            throw new SecurityException("APK is outside the private update cache");
        }
        int flags = signingFlags();
        PackageManager manager = context.getPackageManager();
        PackageInfo installed = manager.getPackageInfo(context.getPackageName(), flags);
        PackageInfo update = manager.getPackageArchiveInfo(archive.getPath(), flags);
        if (update == null || !"ru.oxwald.food".equals(update.packageName)
                || !context.getPackageName().equals(update.packageName)
                || versionCode(update) != expectedBuild
                || versionCode(installed) >= expectedBuild
                || !expectedVersion.equals(update.versionName)) {
            throw new IllegalArgumentException("Invalid update package or version");
        }
        Set<Signature> installedSigners = signers(installed);
        if (!isTrustedSigner(installedSigners, certificateSha256)
                || !installedSigners.equals(signers(update))) {
            throw new SecurityException("Update signed with a different Android key");
        }
        return archive;
    }

    private static boolean validCertificate(String value) {
        return value != null && value.matches("[0-9a-f]{64}");
    }

    private static boolean isTrustedSigner(Set<Signature> certificates, String expected) {
        if (certificates.size() != 1) return false;
        try {
            byte[] der = certificates.iterator().next().toByteArray();
            StringBuilder hex = new StringBuilder(64);
            for (byte value : MessageDigest.getInstance("SHA-256").digest(der)) {
                hex.append(Character.forDigit((value & 0xf0) >>> 4, 16));
                hex.append(Character.forDigit(value & 0x0f, 16));
            }
            return MessageDigest.isEqual(
                    expected.getBytes(java.nio.charset.StandardCharsets.US_ASCII),
                    hex.toString().getBytes(java.nio.charset.StandardCharsets.US_ASCII));
        } catch (GeneralSecurityException ignored) {
            return false;
        }
    }

    @SuppressWarnings("deprecation")
    private static int signingFlags() {
        return Build.VERSION.SDK_INT >= Build.VERSION_CODES.P
                ? PackageManager.GET_SIGNING_CERTIFICATES : PackageManager.GET_SIGNATURES;
    }

    @SuppressWarnings("deprecation")
    private static long versionCode(PackageInfo info) {
        return Build.VERSION.SDK_INT >= Build.VERSION_CODES.P
                ? info.getLongVersionCode() : info.versionCode;
    }

    @SuppressWarnings("deprecation")
    private static Set<Signature> signers(PackageInfo info) {
        Signature[] signatures = Build.VERSION.SDK_INT >= Build.VERSION_CODES.P
                ? (info.signingInfo == null ? null : info.signingInfo.getApkContentsSigners())
                : info.signatures;
        return signatures == null ? Collections.emptySet()
                : new HashSet<>(Arrays.asList(signatures));
    }
}
