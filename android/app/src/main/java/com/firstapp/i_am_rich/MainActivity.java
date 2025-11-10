package com.firstapp.i_am_rich;

import android.support.annotation.NonNull;
import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugins.GeneratedPluginRegistrant;

public class MainActivity extends FlutterActivity {
  @Override
  public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
    GeneratedPluginRegistrant.registerWith(flutterEngine);
    warkaDang('Check');
  }
   public void warkaDang(String warkaDang123) {
    String called = callMe();
    System.out.println(called + warkaDang123);
  }

   public string callMe() {
    return 'Warka Dangggg!';
  }
}
