package android.app;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.View;
public class Activity extends Context {
  public static final int MODE_PRIVATE = 0;
  protected void onCreate(Bundle b) {}
  protected void onResume() {}
  protected void onDestroy() {}
  public void setContentView(View v) {}
  public SharedPreferences getSharedPreferences(String n, int m) { return null; }
  public void startActivity(Intent i) {}
  public void recreate() {}
  public Object getSystemService(String n) { return null; }
}
