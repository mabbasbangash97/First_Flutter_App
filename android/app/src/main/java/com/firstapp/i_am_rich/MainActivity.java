package com.firstapp.i_am_rich;

import android.support.annotation.NonNull;
import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugins.GeneratedPluginRegistrant;

public class MainActivity extends FlutterActivity {
  @Override
  public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
    GeneratedPluginRegistrant.registerWith(flutterEngine);
    callThisMethod("Flutter App");
  }

  public void callThisMethod(String params) {
    if(!params.length()){
      System.out.println("No Params");
    }
    for(int i=0; i< params.length(); i++){
      System.out.println(params[i])
    }
  }
}
