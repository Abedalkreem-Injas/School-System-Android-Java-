

# 📚 School System – Android (Java)

A complete and functional **School Management System** built in **Android (Java)** for students, teachers, and registrars.  
This mobile app streamlines school operations, from managing schedules to publishing grades and handling assignments, with a user-friendly interface.

---

## 🚀 Features

### 👩‍💼 Registrar
- Add and manage **students**.
- Create and manage **subjects**.
- Build and manage **teachers’** and **students’** schedules.

### 👨‍🏫 Teacher
- View personal **teaching schedule**.
- Publish **exam marks**.
- Send **assignments** to students.

### 🎓 Student
- View personal **class schedule**.
- Check **marks** for exams.
- Submit **assignments** online.

---

## 🛠 Technical Specifications

This project was developed following best practices for Android app development:

1. Complete and functional school system with **real use cases**.
2. **Extended features** beyond the core requirements.
3. Multiple layout types:
   - LinearLayout
   - ConstraintLayout
   - RelativeLayout
4. **RecyclerView** and **ListView** for dynamic lists.
5. Wide range of UI elements:
   - Dynamic Spinners
   - Buttons, TextViews, EditTexts
   - Switches, ScrollViews
   - Date & Time Pickers
   - Dialogs
6. **Threading** for smooth UI responsiveness.
7. **Local storage** using SharedPreferences.
8. Correct **Activity lifecycle** and **orientation change** handling.
9. Centralized styling (`styles.xml`) and UI strings (`strings.xml`).
10. **Data persistence** with:
    - MySQL database
    - RESTful PHP web services
    - Volley library for network calls
11. Partial **Firebase** integration where needed.
12. UI/UX designed with proper Android guidelines.

---

## 🖥️ Tech Stack

- **Language:** Java  
- **IDE:** Android Studio  
- **Database:** MySQL  
- **Backend:** PHP REST APIs  
- **Networking:** Volley  
- **Optional:** Firebase (partial features)  

---

## 📂 Project Structure


app/
├── java/
│    └── com.example.schoolsystem/   # Core application code
│         ├── activities/            # Activity classes
│         ├── adapters/               # RecyclerView/ListView adapters
│         ├── models/                 # Data models
│         └── network/                 # API and database handlers
├── res/
│    ├── layout/                      # XML layouts
│    ├── values/                      # strings.xml, styles.xml, colors.xml
│    └── drawable/                    # App icons, custom backgrounds
└── AndroidManifest.xml



---

## ⚙️ Installation & Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/Abedalkreem-Injas/School-System-Android-Java-.git
		```

2. **Open in Android Studio**

3. **Configure the backend**

   * Set up the MySQL database.
   * Deploy the provided PHP REST API scripts to your server.
   * Update the API base URL in the Android project (likely in a constants/config file).

4. **Build & Run**

   * Select your emulator or connected Android device.
   * Click **Run ▶** in Android Studio.
