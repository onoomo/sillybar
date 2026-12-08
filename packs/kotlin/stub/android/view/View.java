package android.view;
import android.graphics.drawable.Drawable;
public class View {
  public static final int VISIBLE = 0;
  public static final int INVISIBLE = 4;
  public static final int GONE = 8;
  public void setVisibility(int v) {}
  public int getVisibility() { return 0; }
  public View(android.content.Context c) {}
  public interface OnClickListener { void onClick(View v); }
  public void setOnClickListener(OnClickListener l) {}
  public void setBackground(Drawable d) {}
  public void setBackgroundColor(int c) {}
  public void setPadding(int l, int t, int r, int b) {}
  public void setClickable(boolean c) {}
  public void setFocusable(boolean f) {}
  public void setLayoutParams(ViewGroup.LayoutParams p) {}
  public void setGravity(int g) {}
  public void setStateListAnimator(android.animation.StateListAnimator a) {}
}
