package android.content;
import java.io.File;
public class Context {
  public static final int MODE_PRIVATE = 0;
  public static final String POWER_SERVICE = "power";
  public static final String ALARM_SERVICE = "alarm";
  public File getExternalFilesDir(String t) { return null; }
  public File getFilesDir() { return null; }
  public android.content.res.Resources getResources() { return null; }
  public void startActivity(Intent i) {}
  public void sendBroadcast(Intent i) {}
  public Object getSystemService(String name) { return null; }
  public String getPackageName() { return ""; }
  public android.content.res.AssetManager getAssets() { return null; }
}
