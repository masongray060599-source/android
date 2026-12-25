package com.android.system.settings;

import android.app.Activity;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextWatcher;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public class MainActivity extends Activity {
    private static final String KEY_NOTE = "saved_note";
    private static final String PREF_NAME = "notes_pref";
    private EditText noteEditor;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(-328966);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setPadding(40, 40, 40, 40);
        linearLayout2.setBackgroundColor(-10354450);
        linearLayout2.setGravity(16);
        TextView textView = new TextView(this);
        textView.setText(R.string.app_name);
        textView.setTextColor(-1);
        textView.setTextSize(20.0f);
        linearLayout2.addView(textView);
        linearLayout.addView(linearLayout2);
        ScrollView scrollView = new ScrollView(this);
        scrollView.setFillViewport(true);
        EditText editText = new EditText(this);
        this.noteEditor = editText;
        editText.setHint(R.string.note_hint);
        this.noteEditor.setBackground(null);
        this.noteEditor.setGravity(48);
        this.noteEditor.setPadding(40, 40, 40, 40);
        this.noteEditor.setTextSize(16.0f);
        final SharedPreferences sharedPreferences = getSharedPreferences(PREF_NAME, 0);
        this.noteEditor.setText(sharedPreferences.getString(KEY_NOTE, ""));
        this.noteEditor.addTextChangedListener(new TextWatcher() { // from class: com.android.system.settings.MainActivity.1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                sharedPreferences.edit().putString(MainActivity.KEY_NOTE, editable.toString()).apply();
            }
        });
        scrollView.addView(this.noteEditor);
        linearLayout.addView(scrollView);
        setContentView(linearLayout);
    }
}
