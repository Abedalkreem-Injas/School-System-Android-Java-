package com.example.schoolhub;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.MenuItem;
import android.view.View;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;

import androidx.annotation.NonNull;
import androidx.appcompat.app.AppCompatActivity;

import com.google.android.material.bottomnavigation.BottomNavigationView;

public class TeacherDashboardActivity extends AppCompatActivity {

    private TextView textViewWelcome;
    private Button buttonPublishMarks;
    private Button buttonSendAssignment;
    private Button buttonSendMessages;
    private Button buttonAddPreparation;

    private Button buttonViewSchedule;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_teacher_dashboard);
        ImageView btnProfile = findViewById(R.id.profile);
        ImageView btnLogout = findViewById(R.id.logout);

        btnProfile.setOnClickListener(v -> {
            Intent intent = new Intent(this, ProfileActivity.class);
            startActivity(intent);

        });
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
        // Initialize UI components
        textViewWelcome = findViewById(R.id.textViewWelcome);
        buttonPublishMarks = findViewById(R.id.buttonPublishMarks);
        buttonSendAssignment = findViewById(R.id.buttonSendAssignment);
        buttonViewSchedule = findViewById(R.id.buttonViewSchedule);
        buttonAddPreparation = findViewById(R.id.buttonAddPreparation);
        buttonSendMessages = findViewById(R.id.buttonSendMessages);

        // Get teacher name from SharedPreferences
        SharedPreferences prefs = getSharedPreferences("loginPrefs", MODE_PRIVATE);
        String teacherName = prefs.getString("name", "Teacher");
        textViewWelcome.setText("Welcome, " + teacherName + "!");

        // Set up button click listeners
        buttonPublishMarks.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Intent intent = new Intent(TeacherDashboardActivity.this, PublishMarksActivity.class);
                startActivity(intent);
            }
        });

        buttonSendAssignment.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Intent intent = new Intent(TeacherDashboardActivity.this, SendAssignmentActivity.class);
                startActivity(intent);
            }
        });

        buttonViewSchedule.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Intent intent = new Intent(TeacherDashboardActivity.this, TeacherScheduleActivity.class);
                startActivity(intent);
            }
        });
        buttonSendMessages.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Intent intent = new Intent(TeacherDashboardActivity.this, SendMessageActivity.class);
                startActivity(intent);
            }
        });
        buttonAddPreparation.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Intent intent = new Intent(TeacherDashboardActivity.this, AddPreparationActivity.class);
                startActivity(intent);
            }
        });
    }
}
