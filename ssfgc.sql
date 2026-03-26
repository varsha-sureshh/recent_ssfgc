-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Mar 05, 2026 at 08:22 AM
-- Server version: 8.0.45-0ubuntu0.24.04.1
-- PHP Version: 8.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ssfgc`
--

-- --------------------------------------------------------

--
-- Table structure for table `admission_info`
--

CREATE TABLE `admission_info` (
  `email` varchar(150) NOT NULL,
  `degree` varchar(50) DEFAULT NULL,
  `integrated_course` varchar(50) DEFAULT NULL,
  `hostel_required` enum('Yes','No') DEFAULT NULL,
  `native_place` varchar(150) DEFAULT NULL,
  `transport_required` enum('Yes','No') DEFAULT NULL,
  `travel_place` varchar(150) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `admission_info`
--

INSERT INTO `admission_info` (`email`, `degree`, `integrated_course`, `hostel_required`, `native_place`, `transport_required`, `travel_place`, `created_at`) VALUES
('mp@mp.com', 'BCA', '', 'Yes', 'dd', 'Yes', 'dd', '2026-02-14 02:11:27'),
('dp@dp.com', 'BCA', '', 'No', '', 'No', '', '2026-02-14 05:38:18'),
('manjuprasad32@gmail.com', 'B.Com', '', 'Yes', 'Bbb', 'Yes', 'Yhggg', '2026-02-14 07:27:25'),
('manjumanjula716@gmail.com', 'B.Com', '', 'Yes', 'Mandya', 'No', '', '2026-02-14 07:46:16'),
('divyasathish255@gmail.com', 'BCA', '', 'No', '', 'No', '', '2026-02-14 08:06:13'),
('Kpganesh218@gmail.com', 'B.Com', 'CA', 'No', '', 'Yes', 'Mysuru bannur road Kokarehundi ', '2026-02-20 07:33:55'),
('sangeethansangeethan33@gmail.com', 'B.Com', 'CA', 'No', '', 'No', '', '2026-03-02 09:23:42');

-- --------------------------------------------------------

--
-- Table structure for table `boards`
--

CREATE TABLE `boards` (
  `board` varchar(200) NOT NULL,
  `id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `boards`
--

INSERT INTO `boards` (`board`, `id`) VALUES
('Andhra Pradesh Board of Intermediate Education', 1),
('Andhra Pradesh Board of Secondary Education', 2),
('Andhra Pradesh Open School Society', 3),
('Assam Board of Secondary Education', 4),
('Bangalore North University', 5),
('Bihar Intermediate Education Council', 6),
('Bihar Sanskrit Shiksha Board', 7),
('Bihar School Examination Board', 8),
('Central Board of Secondary Education (CBSE)', 9),
('Chhatisgarh Board of Secondary Education', 10),
('Council for Indian School Certificate Examinations (ICSE)', 11),
('Department of Technical Education, Bengaluru', 12),
('Goa Board of Secondary & Higher Secondary Education', 13),
('Gujarat Secondary & Higher Secondary Education Board', 14),
('Gulbarga University', 15),
('Haryana Board of Education', 16),
('Haryana Open School', 17),
('Himachal Pradesh Board of School Education', 18),
('J&K State Board of School Education', 19),
('J&K State Open School', 20),
('Jharkhand Academic Council', 21),
('Karnataka Board of the Pre-University Education', 22),
('Karnataka Open School', 23),
('Karnataka School Examination and Assessment Board, Bengaluru', 24),
('Karnataka Secondary Education Examination Board', 25),
('Kerala Board of Higher Secondary Education', 26),
('Kerala Board of Public Examinations', 27),
('Kerala State Open School', 28),
('M.P. State Open School', 29),
('Madhya Pradesh Board of Secondary Education', 30),
('Maharashtra State Board of Secondary and Higher Secondary Education', 31),
('Maharashtra State Board of Secondary and Higher Secondary Education', 32),
('Manipur Board of Secondary Education', 33),
('Manipur Council of Higher Secondary Education', 34),
('Meghalaya Board of School Education', 35),
('Mizoram Board of School Education Chaltlan', 36),
('Nagaland Board of School Education', 37),
('National Institute of Open Schooling', 38),
('Orissa Board of Secondary Education', 39),
('Orissa Board of Secondary Education', 40),
('Orissa Board of Secondary Education', 41),
('Orissa Board of Secondary Education', 42),
('Orissa Council of Higher Secondary Education', 43),
('Others', 44),
('Punjab School Education Board', 45),
('Rabindra Mukta Vidyalaya', 46),
('Rajasthan Board of Secondary Education', 47),
('Rajasthan State Open School', 48),
('Tamil Nadu Board of Higher Secondary Education', 49),
('Tamil Nadu Board of Secondary Education', 50),
('Tripura Board of Secondary Education', 51),
('U.P. Board of High School & Intermediate Education', 52),
('Visvesvaraya Technological University, Belgaum', 53),
('West Bengal Board of Madarsa Education', 54),
('West Bengal Board of Secondary Education', 55),
('West Bengal Council of Higher Secondary Education', 56),
('', 57),
('', 58),
('Andhra Pradesh Board of Intermediate Education', 59),
('Andhra Pradesh Board of Secondary Education', 60),
('Andhra Pradesh Open School Society', 61),
('Assam Board of Secondary Education', 62),
('Bangalore North University', 63),
('Bihar Intermediate Education Council', 64),
('Bihar Sanskrit Shiksha Board', 65),
('Bihar School Examination Board', 66),
('Central Board of Secondary Education (CBSE)', 67),
('Chhatisgarh Board of Secondary Education', 68),
('Council for Indian School Certificate Examinations (ICSE)', 69),
('Department of Technical Education, Bengaluru', 70),
('Goa Board of Secondary & Higher Secondary Education', 71),
('Gujarat Secondary & Higher Secondary Education Board', 72),
('Gulbarga University', 73),
('Haryana Board of Education', 74),
('Haryana Open School', 75),
('Himachal Pradesh Board of School Education', 76),
('J&K State Board of School Education', 77),
('J&K State Open School', 78),
('Jharkhand Academic Council', 79),
('Karnataka Board of the Pre-University Education', 80),
('Karnataka Open School', 81),
('Karnataka School Examination and Assessment Board, Bengaluru', 82),
('Karnataka Secondary Education Examination Board', 83),
('Kerala Board of Higher Secondary Education', 84),
('Kerala Board of Public Examinations', 85),
('Kerala State Open School', 86),
('M.P. State Open School', 87),
('Madhya Pradesh Board of Secondary Education', 88),
('Maharashtra State Board of Secondary and Higher Secondary Education', 89),
('Maharashtra State Board of Secondary and Higher Secondary Education', 90),
('Manipur Board of Secondary Education', 91),
('Manipur Council of Higher Secondary Education', 92),
('Meghalaya Board of School Education', 93),
('Mizoram Board of School Education Chaltlan', 94),
('Nagaland Board of School Education', 95),
('National Institute of Open Schooling', 96),
('Orissa Board of Secondary Education', 97),
('Orissa Board of Secondary Education', 98),
('Orissa Board of Secondary Education', 99),
('Orissa Board of Secondary Education', 100),
('Orissa Council of Higher Secondary Education', 101),
('Others', 102),
('Punjab School Education Board', 103),
('Rabindra Mukta Vidyalaya', 104),
('Rajasthan Board of Secondary Education', 105),
('Rajasthan State Open School', 106),
('Tamil Nadu Board of Higher Secondary Education', 107),
('Tamil Nadu Board of Secondary Education', 108),
('Tripura Board of Secondary Education', 109),
('U.P. Board of High School & Intermediate Education', 110),
('Visvesvaraya Technological University, Belgaum', 111),
('West Bengal Board of Madarsa Education', 112),
('West Bengal Board of Secondary Education', 113),
('West Bengal Council of Higher Secondary Education', 114);

-- --------------------------------------------------------

--
-- Table structure for table `document_uploads`
--

CREATE TABLE `document_uploads` (
  `id` int NOT NULL,
  `aadhar_number` varchar(500) NOT NULL,
  `aadhar_card` varchar(1000) NOT NULL,
  `sslc_marks_card` varchar(1000) NOT NULL,
  `caste_income` varchar(1000) NOT NULL,
  `passport_photo` varchar(1000) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `education_details`
--

CREATE TABLE `education_details` (
  `email` varchar(150) NOT NULL,
  `tenth_school` varchar(255) DEFAULT NULL,
  `tenth_board` varchar(100) DEFAULT NULL,
  `tenth_obtained` int DEFAULT NULL,
  `tenth_max` int DEFAULT NULL,
  `tenth_percentage` decimal(5,2) DEFAULT NULL,
  `eleventh_college` varchar(255) DEFAULT NULL,
  `eleventh_board` varchar(100) DEFAULT NULL,
  `eleventh_obtained` int DEFAULT NULL,
  `eleventh_max` int DEFAULT NULL,
  `eleventh_percentage` decimal(5,2) DEFAULT NULL,
  `twelfth_college` varchar(255) DEFAULT NULL,
  `twelfth_board` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `education_details`
--

INSERT INTO `education_details` (`email`, `tenth_school`, `tenth_board`, `tenth_obtained`, `tenth_max`, `tenth_percentage`, `eleventh_college`, `eleventh_board`, `eleventh_obtained`, `eleventh_max`, `eleventh_percentage`, `twelfth_college`, `twelfth_board`, `created_at`) VALUES
('mp@mp.com', 'kllknlk', 'nlnlnm', 10, 10, 100.00, 'lnlknl', '6454', 10, 200, 5.00, 'lknln', '464646', '2026-02-14 02:06:28'),
('dp@dp.com', 'kllknlk', 'sssssssssss', 50, 50, 100.00, 'lnlknl', 'ISC (CISCE)', 50, 55, 90.91, 'Mam', 'Other', '2026-02-14 05:29:13'),
('manjuprasad32@gmail.com', '1111111111', 'ICSE (CISCE)', 20, 1000, 2.00, 'Fajsn', 'IB (DP)', 94994, 2555555, 3.72, 'Heheh', 'Cambridge (A Levels)', '2026-02-14 07:27:12'),
('manjumanjula716@gmail.com', 'Sadvidya HS', 'KSEAB', 535, 625, 85.60, 'Sadvidya PU College', 'Karnataka PU Board', 530, 600, 88.33, 'Sadvidya PU College', 'Karnataka PU Board', '2026-02-14 07:45:31'),
('divyasathish255@gmail.com', 'Sadvidya HS', 'KSEAB', 500, 600, 83.33, 'Sadvidya PU College', 'Karnataka PU Board', 450, 600, 75.00, 'Sadvidya PU College', 'CBSE', '2026-02-14 08:05:37'),
('Kpganesh218@gmail.com', 'Bantwal Madhava Shenoy High school ', 'KSEAB', 411, 600, 68.50, '', 'Karnataka PU Board', 448, 600, 74.67, 'Badriprasad ji Pu college ', 'Karnataka PU Board', '2026-02-20 07:32:10'),
('sangeethansangeethan33@gmail.com', 'Shi k puttaswamy high school ', 'KSEAB', 432, 6251, 6.91, 'Puttaswamy PU College ', 'Karnataka PU Board', 458, 600, 76.33, 'Puttaswamy PU College ', 'Karnataka PU Board', '2026-03-02 09:22:59');

-- --------------------------------------------------------

--
-- Table structure for table `login_logs`
--

CREATE TABLE `login_logs` (
  `id` int NOT NULL,
  `email` varchar(255) NOT NULL,
  `ip_address` varchar(50) DEFAULT NULL,
  `user_agent` text,
  `login_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `logout_time` datetime DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `logs_info`
--

CREATE TABLE `logs_info` (
  `id` int NOT NULL,
  `aadhar` varchar(255) DEFAULT NULL,
  `login_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `logout_time` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `other_information`
--

CREATE TABLE `other_information` (
  `email` varchar(150) NOT NULL,
  `sports_interest` enum('Yes','No') DEFAULT NULL,
  `ncc` enum('Yes','No') DEFAULT NULL,
  `nss` enum('Yes','No') DEFAULT NULL,
  `cultural_interest` enum('Yes','No') DEFAULT NULL,
  `other_interest` enum('Yes','No') DEFAULT NULL,
  `other_specify` varchar(255) DEFAULT NULL,
  `sports_prize` enum('Yes','No') DEFAULT NULL,
  `cultural_prize` enum('Yes','No') DEFAULT NULL,
  `literature_prize` enum('Yes','No') DEFAULT NULL,
  `technical_prize` enum('Yes','No') DEFAULT NULL,
  `other_prize` enum('Yes','No') DEFAULT NULL,
  `prize_specify` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `other_information`
--

INSERT INTO `other_information` (`email`, `sports_interest`, `ncc`, `nss`, `cultural_interest`, `other_interest`, `other_specify`, `sports_prize`, `cultural_prize`, `literature_prize`, `technical_prize`, `other_prize`, `prize_specify`, `created_at`) VALUES
('mp@mp.com', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', ' ddd', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', ' jkj', '2026-02-14 02:24:05'),
('dp@dp.com', 'Yes', 'Yes', 'Yes', 'Yes', 'No', ' ', 'Yes', 'Yes', 'Yes', 'Yes', 'No', '', '2026-02-14 05:38:22'),
('manjuprasad32@gmail.com', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Vhh', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Tgg', '2026-02-14 07:27:37'),
('manjumanjula716@gmail.com', 'Yes', 'No', 'Yes', 'No', 'No', '', 'No', 'Yes', 'No', 'Yes', 'No', '', '2026-02-14 07:46:52'),
('divyasathish255@gmail.com', 'No', 'Yes', 'No', 'No', 'No', '', 'No', 'No', 'No', 'No', 'No', '', '2026-02-14 08:06:33'),
('Kpganesh218@gmail.com', 'Yes', 'No', 'No', 'Yes', 'Yes', 'Sports ', 'Yes', 'Yes', 'No', 'No', 'Yes', 'Sports ', '2026-02-20 07:35:09'),
('sangeethansangeethan33@gmail.com', 'No', 'No', 'No', 'Yes', 'No', '', 'Yes', 'Yes', 'No', 'No', 'No', '', '2026-03-02 09:24:29');

-- --------------------------------------------------------

--
-- Table structure for table `personal_detail`
--

CREATE TABLE `personal_detail` (
  `id` int NOT NULL,
  `student_name` varchar(60) NOT NULL,
  `gender` varchar(100) DEFAULT NULL,
  `father_name` varchar(60) NOT NULL,
  `mobile_no1` varchar(500) NOT NULL,
  `mobile_no2` varchar(500) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `city` varchar(50) NOT NULL,
  `state` varchar(50) NOT NULL,
  `g_rel` varchar(600) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `g_mobile` varchar(500) NOT NULL,
  `mother_name` varchar(500) NOT NULL,
  `g_name` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `personal_detail`
--

INSERT INTO `personal_detail` (`id`, `student_name`, `gender`, `father_name`, `mobile_no1`, `mobile_no2`, `email`, `city`, `state`, `g_rel`, `g_mobile`, `mother_name`, `g_name`) VALUES
(73, 'Roohan Sumukh N M', NULL, 'Nanjundaswamy', 'eWhxc3hLSElPampWVUYzdkZFOXFKUT09', 'Tit1Qmk1M3FMMWh1L09qTmZEOUM4dz09', 'Q0Y2aWRVaDF5aG9mVGlXbStCeTFOV0NWaTJUVEhSMWlNZVFPZnFuOFQrQT0=', 'Mysuru', 'Karnataka', 'Nil', 'Mkp3anltWW5SWk1CVy9tQXZpWDJsUT09', 'Manjula', 'Nil'),
(75, 'Swathi KG', 'Female', 'K P Ganesh', 'NTZkcHRwRzI2OVUwVVJpdk1tdWtOdz09', 'MXRHZkhPOExsWHFWOFB5NHYvMHpDQT09', 'WG5JeHVNVnFWVmJ6U1hxd0hVbDhuU210OU5xSVdIWkVEVWMvSEJrZURQND0=', 'Mysuru', 'Karnataka', '', 'dC9sNUNiSXhJWkxKYUxrVDc3V0RxUT09', 'Padmaja K G', ''),
(76, 'Sanjana', 'Female', 'Nanjappa', 'ZlMrUlJqNXFNSmlMdllkVmZ5N0QyZz09', 'Y2Z0dmpFSHVlYlRDY05hZmM2MlMxUT09', 'M2FnNnpQMUlYUDJKQWxhMHNPT0Q3dEtBTTVkMjBKYWg5b2F3YVdSUUFDYWVBVGR6Q3pKM3ZhOUtOUlF3MTEzbA==', 'Mysore', 'Karnataka', 'Sister', 'UmMvS0oxYXJMN0I0UExFT3B5UEtQQT09', 'Mamatha', 'Sangeetha N'),
(77, 'Hamsini HP', 'Female', 'Peethamberan HN', 'Tk5OblFkcE9uTWtBQUZwZEljdWNoQT09', 'Mk1iSG1UdFZDZXVORzB4OGFzUHVhZz09', 'SGptbFUvNVJVdGlwMXFsbnNkMVU4U3k4ZGs5YUxraGhxR0dDdzB2TGk1Yz0=', 'Pandavapura', 'Karnataka', 'Sister', 'ZmlWZTJ5aUI0UkRWUm9GQkZmYm9DUT09', 'Shobha', 'Radhika');

-- --------------------------------------------------------

--
-- Table structure for table `rank_branch`
--

CREATE TABLE `rank_branch` (
  `id` int NOT NULL,
  `aadhar_number` varchar(500) NOT NULL,
  `priority_1` varchar(100) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `rank_branch`
--

INSERT INTO `rank_branch` (`id`, `aadhar_number`, `priority_1`) VALUES
(74, 'ekUzUXVyREpvdVhjWldIdDlsMFB0dz09', 'BCA');

-- --------------------------------------------------------

--
-- Table structure for table `registered_user`
--

CREATE TABLE `registered_user` (
  `id` int NOT NULL,
  `email` varbinary(255) NOT NULL,
  `name` varchar(1000) NOT NULL,
  `password` varchar(2550) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_final_submitted` int NOT NULL DEFAULT '0',
  `admission_no` varchar(30) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `registered_user`
--

INSERT INTO `registered_user` (`id`, `email`, `name`, `password`, `created_at`, `is_final_submitted`, `admission_no`) VALUES
(84, 0x6544684e4e6e564d646d6452595756546355785a56544252555668494d4756784e544a4264554647636a683354584274556b7449626b51344f44303d, 'VARUN', '$2y$10$MJYUdJ/OzQGykFwO3cNnPu3hUZQGpSBOMIdzQD0lCQpZ0jY7FiJdW', '2026-02-20 16:49:22', 0, NULL),
(85, 0x53464e47536a647a563368515345645753315578535842315232744f596b74545a456c5a4d473942525870586345526d5646426f515864555554303d, 'Sanika N K', '$2y$10$q9u0DmqHCJpnWaOGjLXgnumEiyeGcEP/zbyu9Z69Sl/XEWRT7WYJa', '2026-02-22 16:51:25', 0, NULL),
(86, 0x654452344e573554644852435257673556455a6d515546444f5374426246426955307035596e4e74556b56354d5578465933523357573431637a303d, 'Vidya', '$2y$10$aqKuyrw81GInhL5ZFmHwieQ34dAOxfTyoTKB5Sh5x9sKhjPg3cQ22', '2026-02-23 12:24:01', 0, NULL),
(77, 0x5130593261575256614446356147396d56476c58625374436554464f56304e5761544a55564568534d576c4e5a5646505a6e46754f4651725154303d, 'Roohan Sumukh N M', '$2y$10$0Fv8L/H627X8oP85TES/nugLONkgICRz/fT/PELDhylrVmia3eFFW', '2026-02-14 07:37:50', 1, 'GSSSSSFGC2026-0004'),
(87, 0x4f464e61656b68516348466d53476c6865577068616e4650545559764d304a7056316c4f533278795a6d68705330497a574464794f55686d647a303d, 'Nanditha', '$2y$10$F8J8.vqh2FCyq/O.MRQ3I.WBMj.J2UlVVjwiQcHRRJMUeeIlNmr6G', '2026-02-24 07:59:37', 0, NULL),
(88, 0x5530497a59533976574556795a316f3562303550645442314b324e7a4e6d46756257685a63486b3362585a4e55464e484f58645a4d7a6332597a303d, 'Nanditha', '$2y$10$LZMODSKZEAXNpR0pCHSGu.antFVjJjhlLHAqDvVreeo1lQJN9Dqdi', '2026-02-24 08:01:44', 0, NULL),
(81, 0x5747354a6548564e566e4657566d4a36553168786430685662446875553231304f55357853566449576b564556574d7653454a725a5552514e44303d, 'Swathi KG', '$2y$10$e9Nm8X3bpS6eZ4BjVCq24.60X1Fs8qNBPjIRAirBH9o1N5rJYK6C6', '2026-02-20 06:19:00', 1, 'GSSSSSFGC2026-0006'),
(89, 0x4d32466e4e6e70514d556c5955444a4b515778684d484e5054305133644574425454566b4d6a424b5957673562324633595664535555464459575642564752365133704b4d335a684f55744f556c46334d54457a62413d3d, 'Sanjana', '$2y$10$.uEApccZU5iFmSJS1Ccq6ehOSKy3UrchpecSByKPomsWrzMkhBkM2', '2026-03-02 09:17:14', 1, 'GSSSSSFGC2026-0007'),
(90, 0x53477074624655764e564a5664476c774d584673626e4e6b4d56553455336b345a477335595578726147687852306444647a423254476b31597a303d, 'Hamsini HP', '$2y$10$4HNkkkg/2OFvaB32Io7GbuGl7RVQG8Her93MrgNUhalUg2aNtjlDS', '2026-03-05 06:10:37', 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sslc`
--

CREATE TABLE `sslc` (
  `id` int NOT NULL,
  `aadhar_number` varchar(500) NOT NULL,
  `sslcom` int NOT NULL,
  `sslcmm` int NOT NULL,
  `sslcp` varchar(100) NOT NULL,
  `fpucom` int NOT NULL,
  `fpucmm` int NOT NULL,
  `fpuc` varchar(100) NOT NULL,
  `spucom` int NOT NULL,
  `spucmm` int NOT NULL,
  `spuc` varchar(100) NOT NULL,
  `c1` varchar(100) NOT NULL,
  `c2` varchar(100) NOT NULL,
  `c3` varchar(100) NOT NULL,
  `c4` varchar(100) NOT NULL,
  `c1o` int NOT NULL,
  `c1m` int NOT NULL,
  `c1p` varchar(100) NOT NULL,
  `c2o` int NOT NULL,
  `c2m` int NOT NULL,
  `c2p` varchar(100) NOT NULL,
  `c3o` int NOT NULL,
  `c3m` int NOT NULL,
  `c3p` varchar(10) NOT NULL,
  `c4o` int NOT NULL,
  `c4m` int NOT NULL,
  `c4p` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `sslc`
--

INSERT INTO `sslc` (`id`, `aadhar_number`, `sslcom`, `sslcmm`, `sslcp`, `fpucom`, `fpucmm`, `fpuc`, `spucom`, `spucmm`, `spuc`, `c1`, `c2`, `c3`, `c4`, `c1o`, `c1m`, `c1p`, `c2o`, `c2m`, `c2p`, `c3o`, `c3m`, `c3p`, `c4o`, `c4m`, `c4p`) VALUES
(69, 'ekUzUXVyREpvdVhjWldIdDlsMFB0dz09', 10, 10, '100.00%', 10, 10, '100.00%', 10, 1010, '0.99%', '1', '1', '1', '1', 1, 1, '100.00%', 1, 1, '100.00%', 11, 1, '1100.00%', 1, 11, '9.09%');

-- --------------------------------------------------------

--
-- Table structure for table `student_preferences`
--

CREATE TABLE `student_preferences` (
  `id` int NOT NULL,
  `email` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `min_study` enum('yes','no') NOT NULL,
  `boardname` varchar(255) DEFAULT NULL,
  `transport` enum('yes','no') NOT NULL,
  `hostel` enum('yes','no') NOT NULL,
  `native_place` varchar(255) DEFAULT NULL,
  `submitted_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admission_info`
--
ALTER TABLE `admission_info`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `boards`
--
ALTER TABLE `boards`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `document_uploads`
--
ALTER TABLE `document_uploads`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `education_details`
--
ALTER TABLE `education_details`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `login_logs`
--
ALTER TABLE `login_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `logs_info`
--
ALTER TABLE `logs_info`
  ADD UNIQUE KEY `id` (`id`);

--
-- Indexes for table `other_information`
--
ALTER TABLE `other_information`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_detail`
--
ALTER TABLE `personal_detail`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rank_branch`
--
ALTER TABLE `rank_branch`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `registered_user`
--
ALTER TABLE `registered_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `admission_no` (`admission_no`);

--
-- Indexes for table `sslc`
--
ALTER TABLE `sslc`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `student_preferences`
--
ALTER TABLE `student_preferences`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `boards`
--
ALTER TABLE `boards`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=115;

--
-- AUTO_INCREMENT for table `document_uploads`
--
ALTER TABLE `document_uploads`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=130;

--
-- AUTO_INCREMENT for table `login_logs`
--
ALTER TABLE `login_logs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `logs_info`
--
ALTER TABLE `logs_info`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6474;

--
-- AUTO_INCREMENT for table `personal_detail`
--
ALTER TABLE `personal_detail`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;

--
-- AUTO_INCREMENT for table `rank_branch`
--
ALTER TABLE `rank_branch`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `registered_user`
--
ALTER TABLE `registered_user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `sslc`
--
ALTER TABLE `sslc`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT for table `student_preferences`
--
ALTER TABLE `student_preferences`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
