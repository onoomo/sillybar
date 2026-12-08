package android.os;
public class PowerManager {
  public static final int PARTIAL_WAKE_LOCK = 0x00000001;
  public WakeLock newWakeLock(int flags, String tag) { return new WakeLock(); }
  public boolean isIgnoringBatteryOptimizations(String pkg) { return false; }
  public static class WakeLock {
    public void setReferenceCounted(boolean b) {}
    public boolean isHeld() { return false; }
    public void acquire() {}
    public void release() {}
  }
}
