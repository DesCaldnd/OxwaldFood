package ru.oxwald.food;

import android.content.Intent;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;

public final class MainActivity extends FlutterActivity {
    private static final String CREDENTIALS = "ru.oxwald.food/credentials";
    private static final String ACTIONS = "ru.oxwald.food/actions";
    private static final String UPDATES = "ru.oxwald.food/updates";
    private MethodChannel credentialsChannel;
    private MethodChannel actionChannel;
    private MethodChannel updatesChannel;
    private String initialAction;
    private FoodSsoBridge sso;
    private FoodPasskeyBridge passkeys;

    @Override
    public void configureFlutterEngine(FlutterEngine engine) {
        super.configureFlutterEngine(engine);
        initialAction = actionFromIntent(getIntent());
        passkeys = new FoodPasskeyBridge(this);
        credentialsChannel = new MethodChannel(
                engine.getDartExecutor().getBinaryMessenger(), CREDENTIALS);
        credentialsChannel.setMethodCallHandler(this::handleCredentialCall);
        actionChannel = new MethodChannel(
                engine.getDartExecutor().getBinaryMessenger(), ACTIONS);
        actionChannel.setMethodCallHandler(this::handleActionCall);
        updatesChannel = new MethodChannel(
                engine.getDartExecutor().getBinaryMessenger(), UPDATES);
        updatesChannel.setMethodCallHandler(this::handleUpdateCall);
        sso = new FoodSsoBridge(this, engine.getDartExecutor().getBinaryMessenger());
    }

    private void handleUpdateCall(MethodCall call, MethodChannel.Result result) {
        try {
            switch (call.method) {
                case "foodBuildNumber":
                    result.success(FoodUpdateInstaller.installedBuild(
                            this, call.argument("certificate")));
                    break;
                case "installFoodUpdate":
                    Number build = call.argument("build");
                    if (build == null) throw new IllegalArgumentException("Missing build");
                    result.success(FoodUpdateInstaller.install(this,
                            call.argument("path"), build.longValue(),
                            call.argument("version"), call.argument("certificate")));
                    break;
                default:
                    result.notImplemented();
            }
        } catch (Exception error) {
            result.error("update_rejected", error.getMessage(), null);
        }
    }

    private void handleCredentialCall(MethodCall call, MethodChannel.Result result) {
        switch (call.method) {
            case "authenticatePasskey":
                passkeys.authenticate(call.argument("options"),
                        Boolean.TRUE.equals(call.argument("immediate")), result);
                break;
            case "cancelPasskey":
                passkeys.cancel();
                result.success(null);
                break;
            default:
                result.notImplemented();
        }
    }

    private void handleActionCall(MethodCall call, MethodChannel.Result result) {
        if ("getInitialAction".equals(call.method)) {
            result.success(initialAction);
            initialAction = null;
        } else {
            result.notImplemented();
        }
    }

    private String actionFromIntent(Intent intent) {
        if (intent == null || intent.getData() == null) return null;
        if (!"oxwald-food".equals(intent.getData().getScheme())) return null;
        return intent.getDataString();
    }

    @Override
    public void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        String action = actionFromIntent(intent);
        if (action == null) return;
        if (actionChannel != null) {
            actionChannel.invokeMethod("openAction", action);
        } else {
            initialAction = action;
        }
    }

    @Override
    @SuppressWarnings("deprecation")
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (sso != null) sso.onActivityResult(requestCode, resultCode, data);
    }

    @Override
    public void cleanUpFlutterEngine(FlutterEngine engine) {
        if (passkeys != null) passkeys.cancel();
        if (sso != null) sso.close();
        if (credentialsChannel != null) credentialsChannel.setMethodCallHandler(null);
        if (actionChannel != null) actionChannel.setMethodCallHandler(null);
        if (updatesChannel != null) updatesChannel.setMethodCallHandler(null);
        passkeys = null;
        sso = null;
        credentialsChannel = null;
        actionChannel = null;
        updatesChannel = null;
        super.cleanUpFlutterEngine(engine);
    }
}
