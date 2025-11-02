package com.firstapp.i_am_rich;

import androidx.annotation.NonNull;
import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;

public class MainActivity extends FlutterActivity {
    private static final String CHANNEL = "com.firstapp.i_am_rich/native";

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);

        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL)
            .setMethodCallHandler(
                (call, result) -> {
                    if (call.method.equals("getNativeMessage")) {
                        String message = getNativeMessage();
                        result.success(message);
                    } else {
                        result.notImplemented();
                    }
                }
            );
    }

    private String getNativeMessage() {
        return "Hello from Android Native Code!";
    }
}
