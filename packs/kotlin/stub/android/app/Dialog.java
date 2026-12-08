package android.app;
import android.content.Context;
import android.view.View;
import android.view.Window;
public class Dialog {
  public Dialog(Context c) {}
  public Dialog(Context c, int theme) {}
  public void setContentView(View v) {}
  public void show() {}
  public void dismiss() {}
  public void setCancelable(boolean b) {}
  public void setTitle(CharSequence t) {}
  public Window getWindow() { return null; }
  public boolean isShowing() { return false; }
}
