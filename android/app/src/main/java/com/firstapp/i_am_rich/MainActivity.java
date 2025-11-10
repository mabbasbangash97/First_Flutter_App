package com.firstapp.i_am_rich;

import android.content.Intent;
import android.os.Bundle;
import android.util.Log;
import android.view.WindowManager;

import androidx.annotation.NonNull;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugins.GeneratedPluginRegistrant;

public class MainActivity extends FlutterActivity {

  private static final String TAG = "MainActivity";
  private static final String CHANNEL = "com.firstapp.i_am_rich/random";

  @Override
  protected void onCreate(Bundle savedInstanceState) {
    super.onCreate(savedInstanceState);

    // Random change: prevent screenshots / screen recording for this Activity
    getWindow().setFlags(
        WindowManager.LayoutParams.FLAG_SECURE,
        WindowManager.LayoutParams.FLAG_SECURE
    );

    Log.d(TAG, "onCreate: Activity created with FLAG_SECURE.");
  }

  @Override
  public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
    super.configureFlutterEngine(flutterEngine);
    // Keep explicit registration (some older plugin setups still use it)
    GeneratedPluginRegistrant.registerWith(flutterEngine);

    // Random addition: a tiny native bridge with two sample methods
    new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL)
        .setMethodCallHandler((call, result) -> {
          switch (call.method) {
            case "ping":
              result.success("pong");
              break;
            case "now":
              result.success(System.currentTimeMillis());
              break;
            case "sumTo": {
              int n = call.argument("n") == null ? 0 : call.<Integer>argument("n");
              result.success(sumTo(n));
              break;
            }
            default:
              result.notImplemented();
          }
        });

    Log.d(TAG, "configureFlutterEngine: MethodChannel initialized on " + CHANNEL);
  }

  @Override
  protected void onNewIntent(@NonNull Intent intent) {
    super.onNewIntent(intent);
    setIntent(intent);
    Log.d(TAG, "onNewIntent: Received new intent with data=" + intent.getDataString());
  }

  @Override
  protected void onPostResume() {
    super.onPostResume();
    Log.d(TAG, "onPostResume: App resumed.");
  }

  // Random helper method: simple sum 0..n
  private int sumTo(int n) {
    int s = 0;
    for (int i = 0; i <= n; i++) s += i;
    return s;
  }
}
