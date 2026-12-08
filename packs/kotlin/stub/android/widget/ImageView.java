package android.widget;
import android.content.Context;
import android.graphics.Bitmap;
import android.view.View;
public class ImageView extends View {
  public enum ScaleType { FIT_CENTER, CENTER_CROP, CENTER, FIT_XY }
  public ImageView(Context c) { super(c); }
  public void setImageBitmap(Bitmap b) {}
  public void setScaleType(ScaleType s) {}
  public void setAdjustViewBounds(boolean b) {}
}
