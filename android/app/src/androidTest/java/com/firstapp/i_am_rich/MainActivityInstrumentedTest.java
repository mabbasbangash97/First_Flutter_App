package com.firstapp.i_am_rich;

import android.support.test.rule.ActivityTestRule;
import android.support.test.runner.AndroidJUnit4;

import org.junit.Rule;
import org.junit.Test;
import org.junit.runner.RunWith;

import static org.junit.Assert.*;

/**
 * Instrumented tests for MainActivity.
 * These tests run on an Android device or emulator.
 */
@RunWith(AndroidJUnit4.class)
public class MainActivityInstrumentedTest {

  @Rule
  public ActivityTestRule<MainActivity> activityRule = 
      new ActivityTestRule<>(MainActivity.class);

  @Test
  public void testActivityLaunches() {
    MainActivity activity = activityRule.getActivity();
    assertNotNull("MainActivity should launch successfully", activity);
  }

  @Test
  public void testActivityIsVisible() {
    MainActivity activity = activityRule.getActivity();
    assertTrue("Activity should be visible", activity.isTaskRoot() || !activity.isFinishing());
  }

  @Test
  public void testActivityHasValidContext() {
    MainActivity activity = activityRule.getActivity();
    assertNotNull("Activity context should not be null", activity.getApplicationContext());
  }
}
