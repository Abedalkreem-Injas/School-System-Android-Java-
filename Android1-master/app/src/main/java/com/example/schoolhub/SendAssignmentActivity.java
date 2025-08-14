package com.example.schoolhub;

import android.app.DatePickerDialog;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.View;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.DatePicker;
import android.widget.EditText;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;

import com.android.volley.Request;
import com.android.volley.RequestQueue;
import com.android.volley.toolbox.StringRequest;
import com.android.volley.toolbox.Volley;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

public class SendAssignmentActivity extends AppCompatActivity {

    private EditText editTextAssignmentTitle;
    private EditText editTextAssignmentDescription;
    private TextView textViewSelectedDueDate;
    private Button buttonSelectDueDate;
    private Spinner spinnerTargetAudience;
    private Button buttonAttachFile;
    private Button buttonSend;

    private Calendar selectedDueDateCalendar;
    private RequestQueue requestQueue;
    private List<String> classesList = new ArrayList<>();
    private List<Integer> classIds = new ArrayList<>();

    // API URLs - replace with your actual server address
    private String URL_CLASSES = "http://10.0.2.2/api/teacher_subjects.php";
    private String URL_SEND_ASSIGNMENT = "http://10.0.2.2/api/send_assignment.php";

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_send_assignment);

        // --- View Initialization ---
        editTextAssignmentTitle = findViewById(R.id.editTextAssignmentTitle);
        editTextAssignmentDescription = findViewById(R.id.editTextAssignmentDescription);
        textViewSelectedDueDate = findViewById(R.id.textViewSelectedDueDate);
        buttonSelectDueDate = findViewById(R.id.buttonSelectDueDate);
        spinnerTargetAudience = findViewById(R.id.spinnerTargetAudience);
        buttonAttachFile = findViewById(R.id.buttonAttachFile);
        buttonSend = findViewById(R.id.buttonSend);

        selectedDueDateCalendar = Calendar.getInstance(); // Initialize calendar
        requestQueue = Volley.newRequestQueue(this);

        // Load classes/subjects for the teacher
        loadClasses();

        buttonSelectDueDate.setOnClickListener(v -> showDatePickerDialog());

        buttonAttachFile.setOnClickListener(v -> {
            // File attachment functionality would go here
            Toast.makeText(SendAssignmentActivity.this, "File attachment coming soon", Toast.LENGTH_SHORT).show();
        });

        buttonSend.setOnClickListener(v -> {
            sendAssignment();
        });

        findViewById(R.id.home).setOnClickListener(v -> {
            Intent intent = new Intent(SendAssignmentActivity.this, TeacherDashboardActivity.class);
            startActivity(intent);
            finish();
        });

        findViewById(R.id.profile).setOnClickListener(v -> {
            // Navigate to Profile Activity (Student 2's module)
            Intent profileIntent = new Intent(SendAssignmentActivity.this, ProfileActivity.class);
            startActivity(profileIntent);
            Toast.makeText(this, "Profile feature coming soon", Toast.LENGTH_SHORT).show();
        });

        findViewById(R.id.logout).setOnClickListener(v -> {
            // Handle Logout
            SharedPreferences prefs = getSharedPreferences("loginPrefs", MODE_PRIVATE);
            prefs.edit().clear().apply();
            Intent intent = new Intent(this, HomeActivity.class);
            intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
            startActivity(intent);
            finish();
        });
    }

    private void loadClasses() {
        // Add default selection
        classesList.clear();
        classIds.clear();
        classesList.add("Select Target Class");
        classIds.add(0);

        // Get teacher ID from SharedPreferences (assuming it's stored during login)
        SharedPreferences prefs = getSharedPreferences("loginPrefs", MODE_PRIVATE);
        int teacherId = prefs.getInt("teacher_id", 2); // Default to 2 for testing if not found

        String url = URL_CLASSES + "?teacher_id=" + teacherId;

        StringRequest request = new StringRequest(Request.Method.GET, url,
                response -> {
                    try {
                        JSONArray jsonArray = new JSONArray(response);

                        for (int i = 0; i < jsonArray.length(); i++) {
                            JSONObject subject = jsonArray.getJSONObject(i);
                            classesList.add(subject.getString("subject_name"));
                            classIds.add(subject.getInt("subject_id"));
                        }

                        // Set up adapter
                        ArrayAdapter<String> adapter = new ArrayAdapter<>(
                                SendAssignmentActivity.this,
                                android.R.layout.simple_spinner_item,
                                classesList);
                        adapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
                        spinnerTargetAudience.setAdapter(adapter);

                    } catch (JSONException e) {
                        e.printStackTrace();
                        Toast.makeText(SendAssignmentActivity.this,
                                "Error parsing classes: " + e.getMessage(),
                                Toast.LENGTH_SHORT).show();
                    }
                },
                error -> {
                    error.printStackTrace();
                    Toast.makeText(SendAssignmentActivity.this,
                            "Error loading classes: " + error.getMessage(),
                            Toast.LENGTH_SHORT).show();
                });

        requestQueue.add(request);
    }

    private void showDatePickerDialog() {
        DatePickerDialog.OnDateSetListener dateSetListener = new DatePickerDialog.OnDateSetListener() {
            @Override
            public void onDateSet(DatePicker view, int year, int monthOfYear, int dayOfMonth) {
                selectedDueDateCalendar.set(Calendar.YEAR, year);
                selectedDueDateCalendar.set(Calendar.MONTH, monthOfYear);
                selectedDueDateCalendar.set(Calendar.DAY_OF_MONTH, dayOfMonth);
                updateDueDateLabel();
            }
        };

        new DatePickerDialog(SendAssignmentActivity.this,
                dateSetListener,
                selectedDueDateCalendar.get(Calendar.YEAR),
                selectedDueDateCalendar.get(Calendar.MONTH),
                selectedDueDateCalendar.get(Calendar.DAY_OF_MONTH))
                .show();
    }

    private void updateDueDateLabel() {
        String myFormat = "yyyy-MM-dd"; // Choose your desired date format
        SimpleDateFormat sdf = new SimpleDateFormat(myFormat, Locale.US);
        textViewSelectedDueDate.setText(sdf.format(selectedDueDateCalendar.getTime()));
        textViewSelectedDueDate.setTextColor(getResources().getColor(android.R.color.black)); // Change color to indicate selection
    }

    private void sendAssignment() {
        String title = editTextAssignmentTitle.getText().toString().trim();
        String description = editTextAssignmentDescription.getText().toString().trim();
        String dueDate = textViewSelectedDueDate.getText().toString();

        // --- Basic Validation ---
        if (title.isEmpty()) {
            editTextAssignmentTitle.setError("Title cannot be empty");
            editTextAssignmentTitle.requestFocus();
            return;
        }
        if (description.isEmpty()) {
            editTextAssignmentDescription.setError("Description cannot be empty");
            editTextAssignmentDescription.requestFocus();
            return;
        }
        if (dueDate.equals("Not Set")) { // Check if date was selected
            Toast.makeText(this, "Please select a due date", Toast.LENGTH_SHORT).show();
            return;
        }
        if (spinnerTargetAudience.getSelectedItemPosition() == 0) {
            Toast.makeText(this, "Please select a target class", Toast.LENGTH_SHORT).show();
            return;
        }

        // Get selected class ID
        int classId = classIds.get(spinnerTargetAudience.getSelectedItemPosition());

        // Submit data to server
        StringRequest request = new StringRequest(Request.Method.POST, URL_SEND_ASSIGNMENT,
                response -> {
                    try {
                        JSONObject jsonResponse = new JSONObject(response);
                        boolean success = jsonResponse.getBoolean("success");

                        if (success) {
                            Toast.makeText(SendAssignmentActivity.this,
                                    "Assignment sent successfully",
                                    Toast.LENGTH_SHORT).show();

                            // Clear fields
                            editTextAssignmentTitle.setText("");
                            editTextAssignmentDescription.setText("");
                            textViewSelectedDueDate.setText("Not Set");
                            spinnerTargetAudience.setSelection(0);

                        } else {
                            String message = jsonResponse.getString("message");
                            Toast.makeText(SendAssignmentActivity.this,
                                    "Error: " + message,
                                    Toast.LENGTH_SHORT).show();
                        }

                    } catch (JSONException e) {
                        e.printStackTrace();
                        Toast.makeText(SendAssignmentActivity.this,
                                "Error parsing response: " + e.getMessage(),
                                Toast.LENGTH_SHORT).show();
                    }
                },
                error -> {
                    error.printStackTrace();
                    Toast.makeText(SendAssignmentActivity.this,
                            "Network error: " + error.getMessage(),
                            Toast.LENGTH_SHORT).show();
                }) {
            @Override
            protected Map<String, String> getParams() {
                Map<String, String> params = new HashMap<>();
                params.put("class_id", String.valueOf(classId));
                params.put("title", title);
                params.put("description", description);
                params.put("due_date", dueDate);
                return params;
            }
        };

        requestQueue.add(request);
    }
}
