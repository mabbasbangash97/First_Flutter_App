package com.firstapp.i_am_rich;

import org.junit.Before;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;

import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.embedding.engine.dart.DartExecutor;
import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;

import static org.junit.Assert.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.*;

import java.util.Map;

/**
 * Unit tests for MainActivity.
 * These tests use Robolectric to test Android components.
 */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 28)
public class MainActivityTest {

  private MainActivity activity;

  @Mock
  private FlutterEngine mockFlutterEngine;

  @Mock
  private DartExecutor mockDartExecutor;

  @Mock
  private BinaryMessenger mockBinaryMessenger;

  @Before
  public void setUp() {
    MockitoAnnotations.initMocks(this);
    activity = Robolectric.buildActivity(MainActivity.class).create().get();
    
    // Set up mock chain for Flutter engine
    when(mockFlutterEngine.getDartExecutor()).thenReturn(mockDartExecutor);
    when(mockDartExecutor.getBinaryMessenger()).thenReturn(mockBinaryMessenger);
  }

  @Test
  public void testActivityNotNull() {
    assertNotNull("MainActivity should not be null", activity);
  }

  @Test
  public void testConfigureFlutterEngine() {
    // Test that configureFlutterEngine sets up the method channel
    activity.configureFlutterEngine(mockFlutterEngine);
    
    // Verify that the binary messenger was accessed for channel setup
    verify(mockFlutterEngine, atLeastOnce()).getDartExecutor();
  }

  @Test
  public void testGetDeviceInfoReturnsValidData() {
    // Use reflection to call private method
    try {
      java.lang.reflect.Method method = MainActivity.class.getDeclaredMethod("getDeviceInfo");
      method.setAccessible(true);
      
      @SuppressWarnings("unchecked")
      Map<String, String> deviceInfo = (Map<String, String>) method.invoke(activity);
      
      assertNotNull("Device info should not be null", deviceInfo);
      assertTrue("Device info should contain manufacturer", deviceInfo.containsKey("manufacturer"));
      assertTrue("Device info should contain model", deviceInfo.containsKey("model"));
      assertTrue("Device info should contain version", deviceInfo.containsKey("version"));
      assertTrue("Device info should contain sdkInt", deviceInfo.containsKey("sdkInt"));
      
      assertNotNull("Manufacturer should not be null", deviceInfo.get("manufacturer"));
      assertNotNull("Model should not be null", deviceInfo.get("model"));
      assertNotNull("Version should not be null", deviceInfo.get("version"));
      assertNotNull("SDK int should not be null", deviceInfo.get("sdkInt"));
    } catch (Exception e) {
      fail("Failed to invoke getDeviceInfo: " + e.getMessage());
    }
  }

  @Test
  public void testGetPlatformVersionReturnsValidString() {
    // Use reflection to call private method
    try {
      java.lang.reflect.Method method = MainActivity.class.getDeclaredMethod("getPlatformVersion");
      method.setAccessible(true);
      
      String platformVersion = (String) method.invoke(activity);
      
      assertNotNull("Platform version should not be null", platformVersion);
      assertTrue("Platform version should start with 'Android'", platformVersion.startsWith("Android"));
    } catch (Exception e) {
      fail("Failed to invoke getPlatformVersion: " + e.getMessage());
    }
  }

  @Test
  public void testGetAppNameReturnsValidString() {
    // Use reflection to call private method
    try {
      java.lang.reflect.Method method = MainActivity.class.getDeclaredMethod("getAppName");
      method.setAccessible(true);
      
      String appName = (String) method.invoke(activity);
      
      assertNotNull("App name should not be null", appName);
      assertFalse("App name should not be empty", appName.isEmpty());
    } catch (Exception e) {
      fail("Failed to invoke getAppName: " + e.getMessage());
    }
  }
}
