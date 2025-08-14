-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 15, 2025 at 08:29 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `schoolsystem`
--

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `title`, `content`, `date`) VALUES
(1, 'Interactive Lessons for Tawjihi Students', 'We invite students to attend live review sessions broadcast on Palestine Educational TV and online platforms such as YouTube and Facebook.', '2023-05-14');

-- --------------------------------------------------------

--
-- Table structure for table `assignments`
--

CREATE TABLE `assignments` (
  `assignment_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `class_grade` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `assignments`
--

INSERT INTO `assignments` (`assignment_id`, `subject_id`, `teacher_id`, `title`, `description`, `due_date`, `class_grade`) VALUES
(1, 1, 3, 'ass11', 'hello', '2025-06-12', 2),
(2, 2, 3, 'ass45', 'hello', '2025-06-12', 2),
(5, 1, 2, 'testass', 'assign1', '2025-06-27', 4),
(7, 2, 3, 'jnsd', 'Rofkweokfc,e mrkfkrkmfkrmf kmrmfkr', '2025-06-27', 2),
(8, 2, 3, 'frg', 'geg', '2025-06-12', 2),
(9, 2, 3, 'nagham', 'ndjnjd', '2025-06-18', 2);

-- --------------------------------------------------------

--
-- Table structure for table `assignment_replies`
--

CREATE TABLE `assignment_replies` (
  `reply_id` int(11) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `reply_text` text DEFAULT NULL,
  `reply_link` varchar(500) DEFAULT NULL,
  `replied_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assignment_replies`
--

INSERT INTO `assignment_replies` (`reply_id`, `assignment_id`, `student_id`, `reply_text`, `reply_link`, `replied_at`) VALUES
(1, 1, 11, 'kcnkjnvjfnvjnvjfnjv', '', '2025-06-11 12:50:58'),
(2, 4, 11, '', '', '2025-06-11 17:05:56'),
(3, 1, 11, 'gjtgt', '', '2025-06-13 20:49:36'),
(4, 7, 11, 'bgg', 'content://com.android.providers.media.documents/document/document%3A35', '2025-06-13 20:54:15'),
(5, 9, 11, 'dkfnvnv', 'content://com.android.providers.downloads.documents/document/msf%3A34', '2025-06-13 22:34:00'),
(6, 1, 11, 'nagham', 'content://com.android.providers.media.documents/document/document%3A33', '2025-06-14 11:50:29');

-- --------------------------------------------------------

--
-- Table structure for table `class_schedule`
--

CREATE TABLE `class_schedule` (
  `schedule_id` int(11) NOT NULL,
  `class_grade` int(11) NOT NULL,
  `day` varchar(15) NOT NULL,
  `period_number` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `class_schedule`
--

INSERT INTO `class_schedule` (`schedule_id`, `class_grade`, `day`, `period_number`, `subject_id`, `teacher_id`, `start_time`, `end_time`) VALUES
(506, 2, 'Monday', 1, 2, 3, '08:00:00', '08:50:00'),
(507, 2, 'Monday', 2, 1, 2, '09:00:00', '09:50:00'),
(508, 2, 'Monday', 3, 3, 4, '10:00:00', '10:50:00'),
(509, 2, 'Monday', 4, 4, 5, '11:00:00', '11:50:00'),
(510, 2, 'Monday', 5, 1, 2, '12:00:00', '12:50:00'),
(511, 2, 'Tuesday', 1, 4, 5, '08:00:00', '08:50:00'),
(512, 2, 'Tuesday', 2, 6, 7, '09:00:00', '09:50:00'),
(513, 2, 'Tuesday', 3, 1, 2, '10:00:00', '10:50:00'),
(514, 2, 'Tuesday', 4, 2, 3, '11:00:00', '11:50:00'),
(515, 2, 'Tuesday', 5, 3, 4, '12:00:00', '12:50:00'),
(516, 2, 'Wednesday', 1, 3, 4, '08:00:00', '08:50:00'),
(517, 2, 'Wednesday', 2, 2, 3, '09:00:00', '09:50:00'),
(518, 2, 'Wednesday', 3, 1, 2, '10:00:00', '10:50:00'),
(519, 2, 'Wednesday', 4, 6, 7, '11:00:00', '11:50:00'),
(520, 2, 'Wednesday', 5, 4, 5, '12:00:00', '12:50:00'),
(521, 2, 'Thursday', 1, 4, 5, '08:00:00', '08:50:00'),
(522, 2, 'Thursday', 2, 2, 3, '09:00:00', '09:50:00'),
(523, 2, 'Thursday', 3, 6, 7, '10:00:00', '10:50:00'),
(524, 2, 'Thursday', 4, 1, 2, '11:00:00', '11:50:00'),
(525, 2, 'Thursday', 5, 3, 4, '12:00:00', '12:50:00'),
(526, 2, 'Saturday', 1, 4, 5, '08:00:00', '08:50:00'),
(527, 2, 'Saturday', 2, 1, 2, '09:00:00', '09:50:00'),
(528, 2, 'Saturday', 3, 3, 4, '10:00:00', '10:50:00'),
(529, 2, 'Saturday', 4, 2, 3, '11:00:00', '11:50:00'),
(530, 2, 'Saturday', 5, 4, 5, '12:00:00', '12:50:00');

-- --------------------------------------------------------

--
-- Table structure for table `exams`
--

CREATE TABLE `exams` (
  `exam_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `grade` int(11) NOT NULL,
  `exam_type` varchar(50) NOT NULL,
  `exam_date` date NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `exams`
--

INSERT INTO `exams` (`exam_id`, `subject_id`, `grade`, `exam_type`, `exam_date`, `description`, `created_at`) VALUES
(1, 1, 2, 'First Exam', '2025-06-11', 'test1234', '2025-06-09 19:30:58'),
(2, 7, 2, 'Midterm Exam', '2025-07-13', 'English midterm exam in 13/7/2025 in first 4 units .', '2025-06-12 18:44:08'),
(3, 2, 4, 'First Exam', '2025-06-19', 'ch3', '2025-06-13 22:55:35');

-- --------------------------------------------------------

--
-- Table structure for table `learning_resources`
--

CREATE TABLE `learning_resources` (
  `id` int(11) NOT NULL,
  `class_grade` varchar(10) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `file_link` text DEFAULT NULL,
  `date` date DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `learning_resources`
--

INSERT INTO `learning_resources` (`id`, `class_grade`, `title`, `description`, `file_link`, `date`) VALUES
(2, '2', 'Math Basics - Numbers', 'Introduction to numbers and counting from 1 to 100', 'https://example.com/resources/math_numbers_grade2.pdf', '2025-06-10'),
(3, '2', 'Arabic Reading Level 1', 'Simple stories to improve Arabic reading skills', 'https://example.com/resources/arabic_reading1.pdf', '2025-06-08'),
(4, '2', 'Science - Plants', 'Learn about plant life and parts of a plant', 'https://example.com/resources/science_plants_grade2.pdf', '2025-06-05'),
(5, '2', 'English - Basic Sentences', 'Building basic English sentences with examples', 'https://example.com/resources/english_sentences_grade2.pdf', '2025-06-07'),
(6, '2', 'Computer - Introduction', 'Understanding parts of a computer and how to use it', 'https://example.com/resources/computer_intro_grade2.pdf', '2025-06-04');

-- --------------------------------------------------------

--
-- Table structure for table `marks`
--

CREATE TABLE `marks` (
  `mark_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `exam_name` varchar(100) DEFAULT NULL,
  `mark` decimal(5,2) NOT NULL,
  `date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `marks`
--

INSERT INTO `marks` (`mark_id`, `student_id`, `subject_id`, `exam_name`, `mark`, `date`) VALUES
(1, 11, 1, 'First Exam', 85.00, '2025-06-01'),
(2, 11, 2, 'First Exam', 92.00, '2025-06-01'),
(3, 11, 3, 'First Exam', 78.00, '2025-06-01'),
(4, 11, 4, 'Final Exam', 88.00, '2025-06-10'),
(5, 11, 5, 'Final Exam', 91.00, '2025-06-10'),
(6, 10, 3, 'qqw', 40.00, '2025-06-13'),
(7, 12, 2, 'mid', 96.00, '2025-06-14');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `sender_type` varchar(20) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `receiver_type` varchar(20) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `sender_id`, `sender_type`, `receiver_id`, `receiver_type`, `title`, `content`, `sent_at`) VALUES
(6, 5, 'teacher', 11, 'student', 'Exam Reminder', 'Don’t forget your math exam on Monday!', '2025-06-13 06:30:00'),
(7, 2, 'registrar', 11, 'student', 'Fee Notification', 'Please submit your tuition fees before June 20.', '2025-06-12 11:00:00'),
(8, 3, 'teacher', 11, 'student', 'Homework', 'Please complete the science worksheet on plants.', '2025-06-11 14:20:00'),
(9, 1, 'registrar', 12, 'student', 'Library Return Notice', 'Return the book you borrowed before June 15.', '2025-06-10 08:45:00');

-- --------------------------------------------------------

--
-- Table structure for table `message_replies`
--

CREATE TABLE `message_replies` (
  `id` int(11) NOT NULL,
  `message_id` int(11) NOT NULL,
  `reply_content` text NOT NULL,
  `reply_sender_id` int(11) NOT NULL,
  `reply_sender_type` varchar(50) NOT NULL,
  `reply_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `message_replies`
--

INSERT INTO `message_replies` (`id`, `message_id`, `reply_content`, `reply_sender_id`, `reply_sender_type`, `reply_date`) VALUES
(14, 6, 'okey', 11, 'Student', '2025-06-14 13:15:35');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `title`, `content`, `date`) VALUES
(1, 'Exam Postponed', 'The exam has been postponed to next Monday.', '2025-06-10'),
(2, 'New Library Hours', 'Library will be open from 8 AM to 6 PM.', '2025-06-05'),
(3, 'Sports Day', 'Join us for sports day on Friday!', '2025-06-07');

-- --------------------------------------------------------

--
-- Table structure for table `preparation_plans`
--

CREATE TABLE `preparation_plans` (
  `id` int(11) NOT NULL,
  `class_grade` varchar(50) NOT NULL,
  `subject_name` varchar(100) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `preparation_plans`
--

INSERT INTO `preparation_plans` (`id`, `class_grade`, `subject_name`, `title`, `content`, `date`) VALUES
(1, '9A', 'math', 'rfer', 'vfevve', '2025-06-08'),
(2, '9A', 'KMJ', 'YHJ', 'BUIF', '2025-06-08'),
(3, '2', 'msa', 'jnkc', 'jfa', '2025-06-08'),
(4, '2', 'F', 'GS', 'KN', '2025-06-08'),
(5, '2', 'FE', 'KDE', 'GEWG', '2025-06-08'),
(6, '2', 'math', 'ettreee', 'rjflj kreljfrlek krelnfcerl          reknvkrenvkr rvknvrk krlvenv', '2025-06-08'),
(0, '2', 'math', 'kenfl', 'nnnnnnnnnnnnnnnnnn', '2025-06-14');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `national_id` varchar(20) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `name`, `email`, `national_id`, `phone`, `address`, `password`) VALUES
(10, 'Ahmad Adel', 'ahmad.adel@student.ps', '402101243', '0599123456', 'Ramallah - Beitunia', 'pass1234'),
(11, 'Reem Ali', 'reem.ali@student.ps', '402101244', '0599123456', 'Ramallah', 'pass1234'),
(12, 'Sami Jihad', 'sami.jihad@student.ps', '402101245', '0599123456', 'Ramallah - Al-Masyoun', 'pass1234'),
(13, 'Nora Sami', 'nora.sami@student.ps', '402101246', '0599123456', 'Ramallah - Al-Irsal', 'pass1234'),
(14, 'Abdullah Ahmad', 'abdullah.ahmad@student.ps', '402101247', '0599123456', 'Ramallah - Ein Munjid', 'pass1234'),
(17, 'Mira alabed', 'mira@school.ps', '402123456', '0599123456', 'ramallah', 'pass1234'),
(18, 'Test1', 'test1@school.ps', '123456798', '0599123456', 'rammallah', 'pass1234'),
(19, 'Sidra', 'sidra@school.ps', '402132897', '0599123456', 'ramalah_alterah', 'pass1234'),
(20, 'Test2', 'test2@school.ps', '789456123', '0599123456', 'terah', 'pass1234'),
(23, 'abdallah ha', 'adgs@school.ps', '789653214', '0599123456', 'ramallah', 'pass1234');

-- --------------------------------------------------------

--
-- Table structure for table `studentschedule`
--

CREATE TABLE `studentschedule` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `class_grade` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `subject_id` int(11) NOT NULL,
  `subject_name` varchar(25) NOT NULL,
  `description` varchar(225) NOT NULL,
  `teacher_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`subject_id`, `subject_name`, `description`, `teacher_id`) VALUES
(1, 'Arabic', 'Arabic language and grammar', 2),
(2, 'Math', 'Mathematics and problem solving', 3),
(3, 'Science', 'Basic science concepts', 4),
(4, 'Islamic Education', 'Islamic studies and morals', 5),
(5, 'Art', 'Drawing and creative expression', 6),
(6, 'Physical Education', 'Sports and physical fitness', 7),
(7, 'English', 'English language and grammar', 6),
(8, 'Physics', ' laws of nature and the physical state of matter', 8),
(10, 'test2', 'hello', 6);

-- --------------------------------------------------------

--
-- Table structure for table `submissions`
--

CREATE TABLE `submissions` (
  `submission_id` int(11) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `submission_text` text DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `grade` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `surveys`
--

CREATE TABLE `surveys` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `question` text NOT NULL,
  `status` varchar(50) DEFAULT 'Not Answered',
  `date` date NOT NULL,
  `student_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `surveys`
--

INSERT INTO `surveys` (`id`, `title`, `question`, `status`, `date`, `student_id`) VALUES
(1, 'Student Feedback Form', 'How would you rate your overall experience at school this semester?', 'Answered', '2025-06-07', 11),
(2, 'Course Evaluation', 'How satisfied are you with the quality of the course material?', 'Not Answered', '2025-06-05', 12),
(3, 'Library Services Survey', 'Were the library services helpful and easy to use?', 'Answered', '2025-06-02', 11),
(4, 'IT Support Feedback', 'Did you receive timely technical support when needed?', 'Answered', '2025-06-01', 11),
(5, 'nagham', 'jned?', 'Answered', '2025-06-11', 11);

-- --------------------------------------------------------

--
-- Table structure for table `survey_answers`
--

CREATE TABLE `survey_answers` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `survey_id` int(11) NOT NULL,
  `answer` text NOT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `survey_answers`
--

INSERT INTO `survey_answers` (`id`, `student_id`, `survey_id`, `answer`, `submitted_at`) VALUES
(1, 11, 1, 'Neutral', '2025-06-07 20:01:20'),
(2, 11, 4, 'Very Satisfied', '2025-06-08 13:23:52'),
(3, 11, 5, 'Very Dissatisfied', '2025-06-14 04:47:36');

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

CREATE TABLE `teachers` (
  `teacher_id` int(11) NOT NULL,
  `teacher_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teachers`
--

INSERT INTO `teachers` (`teacher_id`, `teacher_name`) VALUES
(2, 'Nawal Younes'),
(3, 'Ahmad Saleh'),
(4, 'Ghada Basem'),
(5, 'Mohammad Qasem'),
(7, 'Unknown Teacher');

-- --------------------------------------------------------

--
-- Table structure for table `teacherschedule`
--

CREATE TABLE `teacherschedule` (
  `schedule_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `class_grade` int(11) NOT NULL,
  `day_of_week` varchar(20) NOT NULL,
  `period_number` int(11) NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `teacherschedule`
--

INSERT INTO `teacherschedule` (`schedule_id`, `teacher_id`, `subject_id`, `class_grade`, `day_of_week`, `period_number`, `start_time`, `end_time`) VALUES
(10, 3, 4, 3, 'Thursday', 4, '11:00:00', '11:50:00'),
(14, 3, 2, 2, 'Monday', 1, '08:00:00', '08:50:00'),
(15, 2, 1, 2, 'Monday', 2, '09:00:00', '09:50:00'),
(22, 4, 3, 2, 'Thursday', 3, '10:00:00', '10:50:00'),
(24, 3, 2, 2, 'Thursday', 5, '12:00:00', '12:50:00'),
(28, 4, 3, 2, 'Wednesday', 3, '10:00:00', '10:50:00'),
(29, 5, 4, 2, 'Wednesday', 4, '11:00:00', '11:50:00'),
(30, 7, 6, 2, 'Wednesday', 5, '12:00:00', '12:50:00'),
(46, 8, 8, 10, 'Wednesday', 4, '11:00:00', '11:50:00'),
(79, 2, 1, 5, 'Monday', 1, '08:00:00', '08:50:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(70) NOT NULL,
  `national_id` varchar(9) NOT NULL,
  `address` varchar(50) DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `pass` varchar(20) NOT NULL,
  `role` varchar(10) NOT NULL,
  `class_grade` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `national_id`, `address`, `birth_date`, `email`, `pass`, `role`, `class_grade`) VALUES
(1, 'Adel Mansour', '402101234', 'Ramallah - Al-Bireh', '1980-03-10', 'adel.mansour@school.ps', 'pass1234', 'Registrar', NULL),
(2, 'Ahmad Jaber', '402101235', 'Ramallah - Al-Masyoun', '1978-05-15', 'ahmad.jaber@school.ps', 'pass1234', 'Teacher', NULL),
(3, 'Sara Hussein', '402101236', 'Ramallah - Al-Tireh', '1985-11-22', 'sara.hussein@school.ps', 'pass1234', 'Teacher', NULL),
(4, 'Mohammad Ali', '402101237', 'Ramallah - Ein Munjid', '1982-01-09', 'mohammad.ali@school.ps', 'pass1234', 'Teacher', NULL),
(5, 'Fatima Khaled', '402101238', 'Ramallah - Beitunia', '1990-07-30', 'fatima.khaled@school.ps', 'pass1234', 'Teacher', NULL),
(6, 'Jamal Saeed', '402101239', 'Ramallah - Al-Irsal', '1975-04-04', 'jamal.saeed@school.ps', 'pass1234', 'Teacher', NULL),
(7, 'Aisha Talal', '402101240', 'Ramallah - Al-Nuzha', '1988-12-19', 'aisha.talal@school.ps', 'pass1234', 'Teacher', NULL),
(8, 'Manal Mahmoud', '402101241', 'Ramallah - Al-Tireh', '1991-08-11', 'manal.mahmoud@school.ps', 'pass1234', 'Teacher', NULL),
(9, 'Ibrahim Nasser', '402101242', 'Ramallah - Um Al-Sharayet', '1983-09-23', 'ibrahim.nasser@school.ps', 'pass1234', 'Teacher', NULL),
(10, 'Ahmad Adel', '402101243', 'Ramallah - Beitunia', '2015-02-14', 'ahmad.adel@student.ps', 'pass1234', 'Student', 1),
(11, 'Reem Ali', '402101244', 'Ramallah - Al-Tireh', '2014-06-20', 'reem.ali@student.ps', 'pass1234', 'Student', 2),
(12, 'Sami Jihad', '402101245', 'Ramallah - Al-Masyoun', '2013-10-08', 'sami.jihad@student.ps', 'pass1234', 'Student', 4),
(13, 'Nora Sami', '402101246', 'Ramallah - Al-Irsal', '2015-01-26', 'nora.sami@student.ps', 'pass1234', 'Student', 12),
(14, 'Abdullah Ahmad', '402101247', 'Ramallah - Ein Munjid', '2014-04-12', 'abdullah.ahmad@student.ps', 'pass1234', 'Student', 3),
(17, 'Mira alabed', '402123456', 'ramallah', '2016-05-17', 'mira@school.ps', 'pass1234', 'Student', 5),
(18, 'Test1', '123456798', 'rammalah', '2018-02-06', 'test@school.ps', 'pass1234', 'Student', 2),
(19, 'Sidra', '402132897', 'ramalah_alterah', '2011-12-15', 'sidra@school.ps', 'pass1234', 'Student', 8),
(20, 'Test2', '789456123', 'terah', '2017-06-13', 'test2@school.ps', 'pass1234', 'Student', 2),
(23, 'abdallah ha', '789653214', 'ramallah', '2015-06-12', 'adgs@school.ps', 'pass1234', 'student', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `assignments`
--
ALTER TABLE `assignments`
  ADD PRIMARY KEY (`assignment_id`),
  ADD KEY `subject_id` (`subject_id`),
  ADD KEY `teacher_id` (`teacher_id`);

--
-- Indexes for table `assignment_replies`
--
ALTER TABLE `assignment_replies`
  ADD PRIMARY KEY (`reply_id`),
  ADD KEY `assignment_id` (`assignment_id`);

--
-- Indexes for table `class_schedule`
--
ALTER TABLE `class_schedule`
  ADD PRIMARY KEY (`schedule_id`),
  ADD KEY `teacher_id` (`teacher_id`),
  ADD KEY `subject_id` (`subject_id`);

--
-- Indexes for table `exams`
--
ALTER TABLE `exams`
  ADD PRIMARY KEY (`exam_id`),
  ADD KEY `subject_id` (`subject_id`);

--
-- Indexes for table `learning_resources`
--
ALTER TABLE `learning_resources`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `marks`
--
ALTER TABLE `marks`
  ADD PRIMARY KEY (`mark_id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `subject_id` (`subject_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `message_replies`
--
ALTER TABLE `message_replies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `message_id` (`message_id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `studentschedule`
--
ALTER TABLE `studentschedule`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `subject_id` (`subject_id`),
  ADD KEY `teacher_id` (`teacher_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`subject_id`),
  ADD KEY `teacher_id` (`teacher_id`);

--
-- Indexes for table `submissions`
--
ALTER TABLE `submissions`
  ADD PRIMARY KEY (`submission_id`),
  ADD KEY `assignment_id` (`assignment_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `surveys`
--
ALTER TABLE `surveys`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `survey_answers`
--
ALTER TABLE `survey_answers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `teacherschedule`
--
ALTER TABLE `teacherschedule`
  ADD PRIMARY KEY (`schedule_id`),
  ADD KEY `teacher_id` (`teacher_id`),
  ADD KEY `subject_id` (`subject_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `national_id` (`national_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `assignments`
--
ALTER TABLE `assignments`
  MODIFY `assignment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `assignment_replies`
--
ALTER TABLE `assignment_replies`
  MODIFY `reply_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `class_schedule`
--
ALTER TABLE `class_schedule`
  MODIFY `schedule_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=531;

--
-- AUTO_INCREMENT for table `exams`
--
ALTER TABLE `exams`
  MODIFY `exam_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `learning_resources`
--
ALTER TABLE `learning_resources`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `marks`
--
ALTER TABLE `marks`
  MODIFY `mark_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `message_replies`
--
ALTER TABLE `message_replies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `studentschedule`
--
ALTER TABLE `studentschedule`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `subject_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `submissions`
--
ALTER TABLE `submissions`
  MODIFY `submission_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `surveys`
--
ALTER TABLE `surveys`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `survey_answers`
--
ALTER TABLE `survey_answers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `teacherschedule`
--
ALTER TABLE `teacherschedule`
  MODIFY `schedule_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assignments`
--
ALTER TABLE `assignments`
  ADD CONSTRAINT `assignments_ibfk_1` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`),
  ADD CONSTRAINT `assignments_ibfk_2` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `class_schedule`
--
ALTER TABLE `class_schedule`
  ADD CONSTRAINT `class_schedule_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `class_schedule_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`);

--
-- Constraints for table `exams`
--
ALTER TABLE `exams`
  ADD CONSTRAINT `exams_ibfk_1` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`);

--
-- Constraints for table `marks`
--
ALTER TABLE `marks`
  ADD CONSTRAINT `marks_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `marks_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`);

--
-- Constraints for table `message_replies`
--
ALTER TABLE `message_replies`
  ADD CONSTRAINT `message_replies_ibfk_1` FOREIGN KEY (`message_id`) REFERENCES `messages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `studentschedule`
--
ALTER TABLE `studentschedule`
  ADD CONSTRAINT `studentschedule_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `studentschedule_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`),
  ADD CONSTRAINT `studentschedule_ibfk_3` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `subjects`
--
ALTER TABLE `subjects`
  ADD CONSTRAINT `subjects_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `submissions`
--
ALTER TABLE `submissions`
  ADD CONSTRAINT `submissions_ibfk_1` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`),
  ADD CONSTRAINT `submissions_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `teacherschedule`
--
ALTER TABLE `teacherschedule`
  ADD CONSTRAINT `teacherschedule_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `teacherschedule_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
