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
import com.android.volley.toolbox.*;

import java.util.HashMap;
import java.util.Map;

public class AssignmentDetailsActivity extends AppCompatActivity {

    TextView tvAssignmentTitle, tvAssignmentDescription, tvAssignmentDueDate;
    EditText etReplyText, etReplyLink;
    Button btnSubmitReply;
    ImageView backButton;

    int assignmentId, studentId;
    String title, description, dueDate;

    String SUBMIT_URL = "http://10.0.2.2/api/submit_assignment_reply.php";

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.assignment_details);

        tvAssignmentTitle = findViewById(R.id.tvAssignmentTitle);
        tvAssignmentDescription = findViewById(R.id.tvAssignmentDescription);
        tvAssignmentDueDate = findViewById(R.id.tvAssignmentDueDate);
        etReplyText = findViewById(R.id.etReplyText);
        etReplyLink = findViewById(R.id.etReplyLink);
        btnSubmitReply = findViewById(R.id.btnSubmitReply);
        backButton = findViewById(R.id.back_button);

        Intent intent = getIntent();
        assignmentId = intent.getIntExtra("assignmentId", -1);
        title = intent.getStringExtra("title");
        description = intent.getStringExtra("description");
        dueDate = intent.getStringExtra("dueDate");

        SharedPreferences prefs = getSharedPreferences("loginPrefs", MODE_PRIVATE);
        studentId = prefs.getInt("id", 0); // ✅ الآن صحيح

        tvAssignmentTitle.setText(title);
        tvAssignmentDescription.setText(description);
        tvAssignmentDueDate.setText("Due: " + dueDate);

        backButton.setOnClickListener(v -> finish());

        btnSubmitReply.setOnClickListener(v -> {
            String replyText = etReplyText.getText().toString().trim();
            String replyLink = etReplyLink.getText().toString().trim();

            if (replyText.isEmpty() && replyLink.isEmpty()) {
                Toast.makeText(this, "Please write an answer or provide a link", Toast.LENGTH_SHORT).show();
                return;
            }

            submitReply(replyText, replyLink);
        });
    }

    private void submitReply(String text, String link) {
        ProgressDialog dialog = new ProgressDialog(this);
        dialog.setMessage("Submitting...");
        dialog.setCancelable(false);
        dialog.show();

        StringRequest request = new StringRequest(Request.Method.POST, SUBMIT_URL,
                response -> {
                    dialog.dismiss();
                    Toast.makeText(this, "Reply submitted successfully", Toast.LENGTH_SHORT).show();
                    finish();
                },
                error -> {
                    dialog.dismiss();
                    Toast.makeText(this, "Error submitting reply", Toast.LENGTH_SHORT).show();
                    Log.e("AssignmentSubmit", "Volley Error: " + error.getMessage());
                }) {
            @Override
            protected Map<String, String> getParams() {
                Map<String, String> map = new HashMap<>();
                map.put("student_id", String.valueOf(studentId));
                map.put("assignment_id", String.valueOf(assignmentId));
                map.put("reply_content", text);
                map.put("reply_link", link);

                Log.d("AssignmentSubmit", "student_id=" + studentId + ", assignment_id=" + assignmentId + ", text=" + text + ", link=" + link);

                return map;
            }
        };

        Volley.newRequestQueue(this).add(request);
    }
}
