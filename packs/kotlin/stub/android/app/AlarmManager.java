package android.app;
public class AlarmManager {
  public static final int RTC = 1;
  public static final int RTC_WAKEUP = 0;
  public void set(int type, long triggerAtMillis, PendingIntent operation) {}
  public void setExactAndAllowWhileIdle(int type, long triggerAtMillis, PendingIntent operation) {}
}
