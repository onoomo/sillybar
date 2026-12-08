package android.view;
public class ViewGroup extends View {
  public ViewGroup(android.content.Context c) { super(c); }
  public static class LayoutParams {
    public static final int MATCH_PARENT = -1;
    public static final int WRAP_CONTENT = -2;
    public int topMargin, leftMargin, rightMargin, bottomMargin;
    public int width, height;
    public float weight;
    public LayoutParams(int w, int h) { width = w; height = h; }
    public LayoutParams(int w, int h, float weight) { width = w; height = h; this.weight = weight; }
  }
  public void addView(View v) {}
  public void addView(View v, LayoutParams p) {}
  public void removeAllViews() {}
}
