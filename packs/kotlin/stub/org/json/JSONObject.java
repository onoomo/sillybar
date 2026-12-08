package org.json;
public class JSONObject {
  public JSONObject() {}
  public JSONObject(String s) throws Exception {}
  public boolean has(String k) { return false; }
  public boolean optBoolean(String k) { return false; }
  public boolean optBoolean(String k, boolean d) { return d; }
  public int optInt(String k, int d) { return d; }
  public long optLong(String k, long d) { return d; }
  public String optString(String k) { return ""; }
  public String optString(String k, String d) { return d; }
  public JSONArray optJSONArray(String k) { return null; }
}
