package com.example.schoolhub;

import android.app.ProgressDialog;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import android.widget.*;
import androidx.appcompat.app.AppCompatActivity;
import com.android.volley.*;
import com.android.volley.toolbox.StringRequest;
import com.android.volley.toolbox.Volley;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.*;

public class SendMessageActivity extends AppCompatActivity {

    Spinner spinnerStudents;
    EditText editTitle, editContent;
    Button btnSend;
    ProgressDialog progressDialog;

    List<String> studentNames = new ArrayList<>();
    List<Integer> studentIds = new ArrayList<>();
    int selectedStudentId = -1;

    String URL_SEND = "http://10.0.2.2/api/send_message.php";
    String URL_GET_STUDENTS = "http://10.0.2.2/api/get_students.php";

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_send_message);
        ImageView btnHome = findViewById(R.id.home);
        ImageView btnProfile = findViewById(R.id.profile);
        ImageView btnLogout = findViewById(R.id.logout);

        btnHome.setOnClickListener(v -> {
            Intent intent = new Intent(this, TeacherDashboardActivity.class);
            startActivity(intent);
            finish();
        });

        btnProfile.setOnClickListener(v -> {
            Intent intent = new Intent(this,ProfileActivity.class);
            startActivity(intent);
            finish();});
        btnLogout.setOnClickListener(v -> {
            SharedPreferences prefs = getSharedPreferences("loginPrefs", MODE_PRIVATE);
            SharedPreferences.Editor editor = prefs.edit();
            editor.clear();
            editor.apply();

            Intent intent = new Intent(this, HomeActivity.class);
            intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
            startActivity(intent);
            Toast.makeText(this, "Logout success", Toast.LENGTH_LONG).show();

            finish();
        });
        spinnerStudents = findViewById(R.id.spinner_students);
        editTitle = findViewById(R.id.edit_title);
        editContent = findViewById(R.id.edit_content);
        btnSend = findViewById(R.id.btn_send_message);
        progressDialog = new ProgressDialog(this);


        loadStudents();

        spinnerStudents.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            @Override public void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
                selectedStudentId = studentIds.get(position);
            }

            @Override public void onNothingSelected(AdapterView<?> parent) {}
        });

        btnSend.setOnClickListener(v -> {
            String title = editTitle.getText().toString().trim();
            String content = editContent.getText().toString().trim();

            if (title.isEmpty() || content.isEmpty()) {
                Toast.makeText(this, "Please fill in all fields", Toast.LENGTH_SHORT).show();
                return;
            }

            sendMessage(selectedStudentId, title, content);
        });
    }

    private void loadStudents() {
        StringRequest request = new StringRequest(Request.Method.GET, URL_GET_STUDENTS,
                response -> {
                    try {
                        JSONObject json = new JSONObject(response);
                        if (json.getString("status").equals("success")) {
                            JSONArray array = json.getJSONArray("data");
                            for (int i = 0; i < array.length(); i++) {
                                JSONObject obj = array.getJSONObject(i);
                                studentNames.add(obj.getString("name"));
                                studentIds.add(obj.getInt("id"));
                            }
                            ArrayAdapter<String> adapter = new ArrayAdapter<>(this,
                                    android.R.layout.simple_spinner_item, studentNames);
                            adapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
                            spinnerStudents.setAdapter(adapter);
                        } else {
                            Toast.makeText(this, "Failed to load students", Toast.LENGTH_SHORT).show();
                        }
                    } catch (Exception e) {
                        Toast.makeText(this, "Parse error", Toast.LENGTH_SHORT).show();
                    }
                },
                error -> Toast.makeText(this, "Network error", Toast.LENGTH_SHORT).show()
        );

        Volley.newRequestQueue(this).add(request);
    }

    private void sendMessage(int studentId, String title, String content) {
        progressDialog.setMessage("Sending...");
        progressDialog.show();

        StringRequest request = new StringRequest(Request.Method.POST, URL_SEND,
                response -> {
                    progressDialog.dismiss();
                    Log.d("SEND_RESPONSE", response); // طباعة الرد في Logcat
                    try {
                        JSONObject json = new JSONObject(response);
                        String status = json.getString("status");
                        if (status.equals("success")) {
                            Toast.makeText(this, "Message sent successfully", Toast.LENGTH_SHORT).show();
                            finish();
                        } else {
                            String errorMsg = json.optString("message", "Unknown error");
                            Toast.makeText(this, "Failed: " + errorMsg, Toast.LENGTH_LONG).show();
                        }
                    } catch (Exception e) {
                        Toast.makeText(this, "Response parsing error", Toast.LENGTH_SHORT).show();
                        Log.e("PARSE_ERROR", e.getMessage());
                    }
                },
                error -> {
                    progressDialog.dismiss();
                    Toast.makeText(this, "Network error while sending", Toast.LENGTH_SHORT).show();
                    Log.e("SEND_ERROR", error.toString());
                }) {
            @Override
            protected Map<String, String> getParams() {
                Map<String, String> data = new HashMap<>();
                data.put("sender_id", "1"); // ← عدل هذا لاحقًا حسب المعلم الحقيقي
                data.put("sender_type", "Teacher");
                data.put("receiver_id", String.valueOf(studentId));
                data.put("receiver_type", "Student");
                data.put("title", title);
                data.put("content", content);
                return data;
            }
        };

        Volley.newRequestQueue(this).add(request);
    }
}
