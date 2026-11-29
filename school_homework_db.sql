-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 28, 2026 at 09:27 PM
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
-- Database: `school_homework_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `assignments`
--

CREATE TABLE `assignments` (
  `assignment_id` int(11) NOT NULL,
  `title` varchar(120) NOT NULL,
  `type_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `term_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `instructions` text DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `issue_date` date NOT NULL,
  `due_date` date NOT NULL,
  `max_score` decimal(5,2) NOT NULL DEFAULT 100.00,
  `submission_mode` enum('Written','Online Upload','Oral','Practical') NOT NULL DEFAULT 'Written',
  `status` enum('Draft','Issued','Closed','Marked','Returned') NOT NULL DEFAULT 'Draft',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assignments`
--

INSERT INTO `assignments` (`assignment_id`, `title`, `type_id`, `subject_id`, `class_id`, `term_id`, `teacher_id`, `instructions`, `file_path`, `file_name`, `issue_date`, `due_date`, `max_score`, `submission_mode`, `status`, `created_at`, `updated_at`) VALUES
(2, 'sst exercise', 1, 1, 1, 1, 1, 'please do all questions', NULL, NULL, '2026-09-29', '2026-10-15', 100.00, 'Written', 'Issued', '2026-09-29 12:21:22', NULL),
(8, 'geography assigment', 1, 8, 1, 1, 1, 'answer the question', 'uploads/1793015081_6adf3d29bff6a.docx', 'qr report.docx', '0000-00-00', '2026-11-30', 100.00, 'Written', 'Draft', '2026-10-26 14:44:41', NULL),
(9, 'english quiz', 1, 2, 1, 1, 1, 'answer only one question', NULL, NULL, '0000-00-00', '2026-11-30', 100.00, 'Written', 'Draft', '2026-10-26 16:50:28', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `assignment_attachments`
--

CREATE TABLE `assignment_attachments` (
  `attachment_id` int(11) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `file_name` varchar(150) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_type` varchar(30) DEFAULT NULL,
  `uploaded_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `assignment_recipients`
--

CREATE TABLE `assignment_recipients` (
  `recipient_id` bigint(20) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `issued_at` datetime NOT NULL DEFAULT current_timestamp(),
  `is_exempted` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `assignment_types`
--

CREATE TABLE `assignment_types` (
  `type_id` int(11) NOT NULL,
  `type_name` varchar(60) NOT NULL,
  `default_duration_days` tinyint(4) DEFAULT NULL,
  `counts_towards_ca` tinyint(1) NOT NULL DEFAULT 1,
  `description` varchar(200) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assignment_types`
--

INSERT INTO `assignment_types` (`type_id`, `type_name`, `default_duration_days`, `counts_towards_ca`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Homework', 3, 1, 'Regular daily or weekly take-home tasks', '2026-09-18 12:29:33', NULL),
(2, 'Project', 14, 1, 'In-depth research or practical project', '2026-09-18 12:29:33', NULL),
(3, 'Holiday Package', 21, 0, 'Work set for long holiday breaks', '2026-09-18 12:29:33', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `log_id` bigint(20) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(30) NOT NULL,
  `table_affected` varchar(60) NOT NULL,
  `record_id` varchar(40) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `action_time` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `classes`
--

CREATE TABLE `classes` (
  `class_id` int(11) NOT NULL,
  `class_name` varchar(30) NOT NULL,
  `stream` varchar(20) DEFAULT NULL,
  `school_level` enum('Nursery','Primary','Secondary') NOT NULL,
  `class_teacher_id` int(11) DEFAULT NULL,
  `capacity` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `classes`
--

INSERT INTO `classes` (`class_id`, `class_name`, `stream`, `school_level`, `class_teacher_id`, `capacity`, `created_at`, `updated_at`) VALUES
(1, 'P.4', 'East', 'Primary', 1, 40, '2026-09-18 12:58:20', NULL),
(2, 'Primary Two (P.2)', NULL, 'Nursery', NULL, NULL, '2026-10-26 12:07:35', NULL),
(3, 'Primary Three (P.3)', NULL, 'Nursery', NULL, NULL, '2026-10-26 12:07:35', NULL),
(4, 'Primary Four (P.4)', NULL, 'Nursery', NULL, NULL, '2026-10-26 12:07:35', NULL),
(5, 'Primary Five (P.5)', NULL, 'Nursery', NULL, NULL, '2026-10-26 12:07:35', NULL),
(6, 'Primary Six (P.6)', NULL, 'Nursery', NULL, NULL, '2026-10-26 12:07:35', NULL),
(7, 'Primary Seven (P.7)', NULL, 'Nursery', NULL, NULL, '2026-10-26 12:07:35', NULL),
(8, 'Senior One (S.1)', NULL, 'Nursery', NULL, NULL, '2026-10-26 12:07:35', NULL),
(9, 'Senior Two (S.2)', NULL, 'Nursery', NULL, NULL, '2026-10-26 12:07:35', NULL),
(10, 'Senior Three (S.3)', NULL, 'Nursery', NULL, NULL, '2026-10-26 12:07:35', NULL),
(11, 'Senior Four (S.4)', NULL, 'Nursery', NULL, NULL, '2026-10-26 12:07:35', NULL),
(12, 'Senior Five (S.5)', NULL, 'Nursery', NULL, NULL, '2026-10-26 12:07:35', NULL),
(13, 'Senior Six (S.6)', NULL, 'Nursery', NULL, NULL, '2026-10-26 12:07:35', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `homework_load`
--

CREATE TABLE `homework_load` (
  `load_id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `term_id` int(11) NOT NULL,
  `week_no` tinyint(4) NOT NULL,
  `assignments_issued` int(11) NOT NULL DEFAULT 0,
  `estimated_hours` decimal(5,2) DEFAULT NULL,
  `completion_rate` decimal(5,2) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `marking`
--

CREATE TABLE `marking` (
  `marking_id` bigint(20) NOT NULL,
  `submission_id` bigint(20) NOT NULL,
  `marker_id` int(11) NOT NULL,
  `score` decimal(5,2) DEFAULT NULL,
  `grade` varchar(5) DEFAULT NULL,
  `feedback` varchar(500) DEFAULT NULL,
  `marked_at` datetime DEFAULT NULL,
  `returned_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reminders`
--

CREATE TABLE `reminders` (
  `reminder_id` bigint(20) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `reminder_type` enum('Due Soon','Overdue','Not Submitted','Marked') NOT NULL,
  `sent_to` varchar(100) DEFAULT NULL,
  `sent_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rubrics`
--

CREATE TABLE `rubrics` (
  `rubric_id` int(11) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `criterion` varchar(120) NOT NULL,
  `max_points` decimal(5,2) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rubric_scores`
--

CREATE TABLE `rubric_scores` (
  `score_id` bigint(20) NOT NULL,
  `submission_id` bigint(20) NOT NULL,
  `rubric_id` int(11) NOT NULL,
  `points_awarded` decimal(5,2) NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `staff_id` int(11) NOT NULL,
  `staff_no` varchar(20) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `gender` enum('Male','Female') NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `staff_type` enum('Teaching','Non-Teaching','Administration') NOT NULL,
  `status` enum('Active','On Leave','Suspended','Exited') NOT NULL DEFAULT 'Active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`staff_id`, `staff_no`, `first_name`, `last_name`, `gender`, `phone`, `email`, `staff_type`, `status`, `created_at`, `updated_at`) VALUES
(1, 'STF001', 'David', 'Okello', 'Male', '0700000000', 'david@school.com', 'Teaching', 'Active', '2026-09-18 12:58:20', NULL),
(2, 'T001', 'John', 'Mugisha', 'Male', NULL, NULL, 'Teaching', 'Active', '2026-10-19 12:48:54', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `student_id` int(11) NOT NULL,
  `admission_no` varchar(20) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `date_of_birth` date NOT NULL,
  `gender` enum('Male','Female') NOT NULL,
  `school_level` enum('Nursery','Primary','Secondary') NOT NULL,
  `class_id` int(11) DEFAULT NULL,
  `status` enum('Active','Transferred','Graduated','Withdrawn') NOT NULL DEFAULT 'Active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`student_id`, `admission_no`, `first_name`, `last_name`, `date_of_birth`, `gender`, `school_level`, `class_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'S001', 'Sarah', 'Akello', '2010-05-12', 'Female', 'Secondary', NULL, 'Active', '2026-10-19 12:48:54', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `subject_id` int(11) NOT NULL,
  `subject_code` varchar(15) NOT NULL,
  `subject_name` varchar(60) NOT NULL,
  `school_level` enum('Nursery','Primary','Secondary') NOT NULL,
  `is_core` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`subject_id`, `subject_code`, `subject_name`, `school_level`, `is_core`, `created_at`, `updated_at`) VALUES
(1, 'MTC', 'Mathematics', 'Primary', 1, '2026-09-18 12:58:20', NULL),
(2, 'ENG', 'English Language', 'Nursery', 1, '2026-10-26 12:07:35', NULL),
(3, 'SCI', 'Integrated Science', 'Nursery', 1, '2026-10-26 12:07:35', NULL),
(4, 'SST', 'Social Studies', 'Nursery', 1, '2026-10-26 12:07:35', NULL),
(5, 'PHY', 'Physics', 'Nursery', 1, '2026-10-26 12:07:35', NULL),
(6, 'CHEM', 'Chemistry', 'Nursery', 1, '2026-10-26 12:07:35', NULL),
(7, 'BIO', 'Biology', 'Nursery', 1, '2026-10-26 12:07:35', NULL),
(8, 'GEO', 'Geography', 'Nursery', 1, '2026-10-26 12:07:35', NULL),
(9, 'HIST', 'History', 'Nursery', 1, '2026-10-26 12:07:35', NULL),
(10, 'ICT', 'Information and Communication Technology', 'Nursery', 1, '2026-10-26 12:07:35', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `submissions`
--

CREATE TABLE `submissions` (
  `submission_id` bigint(20) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `text_answer` text DEFAULT NULL,
  `is_late` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('Not Submitted','Submitted','Late','Marked','Returned','Resubmit') NOT NULL DEFAULT 'Not Submitted',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `score` decimal(5,2) DEFAULT NULL,
  `grade` varchar(10) DEFAULT NULL,
  `feedback` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `submissions`
--

INSERT INTO `submissions` (`submission_id`, `assignment_id`, `student_id`, `submitted_at`, `file_path`, `text_answer`, `is_late`, `status`, `created_at`, `updated_at`, `score`, `grade`, `feedback`) VALUES
(1, 2, 1, '2026-10-26 14:18:53', NULL, 'living things are those that have life', 1, 'Submitted', '2026-10-26 14:18:53', NULL, NULL, NULL, NULL),
(2, 8, 1, '2026-10-26 14:48:40', NULL, 'sir find these document', 0, 'Submitted', '2026-10-26 14:48:40', NULL, NULL, NULL, NULL),
(3, 8, 1, '2026-10-26 15:27:56', NULL, 'montains in uganda are mt elgon, rwenzori', 0, 'Submitted', '2026-10-26 15:27:56', NULL, NULL, NULL, NULL),
(4, 8, 1, '2026-10-26 15:29:23', NULL, 'physical features are natural resources', 0, 'Submitted', '2026-10-26 15:29:23', NULL, NULL, NULL, NULL),
(5, 8, 1, '2026-10-26 16:46:38', NULL, 'physical features are natural resources', 0, 'Submitted', '2026-10-26 16:46:38', NULL, NULL, NULL, NULL),
(6, 9, 1, '2026-10-26 16:51:31', NULL, 'nouns are words we use in our daily life', 0, '', '2026-10-26 16:51:31', '2026-10-26 17:31:16', 70.00, 'B', 'good');

-- --------------------------------------------------------

--
-- Table structure for table `terms`
--

CREATE TABLE `terms` (
  `term_id` int(11) NOT NULL,
  `academic_year` varchar(9) NOT NULL,
  `term_name` enum('Term 1','Term 2','Term 3') NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `terms`
--

INSERT INTO `terms` (`term_id`, `academic_year`, `term_name`, `start_date`, `end_date`, `is_current`, `created_at`, `updated_at`) VALUES
(1, '2026', 'Term 1', '2026-02-01', '2026-05-15', 1, '2026-09-18 12:29:33', NULL),
(2, '2026', 'Term 2', '0000-00-00', '0000-00-00', 0, '2026-10-26 12:18:58', NULL),
(3, '2026', 'Term 3', '0000-00-00', '0000-00-00', 0, '2026-10-26 12:18:58', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `role` enum('Administrator','Head Teacher','Director of Studies','Teacher','Student') NOT NULL,
  `linked_id` int(11) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_login` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `password_hash`, `full_name`, `role`, `linked_id`, `is_active`, `last_login`, `created_at`, `updated_at`) VALUES
(1, 'student1', 'password123', 'Kaladi Esther', 'Student', NULL, 1, NULL, '2026-10-28 22:23:22', NULL),
(2, 'teacher1', 'password123', 'Sample Teacher', 'Teacher', NULL, 1, NULL, '2026-10-28 22:23:22', NULL),
(7, 'teacher_john', '$2a$10$X7vH7yQG2S5oV1pZk8z7O.m2W9y8H5n3x2V1pZk8z7O.m2W9y8H5n', 'John Teacher', 'Teacher', NULL, 1, NULL, '2026-10-28 18:27:24', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assignments`
--
ALTER TABLE `assignments`
  ADD PRIMARY KEY (`assignment_id`),
  ADD KEY `fk_assignments_type_id` (`type_id`),
  ADD KEY `fk_assignments_subject_id` (`subject_id`),
  ADD KEY `fk_assignments_class_id` (`class_id`),
  ADD KEY `fk_assignments_term_id` (`term_id`),
  ADD KEY `fk_assignments_teacher_id` (`teacher_id`);

--
-- Indexes for table `assignment_attachments`
--
ALTER TABLE `assignment_attachments`
  ADD PRIMARY KEY (`attachment_id`),
  ADD KEY `fk_assignment_attachments_assignment_id` (`assignment_id`);

--
-- Indexes for table `assignment_recipients`
--
ALTER TABLE `assignment_recipients`
  ADD PRIMARY KEY (`recipient_id`),
  ADD KEY `fk_assignment_recipients_assignment_id` (`assignment_id`),
  ADD KEY `fk_assignment_recipients_student_id` (`student_id`);

--
-- Indexes for table `assignment_types`
--
ALTER TABLE `assignment_types`
  ADD PRIMARY KEY (`type_id`),
  ADD UNIQUE KEY `type_name` (`type_name`);

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `fk_audit_log_user_id` (`user_id`);

--
-- Indexes for table `classes`
--
ALTER TABLE `classes`
  ADD PRIMARY KEY (`class_id`),
  ADD KEY `fk_classes_class_teacher_id` (`class_teacher_id`);

--
-- Indexes for table `homework_load`
--
ALTER TABLE `homework_load`
  ADD PRIMARY KEY (`load_id`),
  ADD KEY `fk_homework_load_class_id` (`class_id`),
  ADD KEY `fk_homework_load_term_id` (`term_id`);

--
-- Indexes for table `marking`
--
ALTER TABLE `marking`
  ADD PRIMARY KEY (`marking_id`),
  ADD UNIQUE KEY `submission_id` (`submission_id`),
  ADD KEY `fk_marking_marker_id` (`marker_id`);

--
-- Indexes for table `reminders`
--
ALTER TABLE `reminders`
  ADD PRIMARY KEY (`reminder_id`),
  ADD KEY `fk_reminders_assignment_id` (`assignment_id`),
  ADD KEY `fk_reminders_student_id` (`student_id`);

--
-- Indexes for table `rubrics`
--
ALTER TABLE `rubrics`
  ADD PRIMARY KEY (`rubric_id`),
  ADD KEY `fk_rubrics_assignment_id` (`assignment_id`);

--
-- Indexes for table `rubric_scores`
--
ALTER TABLE `rubric_scores`
  ADD PRIMARY KEY (`score_id`),
  ADD KEY `fk_rubric_scores_submission_id` (`submission_id`),
  ADD KEY `fk_rubric_scores_rubric_id` (`rubric_id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`staff_id`),
  ADD UNIQUE KEY `staff_no` (`staff_no`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`student_id`),
  ADD UNIQUE KEY `admission_no` (`admission_no`),
  ADD KEY `fk_students_class_id` (`class_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`subject_id`),
  ADD UNIQUE KEY `subject_code` (`subject_code`);

--
-- Indexes for table `submissions`
--
ALTER TABLE `submissions`
  ADD PRIMARY KEY (`submission_id`),
  ADD KEY `fk_submissions_assignment_id` (`assignment_id`),
  ADD KEY `fk_submissions_student_id` (`student_id`);

--
-- Indexes for table `terms`
--
ALTER TABLE `terms`
  ADD PRIMARY KEY (`term_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `assignments`
--
ALTER TABLE `assignments`
  MODIFY `assignment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `assignment_attachments`
--
ALTER TABLE `assignment_attachments`
  MODIFY `attachment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `assignment_recipients`
--
ALTER TABLE `assignment_recipients`
  MODIFY `recipient_id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `assignment_types`
--
ALTER TABLE `assignment_types`
  MODIFY `type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `log_id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `classes`
--
ALTER TABLE `classes`
  MODIFY `class_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `homework_load`
--
ALTER TABLE `homework_load`
  MODIFY `load_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `marking`
--
ALTER TABLE `marking`
  MODIFY `marking_id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reminders`
--
ALTER TABLE `reminders`
  MODIFY `reminder_id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rubrics`
--
ALTER TABLE `rubrics`
  MODIFY `rubric_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rubric_scores`
--
ALTER TABLE `rubric_scores`
  MODIFY `score_id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `staff_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `student_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `subject_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `submissions`
--
ALTER TABLE `submissions`
  MODIFY `submission_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `terms`
--
ALTER TABLE `terms`
  MODIFY `term_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assignments`
--
ALTER TABLE `assignments`
  ADD CONSTRAINT `fk_assignments_class_id` FOREIGN KEY (`class_id`) REFERENCES `classes` (`class_id`),
  ADD CONSTRAINT `fk_assignments_subject_id` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`),
  ADD CONSTRAINT `fk_assignments_teacher_id` FOREIGN KEY (`teacher_id`) REFERENCES `staff` (`staff_id`),
  ADD CONSTRAINT `fk_assignments_term_id` FOREIGN KEY (`term_id`) REFERENCES `terms` (`term_id`),
  ADD CONSTRAINT `fk_assignments_type_id` FOREIGN KEY (`type_id`) REFERENCES `assignment_types` (`type_id`);

--
-- Constraints for table `assignment_attachments`
--
ALTER TABLE `assignment_attachments`
  ADD CONSTRAINT `fk_assignment_attachments_assignment_id` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`);

--
-- Constraints for table `assignment_recipients`
--
ALTER TABLE `assignment_recipients`
  ADD CONSTRAINT `fk_assignment_recipients_assignment_id` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`),
  ADD CONSTRAINT `fk_assignment_recipients_student_id` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD CONSTRAINT `fk_audit_log_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `classes`
--
ALTER TABLE `classes`
  ADD CONSTRAINT `fk_classes_class_teacher_id` FOREIGN KEY (`class_teacher_id`) REFERENCES `staff` (`staff_id`);

--
-- Constraints for table `homework_load`
--
ALTER TABLE `homework_load`
  ADD CONSTRAINT `fk_homework_load_class_id` FOREIGN KEY (`class_id`) REFERENCES `classes` (`class_id`),
  ADD CONSTRAINT `fk_homework_load_term_id` FOREIGN KEY (`term_id`) REFERENCES `terms` (`term_id`);

--
-- Constraints for table `marking`
--
ALTER TABLE `marking`
  ADD CONSTRAINT `fk_marking_marker_id` FOREIGN KEY (`marker_id`) REFERENCES `staff` (`staff_id`),
  ADD CONSTRAINT `fk_marking_submission_id` FOREIGN KEY (`submission_id`) REFERENCES `submissions` (`submission_id`);

--
-- Constraints for table `reminders`
--
ALTER TABLE `reminders`
  ADD CONSTRAINT `fk_reminders_assignment_id` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`),
  ADD CONSTRAINT `fk_reminders_student_id` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `rubrics`
--
ALTER TABLE `rubrics`
  ADD CONSTRAINT `fk_rubrics_assignment_id` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`);

--
-- Constraints for table `rubric_scores`
--
ALTER TABLE `rubric_scores`
  ADD CONSTRAINT `fk_rubric_scores_rubric_id` FOREIGN KEY (`rubric_id`) REFERENCES `rubrics` (`rubric_id`),
  ADD CONSTRAINT `fk_rubric_scores_submission_id` FOREIGN KEY (`submission_id`) REFERENCES `submissions` (`submission_id`);

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `fk_students_class_id` FOREIGN KEY (`class_id`) REFERENCES `classes` (`class_id`);

--
-- Constraints for table `submissions`
--
ALTER TABLE `submissions`
  ADD CONSTRAINT `fk_submissions_assignment_id` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`),
  ADD CONSTRAINT `fk_submissions_student_id` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
