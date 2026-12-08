package android.content;
public class Intent {
  public Intent() {}
  public Intent(Context c, Class<?> cls) {}
  public Intent(String action) {}
  public Intent setData(android.net.Uri data) { return this; }
  public Intent addFlags(int flags) { return this; }
  public static final String ACTION_VIEW = "android.intent.action.VIEW";
  public static final int FLAG_ACTIVITY_NEW_TASK = 0x10000000;
  public static final int FLAG_ACTIVITY_REORDER_TO_FRONT = 0x00020000;
}
