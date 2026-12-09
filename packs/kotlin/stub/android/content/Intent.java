package android.content;
public class Intent {
  public Intent() {}
  public Intent(Context c, Class<?> cls) {}
  public Intent(String action) {}
  public Intent setData(android.net.Uri data) { return this; }
  public Intent setPackage(String pkg) { return this; }
  public Intent setAction(String action) { return this; }
  public String getAction() { return null; }
  public String getStringExtra(String name) { return null; }
  public Intent putExtra(String name, int value) { return this; }
  public Intent addFlags(int flags) { return this; }
  public Intent putExtra(String name, boolean value) { return this; }
  public Intent putExtra(String name, String value) { return this; }
  public static final String ACTION_VIEW = "android.intent.action.VIEW";
  public static final String ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS = "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS";
  public static final String ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS = "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS";
  public static final int FLAG_ACTIVITY_NEW_TASK = 0x10000000;
  public static final int FLAG_ACTIVITY_REORDER_TO_FRONT = 0x00020000;
  public static final int FLAG_ACTIVITY_CLEAR_TASK = 0x00008000;
}
