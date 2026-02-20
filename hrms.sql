-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 20, 2026 at 08:56 PM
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
-- Database: `hrms`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendances`
--

CREATE TABLE `attendances` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `status` enum('Present','Absent') DEFAULT 'Absent',
  `approvalStatus` enum('Pending','Approved','Rejected') DEFAULT 'Pending',
  `times` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`times`)),
  `inOutStatus` enum('IN','OUT') DEFAULT 'OUT',
  `totalHours` float DEFAULT 0,
  `checkInCount` int(11) DEFAULT 0,
  `checkOutCount` int(11) DEFAULT 0,
  `date` date NOT NULL,
  `shiftStart` time DEFAULT NULL,
  `shiftEnd` time DEFAULT NULL,
  `approvedBy` int(11) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendances`
--

INSERT INTO `attendances` (`id`, `userId`, `status`, `approvalStatus`, `times`, `inOutStatus`, `totalHours`, `checkInCount`, `checkOutCount`, `date`, `shiftStart`, `shiftEnd`, `approvedBy`, `createdAt`, `updatedAt`) VALUES
(2, 3, 'Absent', 'Approved', '\"\\\"[{\\\\\\\"checkIn\\\\\\\":\\\\\\\"2026-02-18T10:15:08.380Z\\\\\\\",\\\\\\\"checkOut\\\\\\\":null}]\\\"\"', 'OUT', 5, 1, 1, '2026-02-19', NULL, NULL, NULL, '2026-02-19 10:15:08', '2026-02-19 20:38:04'),
(4, 3, 'Absent', 'Pending', '\"[{\\\"checkIn\\\":\\\"2026-02-20T10:30:06.680Z\\\",\\\"checkOut\\\":null}]\"', 'IN', 0, 1, 0, '2026-02-20', NULL, NULL, NULL, '2026-02-20 10:30:06', '2026-02-20 10:30:06');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `department_id` int(11) NOT NULL,
  `department_name` varchar(255) DEFAULT NULL,
  `manager_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employeeattendance`
--

CREATE TABLE `employeeattendance` (
  `employee_email` varchar(255) NOT NULL,
  `status` varchar(255) DEFAULT NULL,
  `employee_name` varchar(255) DEFAULT NULL,
  `timelogs` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`timelogs`)),
  `shift_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `position` varchar(255) DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  `joiningDate` date DEFAULT NULL,
  `Name` varchar(255) DEFAULT NULL,
  `reportingManagerId` int(11) DEFAULT NULL,
  `shiftName` varchar(255) DEFAULT NULL,
  `shiftStartTime` time DEFAULT NULL,
  `shiftEndTime` time DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `addedBy` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `userId`, `position`, `department`, `salary`, `joiningDate`, `Name`, `reportingManagerId`, `shiftName`, `shiftStartTime`, `shiftEndTime`, `createdAt`, `updatedAt`, `addedBy`) VALUES
(2, 3, 'Software Developer', 'Software development and testing', 9.00, '2026-02-25', 'Snehal Pawar', NULL, NULL, NULL, NULL, '2026-02-18 16:48:00', '2026-02-20 18:18:14', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `employee_details`
--

CREATE TABLE `employee_details` (
  `employee_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL,
  `position` varchar(255) DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  `date_of_joining` date DEFAULT NULL,
  `employment_type` enum('Full-time','Part-time','Contract') DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hiring`
--

CREATE TABLE `hiring` (
  `phone` varchar(255) NOT NULL,
  `date` varchar(255) DEFAULT NULL,
  `assignedTo` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `interviewFeedback` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`interviewFeedback`)),
  `joiningInterest` varchar(255) DEFAULT NULL,
  `lastUpdated` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `resumeurl` varchar(255) DEFAULT NULL,
  `role` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hiring_jd`
--

CREATE TABLE `hiring_jd` (
  `id` int(11) NOT NULL,
  `role` varchar(255) DEFAULT NULL,
  `createdAt` varchar(255) DEFAULT NULL,
  `EmploymentType` varchar(255) DEFAULT NULL,
  `JobOverview` text DEFAULT NULL,
  `NumberofVacancies` varchar(255) DEFAULT NULL,
  `RolesAndResponsibilities` text DEFAULT NULL,
  `SkillsAndQualifications` text DEFAULT NULL,
  `Status` varchar(255) DEFAULT NULL,
  `WhatWeOffer` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `interns_task`
--

CREATE TABLE `interns_task` (
  `task_id` varchar(255) NOT NULL,
  `createdAt` varchar(255) DEFAULT NULL,
  `assignedTo` varchar(255) DEFAULT NULL,
  `comments` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`comments`)),
  `createdBy` varchar(255) DEFAULT NULL,
  `createdUserEmail` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `duedate` varchar(255) DEFAULT NULL,
  `priority` varchar(255) DEFAULT NULL,
  `startdate` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leaverequests`
--

CREATE TABLE `leaverequests` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `leaveType` enum('Sick Leave','Casual Leave','Earned Leave','Maternity Leave','Paternity Leave') NOT NULL,
  `startDate` date NOT NULL,
  `endDate` date NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leaves`
--

CREATE TABLE `leaves` (
  `leave_id` int(11) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `leave_type` enum('Sick','Casual','Paid','Unpaid') DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('Pending','Approved','Rejected') DEFAULT NULL,
  `reason` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payroll`
--

CREATE TABLE `payroll` (
  `payroll_id` int(11) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `base_salary` decimal(10,2) DEFAULT NULL,
  `bonuses` decimal(10,2) DEFAULT NULL,
  `deductions` decimal(10,2) DEFAULT NULL,
  `net_salary` decimal(10,2) GENERATED ALWAYS AS (`base_salary` + `bonuses` - `deductions`) STORED,
  `payment_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payrolls`
--

CREATE TABLE `payrolls` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `salary` float NOT NULL,
  `month` varchar(255) NOT NULL,
  `status` enum('pending','paid') DEFAULT 'pending',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `performance_reviews`
--

CREATE TABLE `performance_reviews` (
  `review_id` int(11) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `reviewer_id` int(11) DEFAULT NULL,
  `review_date` date DEFAULT NULL,
  `rating` int(11) DEFAULT NULL CHECK (`rating` between 1 and 5),
  `comments` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recruitment`
--

CREATE TABLE `recruitment` (
  `application_id` int(11) NOT NULL,
  `job_role` varchar(255) DEFAULT NULL,
  `candidate_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `resume_url` varchar(255) DEFAULT NULL,
  `status` enum('Applied','Shortlisted','Interviewed','Hired','Rejected') DEFAULT NULL,
  `applied_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shifts`
--

CREATE TABLE `shifts` (
  `shift_id` varchar(255) NOT NULL,
  `shift_name` varchar(255) DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `breaks` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`breaks`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_tickets`
--

CREATE TABLE `support_tickets` (
  `ticket_id` varchar(255) NOT NULL,
  `client_name` varchar(255) DEFAULT NULL,
  `assignedTo` varchar(255) DEFAULT NULL,
  `comments` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`comments`)),
  `createdAt` varchar(255) DEFAULT NULL,
  `createdBy` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `test_questions`
--

CREATE TABLE `test_questions` (
  `phone` varchar(255) NOT NULL,
  `date` varchar(255) NOT NULL,
  `level` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `numberOfQuestions` int(11) DEFAULT NULL,
  `questions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`questions`)),
  `role` varchar(255) DEFAULT NULL,
  `UserAnswers` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`UserAnswers`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `training_sessions`
--

CREATE TABLE `training_sessions` (
  `session_id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `trainer_name` varchar(255) DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL,
  `session_date` date DEFAULT NULL,
  `duration_hours` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `role` enum('Admin','HR','Employee') NOT NULL DEFAULT 'Employee',
  `name` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `role`, `name`, `password`, `createdAt`, `updatedAt`) VALUES
(1, 'admin@hrms.com', 'Admin', 'Admin User', '$2b$10$y6uP8fbUT6WDHmdcFvcUt.gREjJSHzMZnu9dO1.v5aoA/OUv2iquy', '2026-02-18 12:46:04', '2026-02-18 12:46:04'),
(3, 'snehalpawar@stts.com', 'Employee', 'Snehal Pawar', '$2b$10$ogJan.40cuwzOTkvygz/0eOa2xPgELn0l5kvXyQgJPmL3Tp/GQL0y', '2026-02-18 16:48:00', '2026-02-18 16:48:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `userId` (`userId`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`department_id`),
  ADD UNIQUE KEY `department_name` (`department_name`),
  ADD KEY `manager_id` (`manager_id`);

--
-- Indexes for table `employeeattendance`
--
ALTER TABLE `employeeattendance`
  ADD PRIMARY KEY (`employee_email`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD KEY `userId` (`userId`),
  ADD KEY `addedBy` (`addedBy`);

--
-- Indexes for table `employee_details`
--
ALTER TABLE `employee_details`
  ADD PRIMARY KEY (`employee_id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `hiring`
--
ALTER TABLE `hiring`
  ADD PRIMARY KEY (`phone`),
  ADD KEY `fk_hiring_role` (`role`);

--
-- Indexes for table `hiring_jd`
--
ALTER TABLE `hiring_jd`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role` (`role`);

--
-- Indexes for table `interns_task`
--
ALTER TABLE `interns_task`
  ADD PRIMARY KEY (`task_id`);

--
-- Indexes for table `leaverequests`
--
ALTER TABLE `leaverequests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `userId` (`userId`);

--
-- Indexes for table `leaves`
--
ALTER TABLE `leaves`
  ADD PRIMARY KEY (`leave_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `payroll`
--
ALTER TABLE `payroll`
  ADD PRIMARY KEY (`payroll_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `payrolls`
--
ALTER TABLE `payrolls`
  ADD PRIMARY KEY (`id`),
  ADD KEY `userId` (`userId`);

--
-- Indexes for table `performance_reviews`
--
ALTER TABLE `performance_reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `reviewer_id` (`reviewer_id`);

--
-- Indexes for table `recruitment`
--
ALTER TABLE `recruitment`
  ADD PRIMARY KEY (`application_id`);

--
-- Indexes for table `shifts`
--
ALTER TABLE `shifts`
  ADD PRIMARY KEY (`shift_id`);

--
-- Indexes for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`ticket_id`);

--
-- Indexes for table `test_questions`
--
ALTER TABLE `test_questions`
  ADD PRIMARY KEY (`phone`,`date`,`name`),
  ADD KEY `fk_test_questions_role` (`role`);

--
-- Indexes for table `training_sessions`
--
ALTER TABLE `training_sessions`
  ADD PRIMARY KEY (`session_id`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attendances`
--
ALTER TABLE `attendances`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `department_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `employee_details`
--
ALTER TABLE `employee_details`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hiring_jd`
--
ALTER TABLE `hiring_jd`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `leaverequests`
--
ALTER TABLE `leaverequests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `leaves`
--
ALTER TABLE `leaves`
  MODIFY `leave_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payroll`
--
ALTER TABLE `payroll`
  MODIFY `payroll_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payrolls`
--
ALTER TABLE `payrolls`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `performance_reviews`
--
ALTER TABLE `performance_reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `recruitment`
--
ALTER TABLE `recruitment`
  MODIFY `application_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `training_sessions`
--
ALTER TABLE `training_sessions`
  MODIFY `session_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendances`
--
ALTER TABLE `attendances`
  ADD CONSTRAINT `attendances_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_10` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_11` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_12` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_13` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_14` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_15` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_16` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_17` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_18` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_19` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_2` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_20` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_21` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_22` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_23` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_3` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_4` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_5` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_6` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_7` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_8` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `attendances_ibfk_9` FOREIGN KEY (`userId`) REFERENCES `users` (`id`);

--
-- Constraints for table `departments`
--
ALTER TABLE `departments`
  ADD CONSTRAINT `departments_ibfk_1` FOREIGN KEY (`manager_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_10` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_11` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_12` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_13` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_14` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_15` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_16` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_17` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_18` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_19` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_2` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_20` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_21` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_22` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_23` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_24` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_25` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_26` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_27` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_28` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_29` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_3` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_30` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_31` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_32` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_33` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_34` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_35` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_36` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_37` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_38` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_39` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_4` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_40` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_41` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_42` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_43` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_44` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_45` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_46` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_5` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_6` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_7` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `employees_ibfk_8` FOREIGN KEY (`addedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_9` FOREIGN KEY (`userId`) REFERENCES `users` (`id`);

--
-- Constraints for table `employee_details`
--
ALTER TABLE `employee_details`
  ADD CONSTRAINT `employee_details_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `employee_details_ibfk_2` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE SET NULL;

--
-- Constraints for table `hiring`
--
ALTER TABLE `hiring`
  ADD CONSTRAINT `fk_hiring_role` FOREIGN KEY (`role`) REFERENCES `hiring_jd` (`role`);

--
-- Constraints for table `leaverequests`
--
ALTER TABLE `leaverequests`
  ADD CONSTRAINT `leaverequests_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_10` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_11` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_12` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_13` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_14` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_15` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_16` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_17` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_18` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_19` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_2` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_20` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_21` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_22` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_23` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_3` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_4` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_5` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_6` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_7` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_8` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `leaverequests_ibfk_9` FOREIGN KEY (`userId`) REFERENCES `users` (`id`);

--
-- Constraints for table `leaves`
--
ALTER TABLE `leaves`
  ADD CONSTRAINT `leaves_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee_details` (`employee_id`) ON DELETE CASCADE;

--
-- Constraints for table `payroll`
--
ALTER TABLE `payroll`
  ADD CONSTRAINT `payroll_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee_details` (`employee_id`) ON DELETE CASCADE;

--
-- Constraints for table `payrolls`
--
ALTER TABLE `payrolls`
  ADD CONSTRAINT `payrolls_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_10` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_11` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_12` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_13` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_14` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_15` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_16` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_17` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_18` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_19` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_2` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_20` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_21` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_22` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_23` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_3` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_4` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_5` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_6` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_7` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_8` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `payrolls_ibfk_9` FOREIGN KEY (`userId`) REFERENCES `users` (`id`);

--
-- Constraints for table `performance_reviews`
--
ALTER TABLE `performance_reviews`
  ADD CONSTRAINT `performance_reviews_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee_details` (`employee_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `performance_reviews_ibfk_2` FOREIGN KEY (`reviewer_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `test_questions`
--
ALTER TABLE `test_questions`
  ADD CONSTRAINT `fk_test_questions_phone` FOREIGN KEY (`phone`) REFERENCES `hiring` (`phone`),
  ADD CONSTRAINT `fk_test_questions_role` FOREIGN KEY (`role`) REFERENCES `hiring_jd` (`role`);

--
-- Constraints for table `training_sessions`
--
ALTER TABLE `training_sessions`
  ADD CONSTRAINT `training_sessions_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
