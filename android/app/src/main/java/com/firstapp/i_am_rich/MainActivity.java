package com.firstapp.i_am_rich;

import android.os.Bundle;
import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugins.GeneratedPluginRegistrant;
import android.util.Log;

public class MainActivity extends FlutterActivity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        // Added log message for debugging
        Log.d("MainActivity", "App is starting...");
    }

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);
        GeneratedPluginRegistrant.registerWith(flutterEngine);
        // Added a custom log message
        Log.d("MainActivity", "Flutter Engine Configured");
    }

    // Added a new custom method for logging
    private void customLogMethod() {
        Log.i("MainActivity", "Custom log method called");
    }
}
