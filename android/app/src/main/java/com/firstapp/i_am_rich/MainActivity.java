package com.firstapp.i_am_rich;

import android.os.Build;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.util.Log;
import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugins.GeneratedPluginRegistrant;

import java.util.HashMap;
import java.util.Map;

public class MainActivity extends FlutterActivity {
  private static final String TAG = "MainActivity";
  private static final String CHANNEL = "com.firstapp.i_am_rich/platform_info";

  @Override
  protected void onCreate(Bundle savedInstanceState) {
    super.onCreate(savedInstanceState);
    Log.d(TAG, "onCreate: MainActivity created");
  }

  @Override
  protected void onResume() {
    super.onResume();
    Log.d(TAG, "onResume: MainActivity resumed");
  }

  @Override
  protected void onPause() {
    super.onPause();
    Log.d(TAG, "onPause: MainActivity paused");
  }

  @Override
  public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
    GeneratedPluginRegistrant.registerWith(flutterEngine);
    setupMethodChannel(flutterEngine);
  }

  private void setupMethodChannel(@NonNull FlutterEngine flutterEngine) {
    new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL)
        .setMethodCallHandler((call, result) -> {
          switch (call.method) {
            case "getDeviceInfo":
              result.success(getDeviceInfo());
              break;
            case "getPlatformVersion":
              result.success(getPlatformVersion());
              break;
            case "getAppName":
              result.success(getAppName());
              break;
            default:
              result.notImplemented();
              break;
          }
        });
    Log.d(TAG, "setupMethodChannel: Method channel configured");
  }

  private Map<String, String> getDeviceInfo() {
    Map<String, String> deviceInfo = new HashMap<>();
    deviceInfo.put("manufacturer", Build.MANUFACTURER);
    deviceInfo.put("model", Build.MODEL);
    deviceInfo.put("version", Build.VERSION.RELEASE);
    deviceInfo.put("sdkInt", String.valueOf(Build.VERSION.SDK_INT));
    Log.d(TAG, "getDeviceInfo: Retrieved device information");
    return deviceInfo;
  }

  private String getPlatformVersion() {
    String version = "Android " + Build.VERSION.RELEASE;
    Log.d(TAG, "getPlatformVersion: " + version);
    return version;
  }

  private String getAppName() {
    String appName = getApplicationContext().getApplicationInfo().loadLabel(getPackageManager()).toString();
    Log.d(TAG, "getAppName: " + appName);
    return appName;
  }
}
