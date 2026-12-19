package local.ef12.tools;

import android.app.Activity;
import android.content.Intent;
import android.graphics.*;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.view.*;
import android.widget.*;

public final class Main extends Activity {
  private static final int LIME = 0xffbaff85,
      DARK = 0xff101c25,
      WHITE = 0xfff3f8fb,
      GRAY = 0xffb6c8d4;
  private LinearLayout column;

  private int dp(int n) {
    return Math.round(getResources().getDisplayMetrics().density * n);
  }

  private TextView line(String s, int size, int color, int gap) {
    TextView t = new TextView(this);
    t.setText(s);
    t.setTextSize(size);
    t.setTextColor(color);
    t.setIncludeFontPadding(false);
    LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
    lp.topMargin = dp(gap);
    column.addView(t, lp);
    return t;
  }

  private void style(TextView v, boolean focused) {
    GradientDrawable bg = new GradientDrawable();
    bg.setCornerRadius(dp(10));
    bg.setColor(focused ? LIME : 0xff213341);
    v.setBackground(bg);
    v.setTextColor(focused ? DARK : WHITE);
  }

  private TextView row(String label, int id) {
    TextView v = line(label, 19, WHITE, 10);
    v.setTypeface(Typeface.DEFAULT_BOLD);
    v.setGravity(Gravity.CENTER_VERTICAL);
    v.setPadding(dp(22), 0, dp(18), 0);
    v.setHeight(dp(53));
    v.setFocusable(true);
    v.setClickable(true);
    style(v, false);
    v.setOnFocusChangeListener(
        new View.OnFocusChangeListener() {
          public void onFocusChange(View view, boolean focus) {
            style(v, focus);
          }
        });
    v.setOnClickListener(
        new View.OnClickListener() {
          public void onClick(View view) {
            launch(id);
          }
        });
    return v;
  }

  private boolean ja;

  private String tr(String en, String jp) {
    return ja ? jp : en;
  }

  private Intent target(int id) {
    Intent i = new Intent();
    if (id == 5 || id == 6) {
      i.setClassName(
          "com.droidlogic.tv.extras", "com.droidlogic.tv.extras.pqsettings.PictureModeActivity");
      i.putExtra("tv_current_device_id", id);
    } else {
      i.setClassName(
          "com.droidlogic.tv.settings", "com.droidlogic.tv.settings.more.MorePrefFragmentActivity");
    }
    return i;
  }

  private boolean available(int id) {
    try {
      android.content.pm.ActivityInfo a =
          getPackageManager().getActivityInfo(target(id).getComponent(), 0);
      return a.exported && a.enabled && a.applicationInfo.enabled;
    } catch (android.content.pm.PackageManager.NameNotFoundException e) {
      return false;
    }
  }

  private void message(String title, String text) {
    new android.app.AlertDialog.Builder(this)
        .setTitle(title)
        .setMessage(text)
        .setPositiveButton(android.R.string.ok, null)
        .show();
  }

  private void launch(int id) {
    if (id == 9) {
      message(
          tr("Game mode guide", "ゲームモードの使い方"),
          tr(
              "Use the HDMI port connected to your game or computer. For SDR, open Picture Mode SDR"
                  + " and note the current mode. Select game, then return to HDMI. To undo, choose"
                  + " the previous mode.\n\n"
                  + "If game is missing, check the port and try 1080p SDR. Availability depends on"
                  + " firmware. This independent utility opens built-in settings. It does not read"
                  + " your current mode or change it automatically.",
              "ゲーム機やパソコンをつないだ端子を選びます。Picture Mode SDR で元のモードを控え、game を選んで HDMI"
                  + " 入力に戻ります。元に戻すには控えたモードを選びます。\n\n"
                  + "game がないときは端子を確認し、1080p SDR"
                  + " でお試しください。表示は本体のバージョンに依存します。この非公式アプリは本体の設定画面を開きます。現在のモードの取得や自動変更は行いません。"));
      return;
    }
    if (available(id)) {
      try {
        startActivity(target(id));
        return;
      } catch (SecurityException | android.content.ActivityNotFoundException ignored) {
      }
    }
    message(
        tr("Settings unavailable", "設定画面を開けません"),
        tr(
            "This device or firmware does not expose the required menu. Run this app on the EF-12"
                + " itself, not a streaming stick.",
            "本体の設定画面が見つからないか、起動が許可されていません。外付け端末ではなく EF-12 本体でお試しください。"));
  }

  @Override
  public void onCreate(Bundle state) {
    super.onCreate(state);
    ja = "ja".equals(getResources().getConfiguration().getLocales().get(0).getLanguage());
    ScrollView scroll = new ScrollView(this);
    scroll.setFillViewport(true);
    scroll.setBackgroundColor(DARK);
    column = new LinearLayout(this);
    column.setOrientation(LinearLayout.VERTICAL);
    column.setGravity(Gravity.CENTER_VERTICAL);
    int margin = Math.min(dp(124), getResources().getDisplayMetrics().widthPixels / 8);
    column.setPadding(margin, dp(18), margin, dp(18));
    scroll.addView(column);
    setContentView(scroll);
    line("EF-12 TOOLS    /    1.1      ·      SHAWN CRAFT WORKS", 13, LIME, 0)
        .setLetterSpacing(.08f);
    line(tr("Picture settings", "画質設定"), 29, WHITE, 8).setTypeface(Typeface.DEFAULT_BOLD);
    boolean ready = available(5);
    line(
        ready
            ? tr(
                "Select a port, then choose game in Picture Mode SDR.",
                "端子を選び、Picture Mode SDR で game を選択します。")
            : tr(
                "The EF-12 picture menu is unavailable on this device.",
                "この端末では EF-12 の画質メニューを確認できません。"),
        15,
        GRAY,
        6);
    TextView first = row(tr("HDMI 1     Picture mode", "HDMI 1     画質モード"), 5);
    row(tr("HDMI 2     Picture mode", "HDMI 2     画質モード"), 6);
    row(tr("More settings", "その他の設定"), 0);
    TextView help = row(tr("Game mode guide", "ゲームモードの使い方"), 9);
    line(
        tr(
            "↑ ↓  Navigate      OK  Open      Back  Exit     ·     Unofficial utility",
            "上下で選択    決定で開く    戻るで終了    ·    非公式ツール"),
        14,
        GRAY,
        15);
    (ready ? first : help).requestFocus();
  }
}
