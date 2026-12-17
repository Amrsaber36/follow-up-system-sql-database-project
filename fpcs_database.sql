-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 12, 2025 at 08:42 AM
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
-- Database: `fpcs_database`
--

-- --------------------------------------------------------

--
-- Table structure for table `closing_topics_status`
--

CREATE TABLE `closing_topics_status` (
  `CT_STATUS_ID` int(11) NOT NULL,
  `CT_STATUS` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `closing_topics_status`
--

INSERT INTO `closing_topics_status` (`CT_STATUS_ID`, `CT_STATUS`) VALUES
(3, 'closed'),
(1, 'open'),
(2, 'under closing');

-- --------------------------------------------------------

--
-- Table structure for table `confirmation_status`
--

CREATE TABLE `confirmation_status` (
  `CONFIRMATION_ID` int(11) NOT NULL,
  `CONFIRMATION_STATUS` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `confirmation_status`
--

INSERT INTO `confirmation_status` (`CONFIRMATION_ID`, `CONFIRMATION_STATUS`) VALUES
(1, 'Letter_sent'),
(2, 'Manger_confirm'),
(3, 'Department_Manager_confirm'),
(4, 'Employee_confirm'),
(5, 'Followup_confirm');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `DEPARTMENT_ID` int(11) NOT NULL,
  `DEPARTMENT_NAME` varchar(100) NOT NULL,
  `SECTOR_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`DEPARTMENT_ID`, `DEPARTMENT_NAME`, `SECTOR_ID`) VALUES
(1, 'مكتب السكرتارية', 1),
(2, 'الإدارة العامة للاتصال السياسي', 1),
(3, 'الإدارة العامة للمتابعة', 1);

-- --------------------------------------------------------

--
-- Table structure for table `department_managers`
--

CREATE TABLE `department_managers` (
  `DM_ID` int(11) NOT NULL,
  `USER_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department_managers`
--

INSERT INTO `department_managers` (`DM_ID`, `USER_ID`) VALUES
(1, 6),
(2, 7),
(7, 16),
(8, 17),
(5, 26),
(6, 27),
(3, 42),
(4, 43);

-- --------------------------------------------------------

--
-- Table structure for table `directions`
--

CREATE TABLE `directions` (
  `DIRECTION_ID` int(11) NOT NULL,
  `DIRECTION_TYPE` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `directions`
--

INSERT INTO `directions` (`DIRECTION_ID`, `DIRECTION_TYPE`) VALUES
(14, 'تعليمات رئيس القطاع'),
(7, 'سرى'),
(6, 'عاجل'),
(3, 'عاجل جدا'),
(1, 'فوري'),
(12, 'للاحاطه'),
(8, 'للتنبيه باللازم'),
(10, 'للتنبيه باللازم نحو بحث الموضوع'),
(9, 'للتنبيه باللازم والعرض'),
(11, 'للدراسة والعرض'),
(13, 'للعلم والحفظ'),
(4, 'هام جدا'),
(5, 'هام وعاجل'),
(2, 'هام وعاجل جدا');

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `EMPLOYEE_ID` int(11) NOT NULL,
  `USER_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`EMPLOYEE_ID`, `USER_ID`) VALUES
(1, 8),
(2, 9),
(3, 10),
(4, 11),
(5, 12),
(6, 13),
(7, 14),
(8, 15),
(9, 18),
(10, 19),
(11, 20),
(12, 21),
(13, 22),
(14, 23),
(15, 24),
(16, 25),
(17, 28),
(18, 29),
(19, 30),
(20, 31),
(21, 32),
(22, 33),
(23, 34),
(24, 35),
(25, 36),
(26, 37),
(27, 38),
(28, 39),
(29, 40),
(30, 41),
(31, 44),
(32, 45),
(33, 46),
(34, 47);

-- --------------------------------------------------------

--
-- Table structure for table `followup_entities`
--

CREATE TABLE `followup_entities` (
  `ENTITY_ID` int(11) NOT NULL,
  `ENTITY_NAME` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `followup_entities`
--

INSERT INTO `followup_entities` (`ENTITY_ID`, `ENTITY_NAME`) VALUES
(16, 'الشركة المصرية لنقل الكهرباء'),
(22, 'العضو المتفرغ لشئون شركات الانتاج'),
(21, 'العضو المتفرغ لشئون شركات التوزيع'),
(20, 'العضو المتفرغ للتخطيط والبحوث'),
(18, 'العضو المتفرغ للشئون المالية'),
(19, 'العضو المتفرغ للموارد البشرية'),
(24, 'المستشار القانوني'),
(9, 'شركة الاسكندرية لتوزيع الكهرباء'),
(11, 'شركة البحيرة لتوزيع الكهرباء'),
(17, 'شركة الخدمات الطبية'),
(1, 'شركة القاهرة لانتاج الكهرباء'),
(7, 'شركة القناة لتوزيع الكهرباء'),
(5, 'شركة المحطات المائية لانتاج الكهرباء'),
(6, 'شركة الوجه القبلى لانتاج الكهرباء'),
(8, 'شركة جنوب الدلتا لتوزيع الكهرباء'),
(13, 'شركة جنوب القاهرة لتوزيع الكهرباء'),
(2, 'شركة شرق الدلتا لانتاج الكهرباء'),
(12, 'شركة شمال الدلتا لتوزيع الكهرباء'),
(10, 'شركة شمال القاهرة لتوزيع الكهرباء'),
(3, 'شركة غرب الدلتا لانتاج الكهرباء'),
(15, 'شركة مصر العليا لتوزيع الكهرباء'),
(14, 'شركة مصر الوسطى لتوزيع الكهرباء'),
(4, 'شركة وسط الدلتا لانتاج الكهرباء'),
(25, 'قطاع التدريب'),
(31, 'قطاع التفتيش الفني'),
(29, 'قطاع الحوكمة'),
(28, 'قطاع الخدمات الطبية'),
(27, 'قطاع الشئون الفنية لسوق الكهرباء والربط الدولى'),
(23, 'قطاع الشئون القانونية'),
(32, 'قطاع الضبطية القضائية'),
(26, 'مركز اعداد القادة'),
(30, 'مستشار (ب) نظم المعلومات');

-- --------------------------------------------------------

--
-- Table structure for table `followup_logs`
--

CREATE TABLE `followup_logs` (
  `LOG_ID` int(11) NOT NULL,
  `INPUTS_ID` int(11) DEFAULT NULL,
  `OUTPUTS_ID` int(11) DEFAULT NULL,
  `ACTION_TYPE` varchar(50) NOT NULL,
  `ACTION_DESCRIPTION` text NOT NULL,
  `ACTION_DATE` datetime NOT NULL,
  `STATUS_BEFORE` varchar(100) DEFAULT NULL,
  `STATUS_AFTER` varchar(100) DEFAULT NULL,
  `USER_ID` int(11) NOT NULL,
  `ROLE_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `followup_procedures`
--

CREATE TABLE `followup_procedures` (
  `FOLLOWUP_PROCEDURE_ID` int(11) NOT NULL,
  `FOLLOWUP_PROCEDURE` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `followup_procedures`
--

INSERT INTO `followup_procedures` (`FOLLOWUP_PROCEDURE_ID`, `FOLLOWUP_PROCEDURE`) VALUES
(4, 'استعجال اول'),
(5, 'استعجال ثانى'),
(6, 'تصعيد الموضوع'),
(1, 'متابعة أولية'),
(3, 'متابعة المرحلة الثالثة'),
(2, 'متابعة المرحلة الثانية');

-- --------------------------------------------------------

--
-- Table structure for table `followup_responsibles`
--

CREATE TABLE `followup_responsibles` (
  `RESPONSIBLE_ID` int(11) NOT NULL,
  `RESPONSIBLE_NAME` varchar(100) NOT NULL,
  `ENTITY_ID` int(11) NOT NULL,
  `SUB_DEPARTMENT_ID` int(11) NOT NULL,
  `MOBILE_NUMBER` varchar(12) NOT NULL,
  `INTERNAL_NUMBER` varchar(10) DEFAULT NULL,
  `JOB_TITLE` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `followup_responsibles`
--

INSERT INTO `followup_responsibles` (`RESPONSIBLE_ID`, `RESPONSIBLE_NAME`, `ENTITY_ID`, `SUB_DEPARTMENT_ID`, `MOBILE_NUMBER`, `INTERNAL_NUMBER`, `JOB_TITLE`) VALUES
(1, 'فاطمة سيد محمد', 1, 21, '1145057180', '', ''),
(2, 'أمنية إبراهيم محجوب', 1, 21, '1001307708', '', ''),
(3, 'محمد حسن سيد حسانين', 2, 21, '1281539053', '', 'مدير عام الادارة العامة للتخطيط والمتابعه'),
(4, 'يارا متولي حسن متولي', 2, 21, '1013129933', '', ''),
(5, 'نيفين بخيت عوض', 3, 21, '1222212831', '', ''),
(6, 'رامي عبد القادر عيسي منتصر', 3, 21, '1005431325', '', ''),
(7, 'هند عبد العال محمد السيد', 4, 21, '1065632369', '', 'مهندسة'),
(8, 'أحمد جابر سعيد', 5, 21, '1147474010', '', 'باحث شئون افراد اول'),
(9, 'محمد فتحي عبد الكريم', 5, 21, '1120772230', '', 'شئون مكتب رئيس مجلس الإدارة'),
(10, 'الحسين محمد ابراهيم محمد', 6, 21, '117104865', '', ''),
(11, 'احلام طلعت محمود الخلواني', 8, 21, '1033355590', '', 'مهندسة'),
(12, 'محمد حمدي رزق العدولي', 8, 21, '1202308680', '', ''),
(13, 'ايمن محمد العربي', 7, 21, '1275943896', '', 'مهندس'),
(14, 'سهام عطية علي', 7, 21, '1205707088', '', 'مهندسة'),
(15, 'مني محمود محمد ابو طالب', 9, 21, '1221681828', '', ''),
(16, 'محمد عبدالعزيز محمد', 9, 21, '1507771542', '', ''),
(17, 'احمد حسن محمد عبدالخالق', 9, 21, '1222210826', '', 'مدير إدارة الإتصال السياسي بشركة الاسكندرية لتوزيع الكهرباء'),
(18, 'رحاب محمد محمد محمود', 9, 21, '1221736465', '', ''),
(19, 'محمد علي احمد محمود', 9, 21, '1270055077', '', 'محاسب'),
(20, 'عايدة محمد محمود محمد', 9, 21, '1129677365', '', ''),
(21, 'جيهان خيرى السيد', 10, 21, '1005019558', '', 'مدير إدارة غرفة العمليات بقطاعات التحكم والوقاية والاتصالات'),
(22, 'آلاء عادل عبد الله أبو نعمة', 10, 21, '1067566201', '', 'اخصائي حاسب الي'),
(23, 'إيمان سلامة محمد الحمدي', 10, 21, '1117677801', '', ''),
(24, 'جميلة محمد على', 10, 21, '1111613899', '', 'باحث اول'),
(25, 'نهاد عبدالعزيز عبد القادر', 10, 21, '1091653338', '', ''),
(26, 'صفا عادل مدكور', 11, 21, '1028200155', '', ''),
(27, 'احمد جمعة خلاف', 11, 21, '1096891034', '', ''),
(28, 'محمد سعيد بديوى', 11, 21, '1061469246', '', ''),
(29, 'منة الله رفعت', 12, 21, '1284477143', '', ''),
(30, 'نهاد محمد عبدالعظيم', 12, 21, '1017298410', '', 'مهندسة'),
(31, 'إيمان مصطفي عبد البديع', 12, 21, '1027551003', '', ''),
(32, 'وليد عبد الوهاب الشبراوي', 12, 21, '1095434341', '', ''),
(33, 'رحاب محمود المغربي', 12, 21, '1222663161', '', 'مهندسة'),
(34, 'عزالدين خالد عزالدين', 13, 21, '1005504123', '', 'محاسب'),
(35, 'مينا فريد صابر', 13, 21, '1205567776', '', 'اخصائي حاسب الي'),
(36, 'هشام سعيد محمد', 13, 21, '1028932613', '', ''),
(37, 'احمد زكريا عبدالحميد عرابي', 13, 21, '1000606685', '', ''),
(38, 'امل سامي عفيفي', 13, 21, '1120050136', '', ''),
(39, 'ريهام زكريا محمود', 13, 21, '1202956166', '', ''),
(40, 'احمد مشير احمد محمد', 13, 21, '1143784572', '', ''),
(41, 'عبدالله احمد مدبولي', 13, 21, '1006675233', '', ''),
(42, 'نيرمين سراج الدين صادق', 13, 21, '1126663445', '', ''),
(43, 'علية محمد سالم', 14, 21, '1006411223', '', ''),
(44, 'إيمان محمد احمد', 14, 21, '1007769422', '', ''),
(45, 'سارة عادل احمد', 14, 21, '1203881142', '', ''),
(46, 'محاسن محمود أحمد', 15, 21, '1141377422', '', ''),
(47, 'نوران أحمد رمضان', 15, 21, '1116566863', '', ''),
(48, 'هبة محمد محمود', 15, 21, '1118916344', '', ''),
(49, 'عمر احمد جلال هلالي', 15, 21, '1286905756', '', ''),
(50, 'فاتح فتحي عبدالرسول', 15, 21, '1030097301', '', ''),
(51, 'رضا محمد جمال عبد الحميد', 16, 21, '1096149804', '', ''),
(52, 'أمانى أحمد عمارة', 16, 21, '1111605157', '', ''),
(53, 'هبة محمد السيد عبدالرحمن', 16, 21, '1200578886', '', ''),
(54, 'عزالدين عصام الدين امين منصور', 16, 21, '1141497851', '', ''),
(55, 'محمود احمد فرغلي', 17, 21, '1116277377', '', ''),
(56, 'حاتم أسامة خليل على', 18, 21, '1027806961', '2131.0', ''),
(57, 'احمد بخيت صادق فارس', 19, 21, '1150013229', '', ''),
(58, 'محمد عبد العزيز عبد الله الصاوي', 20, 21, '1121610808', '', 'مهندس'),
(59, 'هدير عيد علي محمد', 21, 21, '1095673605', '3119.0', ''),
(60, 'رامي صبري خليفة', 21, 21, '1066161215', '', ''),
(61, 'دينا معوض ابراهيم معوض', 21, 21, '1207136300', '', 'مدير عام الخدمات الذكية'),
(62, 'طه محمود محمد على', 22, 21, '1014909009', '', ''),
(63, 'هاني صلاح حسب الله', 23, 21, '1117103038', '5162.0', ''),
(64, 'حامد محمد حامد محسن', 24, 21, '1028422294', '1103.0', ''),
(65, 'محمد محمد السعيد عبدالله', 25, 21, '1223123673', '', ''),
(66, 'احمد محمد صبري محمد', 26, 21, '1026044550', '', ''),
(67, 'يوسف سمير ميخائيل تادرس', 27, 21, '1120100380', '', ''),
(68, 'دعاء عبدالله عبد الجواد', 28, 21, '1009689727', '', ''),
(69, 'فاطمة سيد محمد', 1, 22, '1145057180', '', ''),
(70, 'أمنية إبراهيم محجوب', 1, 22, '1001307708', '', ''),
(71, 'محمد حسن سيد حسانين', 2, 22, '1281539053', '', 'مدير عام الادارة العامة للتخطيط والمتابعه'),
(72, 'يارا متولي حسن متولي', 2, 22, '1013129933', '', ''),
(73, 'نيفين بخيت عوض', 3, 22, '1222212831', '', ''),
(74, 'رامي عبد القادر عيسي منتصر', 3, 22, '1005431325', '', ''),
(75, 'هند عبد العال محمد السيد', 4, 22, '1065632369', '', 'مهندسة'),
(76, 'أحمد جابر سعيد', 5, 22, '1147474010', '', 'باحث شئون افراد اول'),
(77, 'محمد فتحي عبد الكريم', 5, 22, '1120772230', '', 'شئون مكتب رئيس مجلس الإدارة'),
(78, 'الحسين محمد ابراهيم محمد', 6, 22, '117104865', '', ''),
(79, 'احلام طلعت محمود الخلواني', 8, 22, '1033355590', '', 'مهندسة'),
(80, 'محمد حمدي رزق العدولي', 8, 22, '1202308680', '', ''),
(81, 'ايمن محمد العربي', 7, 22, '1275943896', '', 'مهندس'),
(82, 'سهام عطية علي', 7, 22, '1205707088', '', 'مهندسة'),
(83, 'مني محمود محمد ابو طالب', 9, 22, '1221681828', '', ''),
(84, 'محمد عبدالعزيز محمد', 9, 22, '1507771542', '', ''),
(85, 'احمد حسن محمد عبدالخالق', 9, 22, '1222210826', '', 'مدير إدارة الإتصال السياسي بشركة الاسكندرية لتوزيع الكهرباء'),
(86, 'رحاب محمد محمد محمود', 9, 22, '1221736465', '', ''),
(87, 'محمد علي احمد محمود', 9, 22, '1270055077', '', 'محاسب'),
(88, 'عايدة محمد محمود محمد', 9, 22, '1129677365', '', ''),
(89, 'جيهان خيرى السيد', 10, 22, '1005019558', '', 'مدير إدارة غرفة العمليات بقطاعات التحكم والوقاية والاتصالات'),
(90, 'آلاء عادل عبد الله أبو نعمة', 10, 22, '1067566201', '', 'اخصائي حاسب الي'),
(91, 'إيمان سلامة محمد الحمدي', 10, 22, '1117677801', '', ''),
(92, 'جميلة محمد على', 10, 22, '1111613899', '', 'باحث اول'),
(93, 'نهاد عبدالعزيز عبد القادر', 10, 22, '1091653338', '', ''),
(94, 'صفا عادل مدكور', 11, 22, '1028200155', '', ''),
(95, 'احمد جمعة خلاف', 11, 22, '1096891034', '', ''),
(96, 'م/ أحمد كامل حامد عيد', 11, 22, '1005196376', '', 'مدير عام الخدمات الذكية'),
(97, 'محمد سعيد بديوى', 11, 22, '1061469246', '', ''),
(98, 'منة الله رفعت', 12, 22, '1284477143', '', ''),
(99, 'نهاد محمد عبدالعظيم', 12, 22, '1017298410', '', 'مهندسة'),
(100, 'إيمان مصطفي عبد البديع', 12, 22, '1027551003', '', ''),
(101, 'وليد عبد الوهاب الشبراوي', 12, 22, '1095434341', '', ''),
(102, 'رحاب محمود المغربي', 12, 22, '1222663161', '', 'مهندسة'),
(103, 'عزالدين خالد عزالدين', 13, 22, '1005504123', '', 'محاسب'),
(104, 'مينا فريد صابر', 13, 22, '1205567776', '', 'اخصائي حاسب الي'),
(105, 'هشام سعيد محمد', 13, 22, '1028932613', '', ''),
(106, 'احمد زكريا عبدالحميد عرابي', 13, 22, '1000606685', '', ''),
(107, 'امل سامي عفيفي', 13, 22, '1120050136', '', ''),
(108, 'ريهام زكريا محمود', 13, 22, '1202956166', '', ''),
(109, 'احمد مشير احمد محمد', 13, 22, '1143784572', '', ''),
(110, 'عبدالله احمد مدبولي', 13, 22, '1006675233', '', ''),
(111, 'نيرمين سراج الدين صادق', 13, 22, '1126663445', '', ''),
(112, 'علية محمد سالم', 14, 22, '1006411223', '', ''),
(113, 'إيمان محمد احمد', 14, 22, '1007769422', '', ''),
(114, 'مروة صلاح', 14, 22, '10626384401', '', 'مهندسة'),
(115, 'سارة عادل احمد', 14, 22, '1203881142', '', ''),
(116, 'محاسن محمود أحمد', 15, 22, '1141377422', '', ''),
(117, 'نوران أحمد رمضان', 15, 22, '1116566863', '', ''),
(118, 'هبة محمد محمود', 15, 22, '1118916344', '', ''),
(119, 'عمر احمد جلال هلالي', 15, 22, '1286905756', '', ''),
(120, 'فاتح فتحي عبدالرسول', 15, 22, '1030097301', '', ''),
(121, 'رضا محمد جمال عبد الحميد', 16, 22, '1096149804', '', ''),
(122, 'أمانى أحمد عمارة', 16, 22, '1111605157', '', ''),
(123, 'هبة محمد السيد عبدالرحمن', 16, 22, '1200578886', '', ''),
(124, 'عزالدين عصام الدين امين منصور', 16, 22, '1141497851', '', ''),
(125, 'محمود احمد فرغلي', 17, 22, '1116277377', '', ''),
(126, 'حاتم أسامة خليل على', 18, 22, '1027806961', '2131.0', ''),
(127, 'احمد بخيت صادق فارس', 19, 22, '1150013229', '', ''),
(128, 'محمد عبد العزيز عبد الله الصاوي', 20, 22, '1121610808', '', 'مهندس'),
(129, 'هدير عيد علي محمد', 21, 22, '1095673605', '3119.0', ''),
(130, 'رامي صبري خليفة', 21, 22, '1066161215', '', ''),
(131, 'دينا معوض ابراهيم معوض', 21, 22, '1207136300', '', 'مدير عام الخدمات الذكية'),
(132, 'طه محمود محمد على', 22, 22, '1014909009', '', ''),
(133, 'هاني صلاح حسب الله', 23, 22, '1117103038', '5162.0', ''),
(134, 'حامد محمد حامد محسن', 24, 22, '1028422294', '1103.0', ''),
(135, 'محمد محمد السعيد عبدالله', 25, 22, '1223123673', '', ''),
(136, 'احمد محمد صبري محمد', 26, 22, '1026044550', '', ''),
(137, 'يوسف سمير ميخائيل تادرس', 27, 22, '1120100380', '', ''),
(138, 'دعاء عبدالله عبد الجواد', 28, 22, '1009689727', '', ''),
(139, 'م/ أسماء فكرى', 1, 31, '1022998808', '', 'هندسة'),
(140, 'م/ وفاء', 2, 31, '1205205010', '', 'رئيس قطاع المتابعة'),
(141, 'ثناء محمود يوسف', 3, 31, '1222817838', '', 'مدير عام الادارة العامة للمتابعة'),
(142, 'م/نرفانا', 4, 31, '1001842623', '', 'مدير ادارة المتابعة'),
(143, 'كمال هجرس', 5, 31, '1223128813', '', 'مهندس'),
(144, 'هدير', 6, 31, '1061160715', '', 'متابعة'),
(145, 'م/ هناء', 7, 31, '1223992587', '', 'مدير عام المتابعة'),
(146, 'هانى خيرى', 8, 31, '1005569755', '', 'مدير ادارة المتابعة'),
(147, 'م/ غادة', 9, 31, '1009025299', '', 'مهندسة مدير المتابعة'),
(148, 'دينا شميس', 10, 31, '1007152004', '', ''),
(149, 'عبدالله', 11, 31, '1006675233', '', 'مدير ادارة المتابعة'),
(150, 'إبتسام', 12, 31, '1204862410', '', 'مدير عام ادارة المتابعة'),
(151, 'م/ راندا', 13, 31, '1022993342', '', 'مهندسة'),
(152, 'حاتم أسامة خليل على', 14, 31, '1027806961', '2131.0', ''),
(153, 'بكر', 15, 31, '1006559228', '', ''),
(154, 'م/ وفاء', 16, 31, '1024557286', '', 'مهندسة'),
(155, 'احمد', 17, 31, '1096822282', '', 'مهندس'),
(156, 'اسامة', 18, 31, '1009578824', '', 'مهندس'),
(157, 'يحيي عبد الرحمن', 19, 31, '1227840424', '', ''),
(158, 'حامد محمد حامد محسن', 20, 31, '1028422294', '', ''),
(159, 'ريهام', 21, 31, '1006151539', '', ''),
(160, 'ا/ منال', 22, 31, '1004758290', '', 'مدير عام'),
(161, 'ا/ مروة', 23, 31, '1003555436', '', 'مدير عام');

-- --------------------------------------------------------

--
-- Stand-in structure for view `followup_responsible_ query`
-- (See below for the actual view)
--
CREATE TABLE `followup_responsible_ query` (
`RESPONSIBLE_NAME` varchar(100)
,`JOB_TITLE` varchar(100)
,`MOBILE_NUMBER` varchar(12)
,`INTERNAL_NUMBER` varchar(10)
,`SUB_DEPARTMENT_ID` int(11)
);

-- --------------------------------------------------------

--
-- Table structure for table `followup_status`
--

CREATE TABLE `followup_status` (
  `FOLLOWUP_STATUS_ID` int(11) NOT NULL,
  `FOLLOWUP_STATUS` varchar(100) NOT NULL,
  `CT_STATUS_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `followup_status`
--

INSERT INTO `followup_status` (`FOLLOWUP_STATUS_ID`, `FOLLOWUP_STATUS`, `CT_STATUS_ID`) VALUES
(1, 'تحت المتابعة مع شركة القاهرة لانتاج الكهرباء', 1),
(2, 'تحت المتابعة مع شركة شرق الدلتا لانتاج الكهرباء', 1),
(3, 'تحت المتابعة مع شركة غرب الدلتا لانتاج الكهرباء', 1),
(4, 'تحت المتابعة مع شركة وسط الدلتا لانتاج الكهرباء', 1),
(5, 'تحت المتابعة مع شركة المحطات المائية لانتاج الكهرباء', 1),
(6, 'تحت المتابعة مع شركة الوجه القبلى لانتاج الكهرباء', 1),
(7, 'تحت المتابعة مع جميع شركات الانتاج', 1),
(8, 'تحت المتابعة مع شركة القناة لتوزيع الكهرباء', 1),
(9, 'تحت المتابعة مع شركة جنوب الدلتا لتوزيع الكهرباء', 1),
(10, 'تحت المتابعة مع شركة الاسكندرية لتوزيع الكهرباء', 1),
(11, 'تحت المتابعة مع شركة شمال القاهرة لتوزيع الكهرباء', 1),
(12, 'تحت المتابعة مع شركة البحيرة لتوزيع الكهرباء', 1),
(13, 'تحت المتابعة مع شركة شمال الدلتا لتوزيع الكهرباء', 1),
(14, 'تحت المتابعة مع شركة جنوب القاهرة لتوزيع الكهرباء', 1),
(15, 'تحت المتابعة مع شركة مصر الوسطى لتوزيع الكهرباء', 1),
(16, 'تحت المتابعة مع شركة مصر العليا لتوزيع الكهرباء', 1),
(17, 'تحت المتابعة مع جميع شركات التوزيع', 1),
(18, 'تحت المتابعة مع الشركة المصرية لنقل الكهرباء', 1),
(19, 'تحت المتابعة مع شركة الخدمات الطبية', 1),
(20, 'تحت المتابعة مع جميع الشركات التابعة', 1),
(21, 'تحت المتابعة مع العضو المتفرغ للشئون المالية', 1),
(22, 'تحت المتابعة مع العضو المتفرغ للموارد البشرية', 1),
(23, 'تحت المتابعة مع العضو المتفرغ لشئون شركات التوزيع', 1),
(24, 'تحت المتابعة مع العضو المتفرغ للبحوث والتخطيط', 1),
(25, 'تحت المتابعة مع العضو المتفرغ لشئون شركات الانتاج', 1),
(26, 'تحت المتابعة مع العضو المتفرغ للبحوث والتخطيط', 1),
(27, 'تحت المتابعة مع جميع الأعضاء المتفرغين', 1),
(28, 'تحت المتابعة مع الشئون القانونية', 1),
(29, 'تحت المتابعة مع قطاع التدريب', 1),
(30, 'تحت المتابعة مع قطاع الشئون الفنية', 1),
(31, 'تحت المتابعة مع قطاع الخدمات الطبية', 1),
(32, 'تحت المتابعة مع المستشار القانوني', 1),
(33, 'تم تعليق الرد مؤقتاً', 1),
(34, 'تم اعداد الرد', 2),
(35, 'يتم المراجعة حاليا', 2),
(36, 'يتم التوقيع الأن', 2),
(37, 'تم الحفظ', 3),
(38, 'الرد تحت مراجعة الوزارة', 3),
(39, 'تم الاغلاق', 3),
(40, 'تم اعادة فتح الموضوع للمتابعة', 1);

-- --------------------------------------------------------

--
-- Table structure for table `inputs`
--

CREATE TABLE `inputs` (
  `INPUTS_ID` int(11) NOT NULL,
  `SUB_DEPARTMENT_ID` int(11) DEFAULT NULL,
  `ENTRY_ID` int(11) NOT NULL,
  `SOURCE_ENTITY_ID` int(11) NOT NULL,
  `LETTER_TYPE_ID` int(11) NOT NULL,
  `DIRECTION_ID` int(11) NOT NULL,
  `MANAGER_ID` int(11) NOT NULL,
  `EMPLOYEE_ID` int(11) DEFAULT NULL,
  `ATTACHED_FILE_PATH` varchar(225) DEFAULT NULL,
  `WEBSITE_CODE` varchar(50) DEFAULT NULL,
  `NPS_ADDRESS` varchar(150) DEFAULT NULL,
  `LETTER_SUMMARY` text NOT NULL,
  `NPS_LETTER` varchar(100) DEFAULT NULL,
  `MOBILE_NUMBER` varchar(11) DEFAULT NULL,
  `INCOMING_NUMBER` int(11) NOT NULL,
  `INCOMING_DATE` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inputs`
--

INSERT INTO `inputs` (`INPUTS_ID`, `SUB_DEPARTMENT_ID`, `ENTRY_ID`, `SOURCE_ENTITY_ID`, `LETTER_TYPE_ID`, `DIRECTION_ID`, `MANAGER_ID`, `EMPLOYEE_ID`, `ATTACHED_FILE_PATH`, `WEBSITE_CODE`, `NPS_ADDRESS`, `LETTER_SUMMARY`, `NPS_LETTER`, `MOBILE_NUMBER`, `INCOMING_NUMBER`, `INCOMING_DATE`) VALUES
(101, 31, 1, 18, 1, 2, 2, NULL, 'https://eehconline-my.sharepoint.com/:b:/g/personal/eehcpco_eehconline_onmicrosoft_com/EbWHZb5We4FDsIs2yU_87t8BAyjxqShKyP8uWBGfIFxisg?e=GHOKDd', NULL, '10 STREET OJ 101200 HANA', 'طلب مقدم من العاملين القاطنين بمساكن مستعمرات شركة القاهرة لإنتاج الكهرباء للموافقة عل صرف مستحقاتهم', 'هبة مصطفى محمد', '01019802816', 1256, '2024-12-20');

-- --------------------------------------------------------

--
-- Table structure for table `inputs_followup_entity`
--

CREATE TABLE `inputs_followup_entity` (
  `INPUTS_ID` int(11) NOT NULL,
  `ENTITY_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inputs_followup_entity`
--

INSERT INTO `inputs_followup_entity` (`INPUTS_ID`, `ENTITY_ID`) VALUES
(101, 8),
(101, 21);

-- --------------------------------------------------------

--
-- Stand-in structure for view `inputs_veiw`
-- (See below for the actual view)
--
CREATE TABLE `inputs_veiw` (
`INPUTS_ID` int(11)
,`SUB_DEPARTMENT_ID` int(11)
,`ENTRY_ID` int(11)
,`SOURCE_ENTITY_ID` int(11)
,`LETTER_TYPE_ID` int(11)
,`DIRECTION_ID` int(11)
,`MANAGER_ID` int(11)
,`ATTACHED_FILE_PATH` varchar(225)
,`WEBSITE_CODE` varchar(50)
,`NPS_ADDRESS` varchar(150)
,`LETTER_SUMMARY` text
,`NPS_LETTER` varchar(100)
,`MOBILE_NUMBER` varchar(11)
,`INCOMING_NUMBER` int(11)
,`INCOMING_DATE` date
,`EMPLOYEE_ID` int(11)
,`SUB_DEPARTMENT_NAME` varchar(100)
,`SOURCE_ENTITY_NAME` varchar(100)
,`LETTER_TYPE` varchar(100)
,`DIRECTION_TYPE` varchar(100)
,`Manager_Title` text
,`DATA_ENTRY_ID` int(11)
,`DATA_ENTRY_NAME` varchar(100)
,`EMPLOYEE_DATA_ENTRY_ID` int(11)
,`DATA_ENTRY_EMPLOYEE` varchar(100)
,`LETTER_CONFIRMATION_ID` int(11)
,`ENTRY_CONFIRMATION` datetime
,`MANAGER_CONFIRMATION` datetime
,`DM_MANAGER_CONFIRMATION` datetime
,`EMPLOYEE_CONFIRMATION` datetime
,`FOLLOWUP_CONFIRMATION` datetime
,`followup_entities` mediumtext
,`MANAGER_NOTES` text
,`DM_user_ID` int(11)
,`DM_Name` varchar(100)
,`employee_user_ID` int(11)
,`Followup_Employee_name` varchar(100)
,`parliament_members__NUMBER` varchar(10)
,`parliament_members_full_name` varchar(100)
,`parliament_members_NICKNAME` varchar(100)
,`senate_members_NUMBER` varchar(10)
,`senate_members_members_full_name` varchar(100)
,`senate_members_NICKNAME` varchar(100)
,`Scan_File_Number` int(11)
,`TOPIC_TYPE` varchar(100)
,`TOPIC_CLASSIFICATION` varchar(100)
,`topics_scope_ID` int(11)
,`TOPIC_SCOPE` varchar(20)
,`final_followup_entity` varchar(100)
,`followup_procedure_1_Date` datetime
,`followup_procedure_1_Note` text
,`followup_procedure_2_Date` datetime
,`followup_procedure_2_Note` text
,`followup_procedure_3_Date` datetime
,`followup_procedure_3_Note` text
,`followup_procedure_4_Date` datetime
,`followup_procedure_4_Note` text
,`followup_procedure_5_Date` datetime
,`followup_procedure_5_Note` text
,`followup_procedure_6_Date` datetime
,`followup_procedure_6_Note` text
,`followup_status_1_Date` datetime
,`followup_status_1` varchar(100)
,`followup_status_1_closing_type` varchar(100)
,`followup_status_2_Date` datetime
,`followup_status_2` varchar(100)
,`followup_status_2_closing_type` varchar(100)
,`followup_status_3_Date` datetime
,`followup_status_3` varchar(100)
,`followup_status_3_closing_type` varchar(100)
,`followup_status_4_Date` datetime
,`followup_status_4` varchar(100)
,`followup_status_4_closing_type` varchar(100)
,`followup_status_5_Date` datetime
,`followup_status_5` varchar(100)
,`followup_status_5_closing_type` varchar(100)
,`followup_status_6_Date` datetime
,`followup_status_6` varchar(100)
,`followup_status_6_closing_type` varchar(100)
,`FINAL_REPLY_SUMMARY` text
,`FINAL_REPLY_DATE` date
,`CURRENT_FOLLOWUP_STATUS` varchar(100)
,`CURRENT_FOLLOWUP_STATUS_DATE` datetime
,`CUREENT_CLOSING_TOPICS_STATUS` varchar(100)
,`TOTAL_FOLLOWUP_PERIOD` bigint(21)
,`response_level` varchar(50)
);

-- --------------------------------------------------------

--
-- Table structure for table `letter_confirmation`
--

CREATE TABLE `letter_confirmation` (
  `INPUTS_ID` int(11) NOT NULL,
  `CONFIRMATION_ORDER` tinyint(4) NOT NULL,
  `CONFIRMATION_DATE` datetime NOT NULL,
  `USER_ID` int(11) NOT NULL,
  `ROLE_ID` int(11) DEFAULT NULL,
  `CONFIRMATION_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `letter_confirmation`
--

INSERT INTO `letter_confirmation` (`INPUTS_ID`, `CONFIRMATION_ORDER`, `CONFIRMATION_DATE`, `USER_ID`, `ROLE_ID`, `CONFIRMATION_ID`) VALUES
(101, 1, '2024-12-21 09:24:56', 1, 1, 1),
(101, 2, '2024-12-22 09:25:37', 4, 2, 2),
(101, 3, '2025-06-23 09:26:05', 7, 3, 3),
(101, 4, '2024-12-25 09:26:25', 44, 4, 4),
(101, 5, '2024-12-27 09:26:54', 44, 4, 5);

-- --------------------------------------------------------

--
-- Table structure for table `letter_type`
--

CREATE TABLE `letter_type` (
  `LETTER_TYPE_ID` int(11) NOT NULL,
  `LETTER_TYPE` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `letter_type`
--

INSERT INTO `letter_type` (`LETTER_TYPE_ID`, `LETTER_TYPE`) VALUES
(25, 'تعليمات رئيس القطاع'),
(23, 'خطاب ادارى'),
(4, 'خطاب استعجال'),
(3, 'خطاب استكمال'),
(2, 'خطاب تجديد'),
(24, 'خطاب تدريب'),
(1, 'خطاب جديد'),
(5, 'خطاب سري'),
(16, 'رد الشركة المصرية لنقل الكهرباء'),
(7, 'رد العضو المتفرغ لشئون شركات الإنتاج'),
(6, 'رد العضو المتفرغ لشئون شركات التوزيع'),
(8, 'رد العضو المتفرغ للتخطيط والبحوث والمشروعات'),
(9, 'رد العضو المتفرغ للشئون المالية والتجارية والتمويل'),
(10, 'رد العضو المتفرغ للموارد البشرية والتدريب والشئون الادارية'),
(13, 'رد المستشار القانونى'),
(18, 'رد جهاز تنظيم مرفق الكهرباء وحماية المستهلك'),
(17, 'رد رئيس الادارة المركزية لشئون مكتب الوزير'),
(11, 'رد رئيس القطاع القانونى'),
(22, 'رد رئيس قطاع المتابعة والاتصال السياسي'),
(21, 'رد رئيس مجلس الادارة'),
(20, 'رد شركة تابعة'),
(12, 'رد قطاع الشئون الفنية لسوق الكهرباء والربط الدولى'),
(14, 'رد قطاع الضبطية القضائية'),
(15, 'رد مركز اعداد القادة'),
(19, 'رد هيئة تنمية واستخدام الطاقة الجديدة والمتجددة');

-- --------------------------------------------------------

--
-- Table structure for table `management`
--

CREATE TABLE `management` (
  `M_LETTER_ID` int(11) NOT NULL,
  `INPUTS_ID` int(11) DEFAULT NULL,
  `OUTPUTS_ID` int(11) DEFAULT NULL,
  `MANAGER_NOTES` text DEFAULT NULL,
  `DM_ID` int(11) NOT NULL,
  `EMPLOYEE_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `management`
--

INSERT INTO `management` (`M_LETTER_ID`, `INPUTS_ID`, `OUTPUTS_ID`, `MANAGER_NOTES`, `DM_ID`, `EMPLOYEE_ID`) VALUES
(1, 101, NULL, 'للتنبيه باللازم', 2, 31),
(201, NULL, 201, 'للتنبيه باللازم', 2, 31);

-- --------------------------------------------------------

--
-- Table structure for table `managers`
--

CREATE TABLE `managers` (
  `MANAGER_ID` int(11) NOT NULL,
  `USER_ID` int(11) NOT NULL,
  `TITLE` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `managers`
--

INSERT INTO `managers` (`MANAGER_ID`, `USER_ID`, `TITLE`) VALUES
(1, 4, 'مدير عام الادارة العامة للاتصال السياسي'),
(2, 5, 'مدير عام الادارة العامة للمتابعة'),
(3, 48, 'نائب مدير عام الادارة العامة للإتصال السياسي');

-- --------------------------------------------------------

--
-- Table structure for table `operations`
--

CREATE TABLE `operations` (
  `O_LETTER_ID` int(11) NOT NULL,
  `M_LETTER_ID` int(11) NOT NULL,
  `INPUTS_ID` int(11) DEFAULT NULL,
  `OUTPUTS_ID` int(11) DEFAULT NULL,
  `EMPLOYEE_ID` int(11) NOT NULL,
  `PARLIAMENT_MEMBER_ID` int(11) DEFAULT NULL,
  `SENATE_MEMBER_ID` int(11) DEFAULT NULL,
  `FILE_NUMBER` int(11) DEFAULT NULL,
  `TOPIC_TYPE_ID` int(11) DEFAULT NULL,
  `TOPIC_CLASSIFICATION_ID` int(11) DEFAULT NULL,
  `TOPIC_SCOPE_ID` int(11) DEFAULT NULL,
  `ENTITY_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `operations`
--

INSERT INTO `operations` (`O_LETTER_ID`, `M_LETTER_ID`, `INPUTS_ID`, `OUTPUTS_ID`, `EMPLOYEE_ID`, `PARLIAMENT_MEMBER_ID`, `SENATE_MEMBER_ID`, `FILE_NUMBER`, `TOPIC_TYPE_ID`, `TOPIC_CLASSIFICATION_ID`, `TOPIC_SCOPE_ID`, `ENTITY_ID`) VALUES
(101, 1, 101, NULL, 31, 65, NULL, 1010, 3, 19, 3, 21),
(201, 201, NULL, 201, 31, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `outputs`
--

CREATE TABLE `outputs` (
  `OUTPUTS_ID` int(11) NOT NULL,
  `SUB_DEPARTMENT_ID` int(11) NOT NULL,
  `ENTRY_ID` int(11) NOT NULL,
  `SOURCE_ENTITY_ID` int(11) NOT NULL,
  `LETTER_TYPE_ID` int(11) NOT NULL,
  `DIRECTION_ID` int(11) NOT NULL,
  `MANAGER_ID` int(11) NOT NULL,
  `OUTPUTS_CONFIRMATION_ORDER_ID` int(11) NOT NULL,
  `ATTACHED_FILE_PATH` varchar(225) DEFAULT NULL,
  `LETTER_SUMMARY` text NOT NULL,
  `OUTCOME_NUMBER` int(11) NOT NULL,
  `OUTCOME_DATE` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `outputs`
--

INSERT INTO `outputs` (`OUTPUTS_ID`, `SUB_DEPARTMENT_ID`, `ENTRY_ID`, `SOURCE_ENTITY_ID`, `LETTER_TYPE_ID`, `DIRECTION_ID`, `MANAGER_ID`, `OUTPUTS_CONFIRMATION_ORDER_ID`, `ATTACHED_FILE_PATH`, `LETTER_SUMMARY`, `OUTCOME_NUMBER`, `OUTCOME_DATE`) VALUES
(201, 21, 3, 2, 21, 2, 1, 1, 'https://eehconline-my.sharepoint.com/:b:/g/personal/eehcpco_eehconline_onmicrosoft_com/EbWHZb5We4FDsIs2yU_87t8BAyjxqShKyP8uWBGfIFxisg?e=GHOKDd', 'رد رئيس مجلس الادارة على طلب مقدم من العاملين القاطنين بمساكن مستعمرات شركة القاهرة لإنتاج الكهرباء للموافقة عل صرف مستحقاتهم', 25115, '2024-12-20');

-- --------------------------------------------------------

--
-- Table structure for table `outputs_followup_entity`
--

CREATE TABLE `outputs_followup_entity` (
  `OUTPUTS_ID` int(11) NOT NULL,
  `ENTITY_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `outputs_followup_entity`
--

INSERT INTO `outputs_followup_entity` (`OUTPUTS_ID`, `ENTITY_ID`) VALUES
(201, 7),
(201, 19);

-- --------------------------------------------------------

--
-- Table structure for table `o_letter_confirmation`
--

CREATE TABLE `o_letter_confirmation` (
  `OUTPUTS_ID` int(11) NOT NULL,
  `CONFIRMATION_ORDER` tinyint(4) NOT NULL,
  `CONFIRMATION_DATE` datetime NOT NULL,
  `USER_ID` int(11) NOT NULL,
  `ROLE_ID` int(11) DEFAULT NULL,
  `CONFIRMATION_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `o_letter_confirmation`
--

INSERT INTO `o_letter_confirmation` (`OUTPUTS_ID`, `CONFIRMATION_ORDER`, `CONFIRMATION_DATE`, `USER_ID`, `ROLE_ID`, `CONFIRMATION_ID`) VALUES
(201, 1, '2024-12-21 00:00:00', 1, 1, 1),
(201, 2, '2024-12-22 00:00:00', 4, 2, 2),
(201, 3, '2024-12-23 00:00:00', 7, 3, 3),
(201, 4, '2024-12-25 00:00:00', 44, 4, 4),
(201, 5, '2024-12-27 00:00:00', 44, 4, 5);

-- --------------------------------------------------------

--
-- Table structure for table `parliament_members`
--

CREATE TABLE `parliament_members` (
  `PARLIAMENT_MEMBER_ID` int(11) NOT NULL,
  `MEMBERSHIP_NUMBER` varchar(10) DEFAULT NULL,
  `PARLIAMENT_MEMBER_NAME` varchar(100) NOT NULL,
  `NICKNAME` varchar(100) DEFAULT NULL,
  `MOBILE_NUMBER` varchar(11) DEFAULT NULL,
  `GOVERNORATE` varchar(50) DEFAULT NULL,
  `DISTRICT` varchar(50) DEFAULT NULL,
  `PARTY` varchar(50) DEFAULT NULL,
  `LONGITUDE` decimal(10,6) DEFAULT NULL,
  `LATITUDE` decimal(10,6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parliament_members`
--

INSERT INTO `parliament_members` (`PARLIAMENT_MEMBER_ID`, `MEMBERSHIP_NUMBER`, `PARLIAMENT_MEMBER_NAME`, `NICKNAME`, `MOBILE_NUMBER`, `GOVERNORATE`, `DISTRICT`, `PARTY`, `LONGITUDE`, `LATITUDE`) VALUES
(0, 'MEMBERSHIP', 'PARLIAMENT_MEMBER_NAME', 'NICKNAME', 'MOBILE_NUMB', 'GOVERNORATE', 'DISTRICT', 'PARTY', 0.000000, 0.000000),
(1, '1000', 'مجموعة من أعضاء مجلس النواب', 'مجموعة من أعضاء مجلس النواب', '', '', '', '', 0.000000, 0.000000),
(2, '1001', 'السيد المستشار وزير شئون المجالس النيابية', 'السيد المستشار وزير شئون المجالس النيابية', '', '', '', '', 0.000000, 0.000000),
(3, '1002', 'رئيس مجلس النواب', 'رئيس مجلس النواب', '', '', '', '', 0.000000, 0.000000),
(4, '1003', 'قطاع الاتصال السياسي بمجلس النواب', 'قطاع الاتصال السياسي بمجلس النواب', '', '', '', '', 0.000000, 0.000000),
(5, '1004', 'قطاع الشكاوى والتوصل المجتمعي بمجلس النواب', 'قطاع الشكاوى والتوصل المجتمعي بمجلس النواب', '', '', '', '', 0.000000, 0.000000),
(6, '1005', 'وكيل مجلس النواب', 'وكيل مجلس النواب', '', '', '', '', 0.000000, 0.000000),
(7, '1006', 'وكيل أول مجلس النواب', 'وكيل أول مجلس النواب', '', '', '', '', 0.000000, 0.000000),
(8, '1007', ' طلبات إدارة الاتصال السياسي بالوزارة', ' طلبات إدارة الاتصال السياسي بالوزارة', '', '', '', '', 0.000000, 0.000000),
(9, '402', ' إبتهاج أسامة أحمد الطوخي ', ' إبتهاج الطوخي ', '', '', '', '', 0.000000, 0.000000),
(10, '66', ' إبراهيم جميل محمد عويس ', ' إبراهيم عويس ', '', '', '', '', 0.000000, 0.000000),
(11, '235', ' إبراهيم عبد النظير عبد الرحيم مصطفي ', ' إبراهيم نظير ', '', '', '', '', 0.000000, 0.000000),
(12, '596', ' إبراهيم محمد إبراهيم الهنيدي ', ' إبراهيم الهنيدي ', '', '', '', '', 0.000000, 0.000000),
(13, '520', ' إبراهيم محمد إبراهيم محمد ', ' إبراهيم أبو شعيرة ', '', '', '', '', 0.000000, 0.000000),
(14, '137', ' إبراهيم محمد عبد الله الديب ', ' إبراهيم محمد الديب ', '', '', '', '', 0.000000, 0.000000),
(15, '247', ' إبراهيم محمد محمد محمد خليفة أبو دوح ', ' إبراهيم خليفة أبو دوح ', '', '', '', '', 0.000000, 0.000000),
(16, '425', ' إبراهيم مصري أحمد محمد ', ' إبراهيم المصري ', '', '', '', '', 0.000000, 0.000000),
(17, '35', ' أبو العباس فرحات محمود محمد تركي ', ' أبو العباس التركي ', '', '', '', '', 0.000000, 0.000000),
(18, '350', ' إحسان شوقي عبد السلام على ', ' إحسان شوقي ', '', '', '', '', 0.000000, 0.000000),
(19, '110', ' أحمد إبراهيم أحمد السعيد الألفي ', ' أحمد الألفي ', '', '', '', '', 0.000000, 0.000000),
(20, '486', ' أحمد إبراهيم الدسوقي محمد البنا ', ' أحمد البنا ', '', '', '', '', 0.000000, 0.000000),
(21, '242', ' أحمد إبراهيم عطية على ', ' أحمد عواجه ', '', '', '', '', 0.000000, 0.000000),
(22, '364', ' أحمد إبراهيم محمد العوضي ', ' اللواء أحمد العوضي ', '', '', '', '', 0.000000, 0.000000),
(23, '152', ' أحمد أبو زيد محمد أبو زيد ', ' أحمد أبو زيد ', '', '', '', '', 0.000000, 0.000000),
(24, '107', ' أحمد أحمد الحديدي مشميس ', ' أحمد الحديدي ', '', '', '', '', 0.000000, 0.000000),
(25, '12', ' أحمد إسماعيل محمد أحمد ', ' أحمد إسماعيل ', '', '', '', '', 0.000000, 0.000000),
(26, '451', ' أحمد السيد عبد العال أحمد ', ' أحمد جعفر ', '', '', '', '', 0.000000, 0.000000),
(27, '533', ' أحمد السيد مهني أحمد ', ' أحمد مهني ', '', '', '', '', 0.000000, 0.000000),
(28, '135', ' أحمد بلال سعد البرلسي ', ' أحمد بلال البرلسي ', '', '', '', '', 0.000000, 0.000000),
(29, '334', ' أحمد بهاء الدين أحمد شلبي ', ' أحمد بهاء شلبي ', '', '', '', '', 0.000000, 0.000000),
(30, '529', ' أحمد جمال حافظ السجيني ', ' أحمد السجيني ', '', '', '', '', 0.000000, 0.000000),
(31, '237', ' أحمد حسين جودة أحمد ', ' أحمد حسنين جودة ', '', '', '', '', 0.000000, 0.000000),
(32, '171', ' أحمد حلمي خليل الشيشيني ', ' أحمد الشيشيني ', '', '', '', '', 0.000000, 0.000000),
(33, '157', ' أحمد حمدي محمد خطاب شرشوح ', ' أحمد حمدي خطاب ', '', '', '', '', 0.000000, 0.000000),
(34, '44', ' أحمد خليل عبد العزيز خير الله ', ' أحمد خليل خيرالله ', '', '', '', '', 0.000000, 0.000000),
(35, '316', ' أحمد رجب شحات محمد بدوي ', ' أحمد بدوي ', '', '', '', '', 0.000000, 0.000000),
(36, '428', ' أحمد رمزي ناجي عبد الرحيم ', ' أحمد رمزي ', '', '', '', '', 0.000000, 0.000000),
(37, '233', ' أحمد زهير أحمد عبد الغني ', ' حمادة زهير الفولي ', '', '', '', '', 0.000000, 0.000000),
(38, '386', ' أحمد سعد الدين محمد عبد الرحيم ', ' المستشار أحمد سعد الدين ', '', '', '', '', 0.000000, 0.000000),
(39, '179', ' أحمد سعد حلمي محمد نويصر ', ' أحمد سعد نويصر ', '', '', '', '', 0.000000, 0.000000),
(40, '290', ' أحمد سمير محمود على ', ' أحمد سمير صالح ', '', '', '', '', 0.000000, 0.000000),
(41, '184', ' أحمد عاشور أحمد محمد ', ' أحمد عاشور ', '', '', '', '', 0.000000, 0.000000),
(42, '139', ' أحمد عبد الحكيم يوسف دراج ', ' د/ أحمد دراج ', '', '', '', '', 0.000000, 0.000000),
(43, '144', ' أحمد عبد الحميد صديق حجازي ', ' أحمد حجازي ', '', '', '', '', 0.000000, 0.000000),
(44, '45', ' أحمد عبد الحميد عبد الحميد سيد أحمد ', ' أحمد الشريف ', '', '', '', '', 0.000000, 0.000000),
(45, '28', ' أحمد عبد الرؤوف عبد المعطي الطيبي ', ' أحمد الطيبي ', '', '', '', '', 0.000000, 0.000000),
(46, '16', ' أحمد عبد الفتاح محمد عباس ', ' دودو العمدة ', '', '', '', '', 0.000000, 0.000000),
(47, '38', ' أحمد عبد المجيد أحمد محمد عيد ', ' أحمد عبد المجيد ', '', '', '', '', 0.000000, 0.000000),
(48, '222', ' أحمد عبد المحسن عبد العظيم أحمد حته ', ' أحمد حته ', '', '', '', '', 0.000000, 0.000000),
(49, '160', ' أحمد عبده محمد عرجاوي ', ' أحمد العرجاوي ', '', '', '', '', 0.000000, 0.000000),
(50, '516', ' أحمد عثمان أحمد عثمان ', ' م/ أحمد عثمان ', '', '', '', '', 0.000000, 0.000000),
(51, '19', ' أحمد على إبراهيم محمود ', ' أحمد على إبراهيم ', '', '', '', '', 0.000000, 0.000000),
(52, '488', ' أحمد على حسن محمد مقلد ', ' أحمد مقلد ', '', '', '', '', 0.000000, 0.000000),
(53, '213', ' أحمد على عباس أبو زيد ', ' أحمد على عباس ', '', '', '', '', 0.000000, 0.000000),
(54, '39', ' أحمد عوض محمد عوض ', ' أحمد المصري ', '', '', '', '', 0.000000, 0.000000),
(55, '91', ' أحمد فؤاد سليمان بغدادي أباظة ', ' فؤاد أباظة ', '', '', '', '', 0.000000, 0.000000),
(56, '298', ' أحمد فتحي محمد عبد الحميد ', ' أحمد فتحي ', '', '', '', '', 0.000000, 0.000000),
(57, '205', ' أحمد محمد أحمد دياب ', ' أحمد دياب ', '', '', '', '', 0.000000, 0.000000),
(58, '275', ' أحمد محمد أحمد عبد الله ', ' أحمد العقاطي ', '', '', '', '', 0.000000, 0.000000),
(59, '49', ' أحمد محمد أحمد فرغل ', ' أحمد فرغلي ', '', '', '', '', 0.000000, 0.000000),
(60, '54', ' أحمد محمد بدران بشارة البعلي ', ' أحمد بدران البعلي ', '', '', '', '', 0.000000, 0.000000),
(61, '296', ' أحمد محمد زيدان الدمرداش ', ' أحمد زيدان ', '', '', '', '', 0.000000, 0.000000),
(62, '94', ' أحمد محمد سلام الشرقاوي ', ' أحمد الشرقاوي ', '', '', '', '', 0.000000, 0.000000),
(63, '268', ' أحمد محمد صالح حسن على ', ' أحمد صالح ', '', '', '', '', 0.000000, 0.000000),
(64, '255', ' أحمد محمد عبد السلام صديق قورة ', ' أحمد قورة ', '', '', '', '', 0.000000, 0.000000),
(65, '225', ' أحمد محمد عبد المنعم إسماعيل ', ' أحمد عبد المنعم إسماعيل ', '', '', '', '', 0.000000, 0.000000),
(66, '331', ' أحمد محمد محمد الخشن ', ' أحمد الخشن ', '', '', '', '', 0.000000, 0.000000),
(67, '452', ' أحمد محمد نشأت منصور يوسف ', ' أحمد نشأت منصور ', '', '', '', '', 0.000000, 0.000000),
(68, '441', ' أحمد مصطفي أحمد محمد خليل ', ' أحمد الشناوي ', '', '', '', '', 0.000000, 0.000000),
(69, '50', ' أحمد ياسين أحمد محمد دندش ', ' د/ أحمد دندش ', '', '', '', '', 0.000000, 0.000000),
(70, '348', ' أحمد يحي عبد السلام يحي ', ' أحمد يحي الجحش ', '', '', '', '', 0.000000, 0.000000),
(71, '474', ' أحمد يوسف أحمد إدريس ', ' أحمد إدريس ', '', '', '', '', 0.000000, 0.000000),
(72, '194', ' أسامة حسني أحمد الأشموني ', ' أسامة الأشموني ', '', '', '', '', 0.000000, 0.000000),
(73, '61', ' أسامة فتحي محمد عبد الرحمن ', ' أسامة فتحي عبد الرحمن ', '', '', '', '', 0.000000, 0.000000),
(74, '506', ' أسامة محمد محمد حسن العبد ', ' أ.د/ أسامة العبد ', '', '', '', '', 0.000000, 0.000000),
(75, '216', ' أشرف أحمد عبد العزيز حسانين ', ' أشرف أحمد عبد العزيز الأحمداوي ', '', '', '', '', 0.000000, 0.000000),
(76, '62', ' أشرف أمين عبد العليم أحمد ', ' أشرف أمين عبد العليم أحمد ', '', '', '', '', 0.000000, 0.000000),
(77, '258', ' أشرف ابو الفضل أحمد عبد العاطي ', ' أشرف ابو الفضل ', '', '', '', '', 0.000000, 0.000000),
(78, '104', ' أشرف الشبراوي سعد محمد أبو العلا ', ' أشرف الشبراوي أبو العلا ', '', '', '', '', 0.000000, 0.000000),
(79, '464', ' أشرف رشاد عبد الحميد أحمد ', ' أشرف رشاد الشريف ', '', '', '', '', 0.000000, 0.000000),
(80, '526', ' أشرف رشاد عثمان محمد قاسم ', ' أشرف رشاد عثمان ', '', '', '', '', 0.000000, 0.000000),
(81, '165', ' أشرف سيف النصر عبد الحليم المقرحي ', ' أشرف المقرحي ', '', '', '', '', 0.000000, 0.000000),
(82, '21', ' أشرف محمود إبراهيم حاتم ', ' د/ أشرف حاتم ', '', '', '', '', 0.000000, 0.000000),
(83, '401', ' ألفت على كامل عبد الفتاح عبد المجيد ', ' د/ ألفت كامل ', '', '', '', '', 0.000000, 0.000000),
(84, '459', ' ألفت مصطفي عبد العال محمد ', ' ألفت المزلاوي ', '', '', '', '', 0.000000, 0.000000),
(85, '455', ' إلهامي محمد فاروق رياض خليل البارودي ', ' لواء/ إلهامي البارودي ', '', '', '', '', 0.000000, 0.000000),
(86, '357', ' آمال إبراهيم عبد الحميد السيد حسن ', ' آمال عبد الحميد ', '', '', '', '', 0.000000, 0.000000),
(87, '518', ' آمال رزق الله ميخائيل رزق الله ', ' آمال رزق الله ', '', '', '', '', 0.000000, 0.000000),
(88, '87', ' إمام منصور حسن منصور ', ' إمام منصور ', '', '', '', '', 0.000000, 0.000000),
(89, '475', ' أماني إميل جرس ميخائيل ', ' أماني إميل الشعولي ', '', '', '', '', 0.000000, 0.000000),
(90, '556', ' أمل زكريا قطب عبد الوهاب أبو شارب ', ' د/ أمل زكريا قطب أبو شارب ', '', '', '', '', 0.000000, 0.000000),
(91, '403', ' أمل سلامة أحمد محمد ', ' أمل سلامة ', '', '', '', '', 0.000000, 0.000000),
(92, '512', ' أمل مصطفي حسين عصفور ', ' أمل عصفور ', '', '', '', '', 0.000000, 0.000000),
(93, '432', ' أمنية محمود رجب حسين ', ' أمنية رجب ', '', '', '', '', 0.000000, 0.000000),
(94, '406', ' أميرة بهاء الدين بدر أبو شقة ', ' أميرة أبو شقة ', '', '', '', '', 0.000000, 0.000000),
(95, '431', ' أميرة سعد محمد عبد الله ', ' أميرة سعد الحداد ', '', '', '', '', 0.000000, 0.000000),
(96, '312', ' أميرة صابر السيد محمد ', ' أميرة صابر ', '', '', '', '', 0.000000, 0.000000),
(97, '325', ' أميرة عاطف صابر أحمد ', ' أميرة العادلي ', '', '', '', '', 0.000000, 0.000000),
(98, '497', ' أميرة يسري عبد الله سالم ', ' أميرة يسري الديب ', '', '', '', '', 0.000000, 0.000000),
(99, '4', ' أمين محمد على مسعود ', ' أمين مسعود ', '', '', '', '', 0.000000, 0.000000),
(100, '363', ' أية فوزى فتى ', ' أية فوزى فتى ', '', '', '', '', 0.000000, 0.000000),
(101, '75', ' إيمان سالم محمد سالم خضر ', ' إيمان خضر ', '', '', '', '', 0.000000, 0.000000),
(102, '409', ' أيمن شكري هنري شرموخ ', ' أيمن شكري هنري شرموخ ', '', '', '', '', 0.000000, 0.000000),
(103, '367', ' إيناس إبراهيم عبد الحليم متولي ', ' إيناس عبد الحليم ', '', '', '', '', 0.000000, 0.000000),
(104, '1', ' ابانوب عزت عزيز معوض ', ' ابانوب عزت عزيز معوض ', '', '', '', '', 0.000000, 0.000000),
(105, '161', ' اسامة أنور عبد الفتاح المصري ', ' أسامة المصري ', '', '', '', '', 0.000000, 0.000000),
(106, '114', ' اسامة محمد عبد العاطي متولي ', ' اسامة عبد العاطي ', '', '', '', '', 0.000000, 0.000000),
(107, '388', 'اسماء سعد سليم حسين محمد الجمال', 'اسماء سعد الجمال', '', '', '', '', 0.000000, 0.000000),
(108, '241', ' الحسيني عيسي جلال أحمد ', ' الحسيني جلال ', '', '', '', '', 0.000000, 0.000000),
(109, '376', ' السعيد عبد العظيم على عمارة ', ' اللواء / السعيد عمارة ', '', '', '', '', 0.000000, 0.000000),
(110, '121', ' السيد أبو اليزيد سيد أحمد شمس الدين ', ' سيد شمس الدين ', '', '', '', '', 0.000000, 0.000000),
(111, '92', ' السيد أحمد عبد اللطيف عثمان عبد الله ', ' د/ أحمد عبد اللطيف الطحاوي ', '', '', '', '', 0.000000, 0.000000),
(112, '101', ' السيد الخضر على جوهر ', ' السيد الخضر جوهر ', '', '', '', '', 0.000000, 0.000000),
(113, '362', ' السيد سمير السيد عبد المقصود ', ' السيد سمير ', '', '', '', '', 0.000000, 0.000000),
(114, '93', ' السيد محمد إبراهيم رحمو ', ' السيد رحمو ', '', '', '', '', 0.000000, 0.000000),
(115, '260', ' السيد محمد المنوفي على ', ' السيد المنوفي ', '', '', '', '', 0.000000, 0.000000),
(116, '43', ' الصافي عبد العال محمد الصغير ', ' محمد عبد العال الصغير ', '', '', '', '', 0.000000, 0.000000),
(117, '22', ' الطاهر عبد الحميد محمود سليم ', ' الطاهر سليم ', '', '', '', '', 0.000000, 0.000000),
(118, '542', ' ايات حسين على حسين الحداد ', ' د/ ايات الحداد ', '', '', '', '', 0.000000, 0.000000),
(119, '328', ' ايرين سعيد عبدالمعز سعيد ', ' د / ايرين سعيد ', '', '', '', '', 0.000000, 0.000000),
(120, '510', ' ايفلين متى بطرس زخارى ', ' ايفلين متى ', '', '', '', '', 0.000000, 0.000000),
(121, '483', ' ايلاريا سمير حارص عجايبى ', ' ايلاريا سمير حارص ', '', '', '', '', 0.000000, 0.000000),
(122, '504', ' ايمان عبدالقادر السيد محمد ', ' ايمان الالفى ', '', '', '', '', 0.000000, 0.000000),
(123, '569', ' ايمان محمد طلعت احمد العجوز ', ' إيمان العجوز ', '', '', '', '', 0.000000, 0.000000),
(124, '391', ' ايمن احمد حسين ابو العلا ', ' د.ايمن ابو العلا ', '', '', '', '', 0.000000, 0.000000),
(125, '153', ' ايمن عبد الهادى سليمان معاذ ', ' ايمن معاذ ', '', '', '', '', 0.000000, 0.000000),
(126, '293', ' ايمن محسب سالم فرج ', ' د. ايمن محسب ', '', '', '', '', 0.000000, 0.000000),
(127, '578', ' ايه محمود عبدا لله محمد مدنى ', ' ايه مدنى ', '', '', '', '', 0.000000, 0.000000),
(128, '287', ' ايهاب احمد سيد بدوى ', ' ايهاب العمده ', '', '', '', '', 0.000000, 0.000000),
(129, '112', ' ايهاب انيس عبد اللطيف عبد الله ', ' ايهاب انيس ', '', '', '', '', 0.000000, 0.000000),
(130, '429', ' ايهاب عادل رمزى حنا ', ' د/ ايهاب رمزى ', '', '', '', '', 0.000000, 0.000000),
(131, '285', ' ايهاب عاطف راغب اسكندر ', ' ايهاب الطماوى ', '', '', '', '', 0.000000, 0.000000),
(132, '224', ' ايهاب عبد العظيم جابر احمد ', ' ايهاب عبد العظيم جابر احمد ', '', '', '', '', 0.000000, 0.000000),
(133, '389', ' ايهاب منصور بسطاوى منصور ', ' ايهاب منصور ', '', '', '', '', 0.000000, 0.000000),
(134, '120', ' باسم عبد المحسن حامد حجازى ', ' باسم حجازى ', '', '', '', '', 0.000000, 0.000000),
(135, '267', ' باهى امين محمد محمود ', ' باهى امين مسعود ', '', '', '', '', 0.000000, 0.000000),
(136, '162', ' بلال حامد عيسوي النحال ', ' بلال النحال ', '', '', '', '', 0.000000, 0.000000),
(137, '265', ' بهاء الدين ابو الحمد عثمان عبد العاطى ', ' بهاء الدين ابو الحمد عثمان عبد العاطى ', '', '', '', '', 0.000000, 0.000000),
(138, '449', ' تامر عبد القادر احمد عبد القادر ', ' تامر عبد القادر ', '', '', '', '', 0.000000, 0.000000),
(139, '219', ' توحيد تامر على محمد موسى ', ' احمد تامر ', '', '', '', '', 0.000000, 0.000000),
(140, '90', ' ثروت محمد فكرى فؤاد سويلم ', ' ثروت سويلم ', '', '', '', '', 0.000000, 0.000000),
(141, '269', ' جابر ابراهيم احمد خليل ', ' جابر ابو خليل ', '', '', '', '', 0.000000, 0.000000),
(142, '521', ' جازى سعد عايد سعد ', ' الشيخ جازى ', '', '', '', '', 0.000000, 0.000000),
(143, '583', ' جمال حلمى محمد السعيد ', ' د/ جمال السعيد ', '', '', '', '', 0.000000, 0.000000),
(144, '273', ' جمال عبد الله قاسم رسلان ', ' جمال الشورى ', '', '', '', '', 0.000000, 0.000000),
(145, '55', ' جمال عبيد محمد احمد ', ' جمال عبيد ', '', '', '', '', 0.000000, 0.000000),
(146, '57', ' جمال فؤاد السيد السيد مدكور ', ' الحاج عربى فؤاد ', '', '', '', '', 0.000000, 0.000000),
(147, '257', ' جمال محمد احمد عامر ', ' العمدة مبارك عامر الجبلوى ', '', '', '', '', 0.000000, 0.000000),
(148, '558', ' جمان هشام محمد عمارة ', ' جمان هشام عمارة ', '', '', '', '', 0.000000, 0.000000),
(149, '380', ' جميانه لويس يوسف عبدالمسيح ', ' جميانة لويس ', '', '', '', '', 0.000000, 0.000000),
(150, '575', ' جيهان محمد ابراهيم ذكى ', ' جيهان ذكى ', '', '', '', '', 0.000000, 0.000000),
(151, '314', ' جيهان مصطفي منصور البيومي ', ' د/ جيهان البيومي ', '', '', '', '', 0.000000, 0.000000),
(152, '84', ' حاتم احمد عبد العزيز احمد ', ' حاتم عبد العزيز ', '', '', '', '', 0.000000, 0.000000),
(153, '243', ' حاتم محمود على محمد مبارك ', ' حاتم مبارك ', '', '', '', '', 0.000000, 0.000000),
(154, '176', ' حازم رياض جودة على عويان ', ' حازم عويان ', '', '', '', '', 0.000000, 0.000000),
(155, '584', ' حازم محمد يحيى امام ', ' حازم امام ', '', '', '', '', 0.000000, 0.000000),
(156, '71', ' حافظ شكري حافظ أحمد عمران ', ' حافظ عمران ', '', '', '', '', 0.000000, 0.000000),
(157, '138', ' حامد جلال حامد جهجه ', ' حامد جهجه ', '', '', '', '', 0.000000, 0.000000),
(158, '181', ' حسام الدين المندوه توفيق الخواجه ', ' حسام المندوه الحسينى ', '', '', '', '', 0.000000, 0.000000),
(159, '234', ' حسام الدين حلمي ماضي محمود ', ' د . حسام ماضي ', '', '', '', '', 0.000000, 0.000000),
(160, '481', ' حسام الدين صالح محمود عوض الله ', ' حسام عوض الله ', '', '', '', '', 0.000000, 0.000000),
(161, '175', ' حسام الدين عاشور محمد على ', ' حسام عاشور ايوب ', '', '', '', '', 0.000000, 0.000000),
(162, '585', ' حسام السيد متولى غالى ', ' حسام غالى ', '', '', '', '', 0.000000, 0.000000),
(163, '548', ' حسام محمد اسماعيل عبد الحليم الصيرفى ', ' حسام الصيرفى ', '', '', '', '', 0.000000, 0.000000),
(164, '20', ' حسام محمد زكي إبراهيم ', ' حسام زكي ', '', '', '', '', 0.000000, 0.000000),
(165, '214', ' حسام محمد محمود احمد ', ' حسام العمده ', '', '', '', '', 0.000000, 0.000000),
(166, '226', ' حسام محمود أحمد أحمد ', ' حسام أبو زيد ', '', '', '', '', 0.000000, 0.000000),
(167, '96', ' حسن حسين محمد احمد المير ', ' حسن حسين محمد احمد المير ', '', '', '', '', 0.000000, 0.000000),
(168, '477', ' حسن سيد خليل محمد ', ' حسن خليل ', '', '', '', '', 0.000000, 0.000000),
(169, '48', ' حسن طارق حسن عمار ', ' حسن عمار ', '', '', '', '', 0.000000, 0.000000),
(170, '117', ' حسن عبد الوهاب محمد عيسى ', ' حسن عبد الوهاب محمد عيسى ', '', '', '', '', 0.000000, 0.000000),
(171, '318', ' حسن عمر محمد حسنين ', ' حسن عمر حسنين ', '', '', '', '', 0.000000, 0.000000),
(172, '564', ' حسن فتحى سليمان عبدالقادر ', ' حسن ابو قديرة ', '', '', '', '', 0.000000, 0.000000),
(173, '46', ' حسين رجب حسين تاعب ', ' حسين العقارى ', '', '', '', '', 0.000000, 0.000000),
(174, '26', ' حشمت اسماعيل محمود ابو حجر ', ' حشمت ابو حجر ', '', '', '', '', 0.000000, 0.000000),
(175, '419', ' حمدى سعد عمر سليمان ', ' حمدى سليمان ', '', '', '', '', 0.000000, 0.000000),
(176, '167', ' حمدى عبد الوهاب عثمان حمد ابو خشيم ', ' حمدى ابو خشيم ', '', '', '', '', 0.000000, 0.000000),
(177, '276', ' حمدى محمد حسن سليمان ', ' حمدى محمد حسن سليمان ', '', '', '', '', 0.000000, 0.000000),
(178, '79', ' حموده محمد حموده يحى ', ' حموده محمد حموده يحى ', '', '', '', '', 0.000000, 0.000000),
(179, '283', ' حميد سليمان محمد موسى ', ' حميد سليمان ابو بريك ', '', '', '', '', 0.000000, 0.000000),
(180, '336', ' حنان حسنى بشار احمد ', ' د/ حنان حسنى بشار ', '', '', '', '', 0.000000, 0.000000),
(181, '503', ' حنان عبده الشحات ابراهيم عمار ', ' د/ حنان عمار ', '', '', '', '', 0.000000, 0.000000),
(182, '414', ' حنان محمد عبد المنعم محمد على ', ' حنان عبد المنعم عوض ', '', '', '', '', 0.000000, 0.000000),
(183, '531', ' خالد احمد محمد شلبى ', ' خالد احمد محمد شلبى ', '', '', '', '', 0.000000, 0.000000),
(184, '552', ' خالد احمد محمد محمد ', ' د/ خالد بدوى ', '', '', '', '', 0.000000, 0.000000),
(185, '191', ' خالد تامر عبد الرحمن عبدالسيد ', ' خالد تامر طايع ', '', '', '', '', 0.000000, 0.000000),
(186, '27', ' خالد عبد الحميد عبده طنطاوى ', ' خالد طنطاوى ', '', '', '', '', 0.000000, 0.000000),
(187, '82', ' خالد عبد الرحمن عبد الله احمد مشهو ', ' خالد مشهور ', '', '', '', '', 0.000000, 0.000000),
(188, '484', ' خالد عبد العظيم احمد عبد المولى ', ' خالد عبد العظيم عبد المولى ', '', '', '', '', 0.000000, 0.000000),
(189, '166', ' خالد عبد المولي عبد الرازق خطاب خطيب ', ' خالد أبو خطيب ', '', '', '', '', 0.000000, 0.000000),
(190, '263', ' خالد عبد الوهاب محمدين خلف الله ', ' خالد ابو نحول ', '', '', '', '', 0.000000, 0.000000),
(191, '24', ' خالد على عبد الله كمالى ', ' د/ خالد القط ', '', '', '', '', 0.000000, 0.000000),
(192, '262', ' خالد محمد عبد الفتاح أبو بكر خلف الله ', ' خالد خلف ', '', '', '', '', 0.000000, 0.000000),
(193, '105', ' خالد مصطفي كامل عبد السلام موسي ', ' خالد الحداد ', '', '', '', '', 0.000000, 0.000000),
(194, '270', ' خالد يوسف احمد رضوان ', ' خالد رضوان ', '', '', '', '', 0.000000, 0.000000),
(195, '250', ' خليفه رضوان خلف رضوان ', ' د/ خليفه رضوان ', '', '', '', '', 0.000000, 0.000000),
(196, '573', ' داليا السيد محمد السيد السعدني ', ' داليا السعدني ', '', '', '', '', 0.000000, 0.000000),
(197, '65', ' درويش محمود محمد مرعى ', ' درويش مرعى ', '', '', '', '', 0.000000, 0.000000),
(198, '580', ' درية عبد الحق على شرف الدين ', ' د/ درية شرف الدين ', '', '', '', '', 0.000000, 0.000000),
(199, '356', ' دعاء عبد المنعم محمود عريبي ', ' دعاء عريبي ', '', '', '', '', 0.000000, 0.000000),
(200, '322', ' دعاء محمد سليمان عبدالحفيظ ', ' دعاء سليمان ', '', '', '', '', 0.000000, 0.000000),
(201, '594', ' دينا احمد اسماعيل على ', ' دينا اسماعيل ', '', '', '', '', 0.000000, 0.000000),
(202, '581', ' دينا عبدالكريم صادق مكسيموس ', ' دينا عبدالكريم صادق مكسيموس ', '', '', '', '', 0.000000, 0.000000),
(203, '536', ' رانية سمير فهمي الجزايرلي ', ' رانية الجزايرلي ', '', '', '', '', 0.000000, 0.000000),
(204, '562', ' راويه مختار محمود عبدالمقصود ', ' راوية مختار ', '', '', '', '', 0.000000, 0.000000),
(205, '561', ' رحاب عبد الغني رمضان محمود ', ' رحاب عبد الغني رمضان ', '', '', '', '', 0.000000, 0.000000),
(206, '470', ' رحاب عبدالرحيم اسماعيل السيد ', ' رحاب عبد الرحيم الغول ', '', '', '', '', 0.000000, 0.000000),
(207, '509', ' رحاب محمد مصطفي موسي ', ' رحاب موسي ', '', '', '', '', 0.000000, 0.000000),
(208, '519', ' رحمى عبد ربه عبد الرحمن محمد ', ' رحمى بكير ', '', '', '', '', 0.000000, 0.000000),
(209, '274', ' رزق جالي نصر الله نوح ', ' رزق جالي ', '', '', '', '', 0.000000, 0.000000),
(210, '47', ' رزق راغب ضيف الله حسين ', ' رزق راغب ', '', '', '', '', 0.000000, 0.000000),
(211, '305', ' رشا حسني عبد الرحمن حسن ', ' رشا المغربي ', '', '', '', '', 0.000000, 0.000000),
(212, '433', ' رشا سعيد صبحى محمد سليمان ', ' رشا ابوشقرة ', '', '', '', '', 0.000000, 0.000000),
(213, '351', ' رشا عبدالفتاح السيد رمضان ', ' رشا رمضان ', '', '', '', '', 0.000000, 0.000000),
(214, '559', ' رشا فايز شعبان كامل ', ' رشا كليب ', '', '', '', '', 0.000000, 0.000000),
(215, '100', ' رضا عبد الله محمد غازي حبيب ', ' رضا غازي ', '', '', '', '', 0.000000, 0.000000),
(216, '517', ' رضوى اسماعيل على جعفر ', ' رضوى جعفر ', '', '', '', '', 0.000000, 0.000000),
(217, '450', ' رغدة نجاتى ', ' رغدة نجاتى ', '', '', '', '', 0.000000, 0.000000),
(218, '411', ' رفعت احمد سعيد درويش ', ' رفعت ضاوى ', '', '', '', '', 0.000000, 0.000000),
(219, '246', ' رفعت شكيب خفاجى همام ', ' رفعت شكيب ', '', '', '', '', 0.000000, 0.000000),
(220, '462', ' رقيه عبدالعزيز محمد عبدالمنعم ', ' رقية الهللي ', '', '', '', '', 0.000000, 0.000000),
(221, '539', ' روان اشرف محمدى لشين ', ' روان لشين ', '', '', '', '', 0.000000, 0.000000),
(222, '229', ' رياض عبد الستار حسن ابراهيم ', ' الحاج رياض ', '', '', '', '', 0.000000, 0.000000),
(223, '479', ' ريهام عبدالنبى السيد ابراهيم ', ' ريهام عبد النبى السيد ابراهيم ', '', '', '', '', 0.000000, 0.000000),
(224, '244', ' زكريا محمد السيد حسان ', ' زكريا حسان ', '', '', '', '', 0.000000, 0.000000),
(225, '173', ' زكى عباس عبد الظاهر ابو بكر ', ' زكى عباس عبد الظاهر ابو بكر ', '', '', '', '', 0.000000, 0.000000),
(226, '476', ' زينب محمد بغدادى احمد ', ' زينب السلايمى ', '', '', '', '', 0.000000, 0.000000),
(227, '557', ' ساره عادل محمد اسماعيل ', ' ساره النحاس ', '', '', '', '', 0.000000, 0.000000),
(228, '595', ' سالم سليمان سالم مراحيل ', ' سالم ابو مراحيل ', '', '', '', '', 0.000000, 0.000000),
(229, '527', ' سامح عبد المنعم خليل ابراهيم ', ' سامح السايح ', '', '', '', '', 0.000000, 0.000000),
(230, '133', ' سامح فتحى اسماعيل حبيب ', ' سامح حبيب ', '', '', '', '', 0.000000, 0.000000),
(231, '329', ' سامر محمد أحمد التلاوي ', ' سامر التلاوي ', '', '', '', '', 0.000000, 0.000000),
(232, '211', ' سامى توفيق محمد كامل معوض ', ' سامى توفيق محمد كامل معوض ', '', '', '', '', 0.000000, 0.000000),
(233, '78', ' سامى عبد العزيز نصر الله سلامة ', ' سامى نصر الله ', '', '', '', '', 0.000000, 0.000000),
(234, '454', ' سامى فتحى فهمى سوس ', ' سامى سوس ', '', '', '', '', 0.000000, 0.000000),
(235, '281', ' سامى كامل عامر عمرو ', ' سامي كامل ', '', '', '', '', 0.000000, 0.000000),
(236, '53', ' سامى محمد على سليم ', ' سامى سليم ', '', '', '', '', 0.000000, 0.000000),
(237, '515', ' سامى محمد موسى هاشم عرفات ', ' سامى هاشم ', '', '', '', '', 0.000000, 0.000000),
(238, '522', ' ساميه محمد نجيب توفيق عبده ', ' ساميه توفيق ', '', '', '', '', 0.000000, 0.000000),
(239, '566', ' سحر احمد عيد احمد خليل ', ' سحر عيد ', '', '', '', '', 0.000000, 0.000000),
(240, '158', ' سحر بشير مختار معتوق ', ' سحر بشير معتوق ', '', '', '', '', 0.000000, 0.000000),
(241, '469', ' سحر صدقي عبد العظيم محمد ', ' سحر صدقي خليفة ', '', '', '', '', 0.000000, 0.000000),
(242, '535', ' سحر طلعت مصطفى ابراهيم ', ' سحر طلعت ', '', '', '', '', 0.000000, 0.000000),
(243, '589', ' سحر عبد المنعم محمد عطية ', ' سحر عطية ', '', '', '', '', 0.000000, 0.000000),
(244, '353', ' سحر عبدالمنعم عبدالمجيد العشرى ', ' سحر العشرى ', '', '', '', '', 0.000000, 0.000000),
(245, '307', ' سحر محمد بهاءالدين جوده البزار ', ' سحر البزار ', '', '', '', '', 0.000000, 0.000000),
(246, '560', ' سحر مصطفى ابراهيم القاضى ', ' سحر القاضى ', '', '', '', '', 0.000000, 0.000000),
(247, '388', ' سعد سليم محمد حسين الجمال ', ' لواء / سعد الجمال ', '', '', '', '', 0.000000, 0.000000),
(248, '528', ' سعداوي راغب ضيف الله حسين ', ' سعداوي راغب ', '', '', '', '', 0.000000, 0.000000),
(249, '221', ' سعودى عبد الرحمن عبد الغفار حسين ', ' سعودى عبد الرحمن ', '', '', '', '', 0.000000, 0.000000),
(250, '496', ' سكينة عبد السلام سلامة فرج ', ' سكينة سلامة ', '', '', '', '', 0.000000, 0.000000),
(251, '339', ' سلمى محمد محمود مراد ', ' سلمى مراد ', '', '', '', '', 0.000000, 0.000000),
(252, '493', ' سليمان حميد وهدان عمارة ', ' سليمان وهدان ', '', '', '', '', 0.000000, 0.000000),
(253, '282', ' سليمان عطيوى محمد سليمان ', ' سليمان عطيوى ', '', '', '', '', 0.000000, 0.000000),
(254, '397', ' سمر السيد على عطيه سالم ', ' د/ سمر سالم ', '', '', '', '', 0.000000, 0.000000),
(255, '130', ' سمير جابر محمود عيسى ', ' سمير جابر عيسى ', '', '', '', '', 0.000000, 0.000000),
(256, '72', ' سمير صبحى عليوة ابراهيم ', ' سمير شاهين ', '', '', '', '', 0.000000, 0.000000),
(257, '309', ' سميره على توفيق الجزار ', ' سميره الجزار ', '', '', '', '', 0.000000, 0.000000),
(258, '444', ' سناء احمد محمد جمال الدين ', ' سناء السعيد ', '', '', '', '', 0.000000, 0.000000),
(259, '156', ' سناء انور محمد برغش ', ' سناء برغش ', '', '', '', '', 0.000000, 0.000000),
(260, '472', ' سناء حسان طايع على ', ' سناء الحسانى ', '', '', '', '', 0.000000, 0.000000),
(261, '423', ' سهام بشاى عبده حنين ', ' سهام بشاى ', '', '', '', '', 0.000000, 0.000000),
(262, '302', ' سهام مصطفى كمال قطب ', ' سهام مصطفى كمال ', '', '', '', '', 0.000000, 0.000000),
(263, '303', ' سهير احمد عبدالحميد محمد ', ' سهير عبدالحميد ', '', '', '', '', 0.000000, 0.000000),
(264, '498', ' سهير عوض عطيه محمد ', ' سهير القاضى ', '', '', '', '', 0.000000, 0.000000),
(265, '554', ' سوزان شكرى جرجس نجيب ', ' سوزان شكرى ', '', '', '', '', 0.000000, 0.000000),
(266, '541', ' سوسن حسنى حافظ ابراهيم ', ' سوسن حسنى حافظ ', '', '', '', '', 0.000000, 0.000000),
(267, '324', ' سولاف حسين مصطفي درويش ', ' سولاف درويش ', '', '', '', '', 0.000000, 0.000000),
(268, '198', ' سيد احمد سلطان يوسف ', ' سيد سلطان ', '', '', '', '', 0.000000, 0.000000),
(269, '189', ' سيد احمد سيد على سليمان ', ' عمرو القطامى ', '', '', '', '', 0.000000, 0.000000),
(270, '261', ' سيد احمد فؤاد محمد ابو زيد ', ' سيد ابو زيد ', '', '', '', '', 0.000000, 0.000000),
(271, '23', ' سيد حنفي طه محمد ', ' الحاج اشرف ', '', '', '', '', 0.000000, 0.000000),
(272, '513', ' سيد عبدالحميد مصطفى حامد ', ' سيد عبد الحميد الكرماوى ', '', '', '', '', 0.000000, 0.000000),
(273, '5', ' سيد عثمان سيد جاد المولى ', ' ايمن عثمان ', '', '', '', '', 0.000000, 0.000000),
(274, '482', ' سيد قاسم محمد شرقاوى ', ' سيد قاسم ', '', '', '', '', 0.000000, 0.000000),
(275, '6', ' سيد نصر السيد ابو العلا ', ' كابتن سيد نصر ', '', '', '', '', 0.000000, 0.000000),
(276, '300', ' شادية خضير مليجى الجمل ', ' خضير الجمل ', '', '', '', '', 0.000000, 0.000000),
(277, '180', ' شحاته عبدالحافظ محمد ابوزيد ', ' المستشار القتصادي/ شحاتة ابوزيد ', '', '', '', '', 0.000000, 0.000000),
(278, '13', ' شريف فيض الوردانى محمد ', ' شريف الوردانى ', '', '', '', '', 0.000000, 0.000000),
(279, '111', ' شريف مصطفى مصطفى الجبلى ', ' د/ شريف الجبلي ', '', '', '', '', 0.000000, 0.000000),
(280, '457', ' شعبان لطفي محمد عبد الغني ', ' شعبان لطفي محمد عبد الغني ', '', '', '', '', 0.000000, 0.000000),
(281, '340', ' شيرين رضا عبدالقوى طايل ', ' شيرين رضا ', '', '', '', '', 0.000000, 0.000000),
(282, '337', ' شيرين عبدالعزيز بيومى القشاش ', ' شيرين عبدالعزيز ', '', '', '', '', 0.000000, 0.000000),
(283, '537', ' شيرين عيسى حامد عليش ', ' شيرين عليش ', '', '', '', '', 0.000000, 0.000000),
(284, '323', ' شيماء محمد محمد حلاوه ', ' شيماء حلاوه ', '', '', '', '', 0.000000, 0.000000),
(285, '370', ' شيماء محمود نبيه حسانين ', ' د/شيماء محمود نبيه ', '', '', '', '', 0.000000, 0.000000),
(286, '150', ' صابر احمد عبد القوى يوسف ', ' صابر عبد القوى ', '', '', '', '', 0.000000, 0.000000),
(287, '396', ' صبوره محمد السيد صالح ', ' صبورة السيد ', '', '', '', '', 0.000000, 0.000000),
(288, '448', ' صفاء جابر ثابت سيد ', ' صفاء جابر عيادة ', '', '', '', '', 0.000000, 0.000000),
(289, '14', ' صفوت وداد مسعد قليني ', ' صفوت النجار ', '', '', '', '', 0.000000, 0.000000),
(290, '347', ' صقر عبدالفتاح صقر موسى صقر ', ' صقر عبدالفتاح ', '', '', '', '', 0.000000, 0.000000),
(291, '374', ' ضحا مصطفى محمد محمد عاصى ', ' ضحى عاصى ', '', '', '', '', 0.000000, 0.000000),
(292, '116', ' ضياء الدين عصام الدين محمد داود ', ' ضياء الدين داود ', '', '', '', '', 0.000000, 0.000000),
(293, '115', ' ضياء الدين على عوض بصل ', ' ضياء علي بصل ', '', '', '', '', 0.000000, 0.000000),
(294, '532', ' طارق السيد محمود احمد حسنين ', ' طارق السيد ', '', '', '', '', 0.000000, 0.000000),
(295, '187', ' طارق سعيد حسنين عبد الكريم ', ' طارق سعيد ', '', '', '', '', 0.000000, 0.000000),
(296, '192', ' طارق سيد توفيق عبد السلام ', ' طارق شكرى ', '', '', '', '', 0.000000, 0.000000),
(297, '7', ' طارق عثمان احمد شكرى ', ' طارق شكرى ', '', '', '', '', 0.000000, 0.000000),
(298, '453', ' طارق محمد عبد الحميد رضوان ', ' طارق رضوان ', '', '', '', '', 0.000000, 0.000000),
(299, '361', ' طارق محمد فؤاد سعيد الخولى ', ' طارق الخولى ', '', '', '', '', 0.000000, 0.000000),
(300, '418', ' طاهر حسين مجدى عبده الزهرى ', ' طاهر الزهرى ', '', '', '', '', 0.000000, 0.000000),
(301, '170', ' طلبه احمد ثابت عبد المنطلب النحال ', ' طلبة النحال ', '', '', '', '', 0.000000, 0.000000),
(302, '346', ' طلعت عبدالقوى السيد عبداللطيف ', ' طلعت عبدالقوى ', '', '', '', '', 0.000000, 0.000000),
(303, '86', ' طلعت عماد الدين صادق السويدى ', ' طلعت السويدى ', '', '', '', '', 0.000000, 0.000000),
(304, '212', ' طه محمد بهجت محمد ', ' طه الناظر ', '', '', '', '', 0.000000, 0.000000),
(305, '67', ' عادل صلاح منصورعامر ', ' عادل عامر ', '', '', '', '', 0.000000, 0.000000),
(306, '154', ' عادل عبد الوهاب يونس حماد ', ' عادل يونس حماد ', '', '', '', '', 0.000000, 0.000000),
(307, '586', ' عادل عبدالفضيل احمد سعد عياد ', ' عادل عبدالفضيل احمد سعد عياد ', '', '', '', '', 0.000000, 0.000000),
(308, '128', ' عادل محمد على النجار ', ' عادل النجار ', '', '', '', '', 0.000000, 0.000000),
(309, '315', ' عاطف عبد الحميد عواد ناصر ', ' عاطف ناصر ', '', '', '', '', 0.000000, 0.000000),
(310, '252', ' عاطف عثمان سليمان حسين ', ' عاطف كعربان ', '', '', '', '', 0.000000, 0.000000),
(311, '492', ' عاطف محمد المغاورى السيد عبدالفتاح ', ' عاطف المغاورى ', '', '', '', '', 0.000000, 0.000000),
(312, '142', ' عامر حامد عامر الشوربجى ', ' عامر الشوربجى ', '', '', '', '', 0.000000, 0.000000),
(313, '523', ' عايدة سلام سلامه سالمان ', ' عايدة السواركة ', '', '', '', '', 0.000000, 0.000000),
(314, '332', ' عباس احمد عصمت السادات ', ' عباس احمد عصمت السادات ', '', '', '', '', 0.000000, 0.000000),
(315, '85', ' عبد الباقى محمود احمد تركيا ', ' عبد الباقى تركيا ', '', '', '', '', 0.000000, 0.000000),
(316, '197', ' عبد التواب عبد القادر ابو النور عبد اللطيف ', ' عبد التواب عبد القادر ابو النور عبد اللطيف ', '', '', '', '', 0.000000, 0.000000),
(317, '209', ' عبد الحكيم محمد محمد مسعود ', ' عبد الحكيم مسعود ', '', '', '', '', 0.000000, 0.000000),
(318, '375', ' عبد الحميد بدوى دمرداش احمد ', ' عبد الحميد دمرداش ', '', '', '', '', 0.000000, 0.000000),
(319, '155', ' عبد الرؤوف توفيق عبد المقصود فراج ', ' عبد الرؤوف الطنيخى ', '', '', '', '', 0.000000, 0.000000),
(320, '64', ' عبد السلام محمود سيد احمد ', ' عبد السلام الخضراوى ', '', '', '', '', 0.000000, 0.000000),
(321, '280', ' عبد العزيز مطر اسماعيل سالم ', ' عزيز مطر ', '', '', '', '', 0.000000, 0.000000),
(322, '264', ' عبد الفتاح محمد احمد شحات ', ' اللواء/ عبد الفتاح الشحات ', '', '', '', '', 0.000000, 0.000000),
(323, '134', ' عبد الله احمد السيد الشيخ ', ' د/ عبد الله الشيخ ', '', '', '', '', 0.000000, 0.000000),
(324, '491', ' عبد الله احمد جمال الدين ابراهيم لشين ', ' عبد الله لاشين ', '', '', '', '', 0.000000, 0.000000),
(325, '416', ' عبد الله علي عبد الله محمد ', ' عبد الله على مبروك ', '', '', '', '', 0.000000, 0.000000),
(326, '131', ' عبد المنعم ابراهيم ابراهيم شهاب ', ' عبد المنعم شهاب ', '', '', '', '', 0.000000, 0.000000),
(327, '203', ' عبد المنعم محمد عبد العليم جمعة ', ' عبد المنعم عبد العليم ', '', '', '', '', 0.000000, 0.000000),
(328, '278', ' عبد الناصر عطية سعد حسين ', ' ناصر عطية ', '', '', '', '', 0.000000, 0.000000),
(329, '465', ' عبد النبى محمد عبد النبى السمان ', ' هشام الشعينى ', '', '', '', '', 0.000000, 0.000000),
(330, '31', ' عبد النعيم حامد محمود ابراهيم ', ' عبد النعيم حامد ', '', '', '', '', 0.000000, 0.000000),
(331, '342', ' عبد الهادى احمد عبد الهادى القصبى ', ' د.عبد الهادى القصبى ', '', '', '', '', 0.000000, 0.000000),
(332, '385', ' عبد الوهاب احمد حسن خليل ', ' عبد الوهاب خليل ', '', '', '', '', 0.000000, 0.000000),
(333, '551', ' عبدالباسط غريب احمد الشرقاوى ', ' عبدالباسط الشرقاوى ', '', '', '', '', 0.000000, 0.000000),
(334, '33', ' عبدالفتاح محمدعبدالفتاح يحيى ', ' عبدالفتاح يحيى ', '', '', '', '', 0.000000, 0.000000),
(335, '319', ' عبدالله احمد محمد عبدالله مبارك ', ' د/عبدالله احمد عبدالله ', '', '', '', '', 0.000000, 0.000000),
(336, '77', ' عبدالله فهمى رياض محمد اليمانى الرماح ', ' عبد لله الرماح ', '', '', '', '', 0.000000, 0.000000),
(337, '349', ' عبدالمنعم على عبدالمنعم امام ', ' عبدالمنعم امام ', '', '', '', '', 0.000000, 0.000000),
(338, '570', ' عبلة أحمد على الالفى ', ' عبلة أحمد على الالفى ', '', '', '', '', 0.000000, 0.000000),
(339, '458', ' عبلة محمد عمر الهوارى ', ' عبلة الهوارى ', '', '', '', '', 0.000000, 0.000000),
(340, '420', ' عبير جمال محمد على ', ' عبير الحلوانى ', '', '', '', '', 0.000000, 0.000000),
(341, '308', ' عبير محمد السيد نصار ', ' عبير نصار ', '', '', '', '', 0.000000, 0.000000),
(342, '217', ' عثمان المنتصر عبد الرحمن عثمان ', ' العمده عثمان ', '', '', '', '', 0.000000, 0.000000),
(343, '29', ' عرفه مصطفى صالح محمود ', ' عرفه صالح ', '', '', '', '', 0.000000, 0.000000),
(344, '352', ' عزة احمد حسين احمد حسين ', ' عزة حسين ', '', '', '', '', 0.000000, 0.000000),
(345, '60', ' عزيز فؤاد عفيفي حمزه سابق ', ' عزيز سابق ', '', '', '', '', 0.000000, 0.000000),
(346, '51', ' عصام احمد دياب سلامة ', ' عصام دياب ', '', '', '', '', 0.000000, 0.000000),
(347, '149', ' عصام محمد عبد السلام ياسين ', ' د/ عصام ياسين ', '', '', '', '', 0.000000, 0.000000),
(348, '238', ' عصام محمود عثمان محمد ', ' الواء/ عصام العمدة ', '', '', '', '', 0.000000, 0.000000),
(349, '146', ' عصمت عبد الفتاح يس زايد ', ' عصمت زايد ', '', '', '', '', 0.000000, 0.000000),
(350, '514', ' عفاف محمد وهبى حسن زهران ', ' عفاف زهران ', '', '', '', '', 0.000000, 0.000000),
(351, '89', ' علاء احمد عبد النبى ابراهيم ', ' علاء عبد النبى ', '', '', '', '', 0.000000, 0.000000),
(352, '240', ' علاء الدين خير الله محمد خير الله ', ' علاء خير الله ', '', '', '', '', 0.000000, 0.000000),
(353, '440', ' علاء الدين عصام عبدالفتاح عطيه ', ' علاء عصام ', '', '', '', '', 0.000000, 0.000000),
(354, '230', ' علاء الدين محمود محمد محمود ', ' علاء سليمان ', '', '', '', '', 0.000000, 0.000000),
(355, '384', ' علاء السعيد ابراهيم عابد ', ' علاء جعفر ', '', '', '', '', 0.000000, 0.000000),
(356, '147', ' علاء حسن عبد الواحد جعفر ', ' علاء جعفر ', '', '', '', '', 0.000000, 0.000000),
(357, '164', ' علاء حمدى عبد المقصود قريطم ', ' علاء حمدى قريطم ', '', '', '', '', 0.000000, 0.000000),
(358, '196', ' علاء ناجى عبدالرحيم عثمان ', ' علاء ناجى عبدالرحيم عثمان ', '', '', '', '', 0.000000, 0.000000),
(359, '123', ' على احمد على احمد ', ' على ابو احمد ', '', '', '', '', 0.000000, 0.000000),
(360, '507', ' على احمد محمد العساس ', ' العساس ', '', '', '', '', 0.000000, 0.000000),
(361, '37', ' على الدسوقى احمد عبد المولى ', ' م/ سعد الدسوقى ', '', '', '', '', 0.000000, 0.000000),
(362, '88', ' على الدين ابراهيم احمد سيد احمد النجار ', ' علاء النجار ', '', '', '', '', 0.000000, 0.000000),
(363, '590', ' علي جمعة محمد عبدالوهاب ', ' أ.د / علي جمعة ', '', '', '', '', 0.000000, 0.000000),
(364, '195', ' على سمير رجب عبد المجيد ', ' على سماح ', '', '', '', '', 0.000000, 0.000000),
(365, '478', ' على عبد العال سيد احمد ', ' على عبد العال سيد احمد ', '', '', '', '', 0.000000, 0.000000),
(366, '25', ' على عبد الونيس على سواح ', ' على عبد الونيس السواح ', '', '', '', '', 0.000000, 0.000000),
(367, '417', ' على على محمد بدر ', ' د/ على بدر ', '', '', '', '', 0.000000, 0.000000),
(368, '215', ' على فهمى اسماعيل محمد بدوى ', ' على بدوى ', '', '', '', '', 0.000000, 0.000000),
(369, '485', ' على محمد احمد على حسن ', ' على ابو احمد ', '', '', '', '', 0.000000, 0.000000),
(370, '272', ' على محمد عبد الرحيم حسين ', ' علي البدري الملوي ', '', '', '', '', 0.000000, 0.000000),
(371, '345', ' على محمد على عز ', ' على عز ', '', '', '', '', 0.000000, 0.000000),
(372, '279', ' على نور على حسين ', ' على نور على حسين ', '', '', '', '', 0.000000, 0.000000),
(373, '177', ' عماد الدين عبد التواب ابو سريع الدرجلى ', ' لواء/ عماد عبد التواب الدرجلى ', '', '', '', '', 0.000000, 0.000000),
(374, '593', ' عماد خليل كامل خليل ', ' عماد خليل ', '', '', '', '', 0.000000, 0.000000),
(375, '407', ' عماد سعد احمد السيد حموده ', ' عماد سعد حموده ', '', '', '', '', 0.000000, 0.000000),
(376, '36', ' عمر جمال عمر محمد ', ' عمر الغنيمى ', '', '', '', '', 0.000000, 0.000000),
(377, '3', ' عمر محمد عمر محمد رحيم ', ' عمر وطنى ', '', '', '', '', 0.000000, 0.000000),
(378, '377', ' عمرو احمد ابراهيم السيد درويش ', ' عمرو درويش ', '', '', '', '', 0.000000, 0.000000),
(379, '365', ' عمرو جمال احمد يونس ', ' عمرو يونس ', '', '', '', '', 0.000000, 0.000000),
(380, '547', ' عمرو حسين امين هندى ', ' عمرو حسين هندى ', '', '', '', '', 0.000000, 0.000000),
(381, '288', ' عمرو رشدى محمود محمد الخطيب ', ' عمرو رشدى محمود ', '', '', '', '', 0.000000, 0.000000),
(382, '8', ' عمرو محمد فاروق محمد على السنباطى ', ' عمرو السنباطى ', '', '', '', '', 0.000000, 0.000000),
(383, '30', ' عيد حماد محمد عيد ', ' عيد حماد ', '', '', '', '', 0.000000, 0.000000),
(384, '565', ' عيسى عبدالمنعم ابوزيد قاسم ', ' عيسى عبدالمنعم ابوزيد قاسم ', '', '', '', '', 0.000000, 0.000000),
(385, '373', ' غادة غريب محمود عجمي ', ' غادة عجمي ', '', '', '', '', 0.000000, 0.000000),
(386, '338', ' غاده محمد كمال عبدالعزيز قنديل ', ' غادة قنديل ', '', '', '', '', 0.000000, 0.000000),
(387, '404', ' غاده محمود على احمد ', ' غادة على ', '', '', '', '', 0.000000, 0.000000),
(388, '463', ' غاده محمود على احمد عيسى ', ' غادة الضبع ', '', '', '', '', 0.000000, 0.000000),
(389, '129', ' غباشى محمد بدوى بدير ', ' اللواء / غباشى بدير ', '', '', '', '', 0.000000, 0.000000),
(390, '437', ' فاطمه احمد محسن مبارك ', ' فاطمة سليم ', '', '', '', '', 0.000000, 0.000000),
(391, '538', ' فايزه عبدالعظيم فتح الله صالح ', ' فايزه عبدالعظيم فتح الله صالح ', '', '', '', '', 0.000000, 0.000000),
(392, '99', ' فايق الزكى المغازى سلامة ', ' فايق الزكى ', '', '', '', '', 0.000000, 0.000000),
(393, '567', ' فتحيه السنوسي ابوبكر محمد راجح ', ' فتحيه السنوسى ', '', '', '', '', 0.000000, 0.000000),
(394, '588', ' فخري الدين علي محمد الفقي ', ' فخري الفقي ', '', '', '', '', 0.000000, 0.000000),
(395, '330', ' فخرى عبد الله عبد الفتاح ابو النجا طايل ', ' م . فخرى طايل ', '', '', '', '', 0.000000, 0.000000),
(396, '571', ' فرحة عبد العزيز مأمون الشناوى ', ' فرحة عبد العزيز مأمون الشناوى ', '', '', '', '', 0.000000, 0.000000),
(397, '400', ' فريده احمد طاهر ملك ', ' فريدة الشوباشى ', '', '', '', '', 0.000000, 0.000000),
(398, '366', ' فريدى صفوت نجيب البياضى ', ' فريدى البياضى ', '', '', '', '', 0.000000, 0.000000),
(399, '525', ' فضيه سالم عبيدالله سالم ', ' بنت البادية ', '', '', '', '', 0.000000, 0.000000),
(400, '201', ' كامل محمود كامل فيصل ', ' العمده/ كامل فيصل ', '', '', '', '', 0.000000, 0.000000),
(401, '587', ' كريم بدر حلمى رزق الله ', ' كريم بدر حلمى رزق الله ', '', '', '', '', 0.000000, 0.000000),
(402, '148', ' كريم طلعت احمدعصمت السادات ', ' كريم السادات ', '', '', '', '', 0.000000, 0.000000),
(403, '387', ' كريم عبد الكريم ابراهيم درويش ', ' كريم درويش ', '', '', '', '', 0.000000, 0.000000),
(404, '294', ' كمال احمد احمد عامر ', ' لواء كمال عامر ', '', '', '', '', 0.000000, 0.000000),
(405, '70', ' كمال الدين شافعي عبد الحميد ', ' كمال شافعي ابو دنيا ', '', '', '', '', 0.000000, 0.000000),
(406, '200', ' كمال عبد الحليم عطية محمود ', ' كمال ابو جليل ', '', '', '', '', 0.000000, 0.000000),
(407, '76', ' لطفى محمد ابراهيم عثمان شحاته ', ' لطفى شحاته ', '', '', '', '', 0.000000, 0.000000),
(408, '355', ' ليلى احمد احمد ابواسماعيل ', ' ليلى احمد ابواسماعيل ', '', '', '', '', 0.000000, 0.000000),
(409, '301', ' ماجده السيد محمد بكرى ', ' ماجده بكرى ', '', '', '', '', 0.000000, 0.000000),
(410, '327', ' مارسيل سمير صدقى فام ', ' مارسيل سمير ', '', '', '', '', 0.000000, 0.000000),
(411, '395', ' ماهيتاب محمد عبدالهادى حسنين ', ' ماهيتاب عبد الهادى ', '', '', '', '', 0.000000, 0.000000),
(412, '398', ' مايسة احمد عطوة عبد الحميد ', ' مايسة عطوه ', '', '', '', '', 0.000000, 0.000000),
(413, '63', ' مجاهد صدقى محمد نصار ', ' مجاهد نصار ', '', '', '', '', 0.000000, 0.000000),
(414, '73', ' مجدى جلال عبد العزيز عاشور ', ' مجدى عاشور ', '', '', '', '', 0.000000, 0.000000),
(415, '40', ' مجدى صادق محمد زكى صادق الوليلى ', ' مجدى الوليلى ', '', '', '', '', 0.000000, 0.000000),
(416, '59', ' مجدى عبد العزيز محمد سيف ', ' اللواء مجدى سيف ', '', '', '', '', 0.000000, 0.000000),
(417, '108', ' مجدى محمدعلى الامير ', ' مجدى الامير ', '', '', '', '', 0.000000, 0.000000),
(418, '218', ' مجدى ملك مكسيموس عبد الملك ', ' مجدى ملك ', '', '', '', '', 0.000000, 0.000000),
(419, '204', ' محسن احمد عبد الحميد حسن ', ' محسن ابو سمنة ', '', '', '', '', 0.000000, 0.000000),
(420, '466', ' محمد ابو الطيب احمد فخرى احمد قنديل ', ' فتحى قنديل ', '', '', '', '', 0.000000, 0.000000),
(421, '343', ' محمد احمد احمد زايد ', ' محمد زايد ', '', '', '', '', 0.000000, 0.000000),
(422, '321', ' محمد احمد عبدالعزيز على ', ' محمد عبدالعزيز ', '', '', '', '', 0.000000, 0.000000),
(423, '534', ' محمد احمد محمد اسماعيل ', ' محمد اسماعيل ', '', '', '', '', 0.000000, 0.000000),
(424, '132', ' محمد احمد محمد يوسف فايد ', ' محمد فايد ', '', '', '', '', 0.000000, 0.000000),
(425, '468', ' محمد احمد مصطفى عبدالرحمن ', ' حمادة الجبلوى ', '', '', '', '', 0.000000, 0.000000),
(426, '97', ' محمد اسماعيل اسماعيل الشريف ', ' محمد الشريف ', '', '', '', '', 0.000000, 0.000000),
(427, '32', ' محمد اشرف محمود السيد سردينة ', ' اشرف سردينة ', '', '', '', '', 0.000000, 0.000000),
(428, '438', ' محمد الباشا عيد احمد محمود ', ' محمد عيد عبدالجواد ', '', '', '', '', 0.000000, 0.000000),
(429, '505', ' محمد الحمادى محمد الحصى ', ' محمد الحصى ', '', '', '', '', 0.000000, 0.000000),
(430, '113', ' محمد السعيد عوض سيد احمد ', ' محمد السعيد عوض ', '', '', '', '', 0.000000, 0.000000),
(431, '183', ' محمد السيد الحسينى قاسم ', ' محمد الحسينى ', '', '', '', '', 0.000000, 0.000000),
(432, '52', ' محمد السيد طلبة على سلم ', ' محمد طلبة ', '', '', '', '', 0.000000, 0.000000),
(433, '11', ' محمد السيد محمد سليمان ', ' محمد سليمان ', '', '', '', '', 0.000000, 0.000000),
(434, '69', ' محمد الطوخي عبده مصطفي ', ' محمد الطوخي القصبي ', '', '', '', '', 0.000000, 0.000000),
(435, '266', ' محمد بهجت احمد محمد احمد الصن ', ' د / بهجت الصن ', '', '', '', '', 0.000000, 0.000000),
(436, '295', ' محمد تيسير محمد مطر ', ' محمد تيسير مطر ', '', '', '', '', 0.000000, 0.000000),
(437, '202', ' محمد ثابت عبد المجيد عبد العليم ', ' محمد الجمال ', '', '', '', '', 0.000000, 0.000000),
(438, '42', ' محمد جبريل محمد حسين ', ' محمد جبريل ', '', '', '', '', 0.000000, 0.000000),
(439, '410', ' محمد جمال عبدالقادر عبد البصير ', ' محمد الجارحى ', '', '', '', '', 0.000000, 0.000000),
(440, '34', ' محمد حسين محمد الشوادفى ابراهيم الحمامى ', ' محمد حسين الحمامى  ', '', '', '', '', 0.000000, 0.000000),
(441, '145', ' محمد حمدى عبد الحليم على موسى ', '  محمد حمدى موسى  ', '', '', '', '', 0.000000, 0.000000),
(442, '232', ' محمد حمدى محمد دسوقى ', ' محمد حمدى دسوقى ', '', '', '', '', 0.000000, 0.000000),
(443, '473', ' محمد خليل ابو المجد احمد العمارى ', ' د/ محمد العمارى  ', '', '', '', '', 0.000000, 0.000000),
(444, '207', ' محمد رجب احمد عبد العظيم ', ' محمد رجب عبد العظيم ', '', '', '', '', 0.000000, 0.000000),
(445, '174', ' محمد رشاد على البرتقالى ', ' محمد ر شاد البرتقالى ', '', '', '', '', 0.000000, 0.000000),
(446, '18', ' محمد رضا عبد المحسن احمد البنا ', ' محمد رضا البنا  ', '', '', '', '', 0.000000, 0.000000),
(447, '124', ' محمد زكى ابراهيم السيد اسماعيل ', ' محمد زكى ', '', '', '', '', 0.000000, 0.000000),
(448, '140', ' محمد سعد بدراوى عوض ', ' محمد بدراوى ', '', '', '', '', 0.000000, 0.000000),
(449, '127', ' محمد سعد عبد الرؤوف الصمودى ', ' محمد الصمودى  ', '', '', '', '', 0.000000, 0.000000),
(450, '591', ' محمد سعد عوض الله احمد ', ' محمد سعد عوض الله احمد ', '', '', '', '', 0.000000, 0.000000),
(451, '15', ' محمد سعيد سليمان الكومى ', ' محمد الكومى ', '', '', '', '', 0.000000, 0.000000),
(452, '190', ' محمد سلطان على محمد ', ' محمد سلطان ', '', '', '', '', 0.000000, 0.000000),
(453, '210', ' محمد سيد احمد جنيدى ', ' د/ محمد جنيدى ', '', '', '', '', 0.000000, 0.000000),
(454, '208', ' محمد سيد كامل حسان ', ' رمضان ابو حسان ', '', '', '', '', 0.000000, 0.000000),
(455, '10', ' محمد شديد لبيب الحناوي ', ' محمد الحناوي ', '', '', '', '', 0.000000, 0.000000),
(456, '291', ' محمد صفى الدين محمد جوده سالم خربوش ', ' صفى الدين خربوش ', '', '', '', '', 0.000000, 0.000000),
(457, '390', ' محمد صلاح صالح ابو هميلة ', ' محمد ابو هميلة ', '', '', '', '', 0.000000, 0.000000),
(458, '259', ' محمد طايع سعد نصر ا لله عيد ', ' محمد طايع ', '', '', '', '', 0.000000, 0.000000),
(459, '206', ' محمد طه عبد ا لله محمود ', ' محمد طه الخولى ', '', '', '', '', 0.000000, 0.000000),
(460, '228', ' محمد عبد الحكيم ابو زيد رشدان ', ' صابر عبد الحكيم ', '', '', '', '', 0.000000, 0.000000),
(461, '122', ' محمد عبد الحميد محمد هاشم ', ' محمد هاشم ', '', '', '', '', 0.000000, 0.000000),
(462, '98', ' محمد عبد الرازق محمد السيد عوض قرقر ', ' وحيد قرقر ', '', '', '', '', 0.000000, 0.000000),
(463, '2', ' محمد عبد الرحمن راضي محمد ', ' محمد راضي ', '', '', '', '', 0.000000, 0.000000),
(464, '359', ' محمد عبد الرحيم سيد احمد المرشدى ', ' محمد المرشدى ', '', '', '', '', 0.000000, 0.000000),
(465, '169', ' محمد عبد السلام ناجى حجازى ', ' محمد حجازى ', '', '', '', '', 0.000000, 0.000000),
(466, '126', ' محمد عبد العليم احمد خليفة داود ', ' محمد عبد العليم داود ', '', '', '', '', 0.000000, 0.000000),
(467, '289', ' محمد عبد العليم محمد عبد العزيز سليم ', ' محمد سليم ', '', '', '', '', 0.000000, 0.000000),
(468, '546', ' محمد عبد الله عبد الله زين الدين ', ' محمد زين الدين ', '', '', '', '', 0.000000, 0.000000),
(469, '68', ' محمد عبد الواحد حسن مدينه ', ' محمد مدينه ', '', '', '', '', 0.000000, 0.000000),
(470, '550', ' محمد عبدالسلام عبدالوهاب الحوفى ', ' محمد الحوفى ', '', '', '', '', 0.000000, 0.000000),
(471, '426', ' محمد عزت محمد احمد القاضى ', ' محمد عزت القاضى ', '', '', '', '', 0.000000, 0.000000),
(472, '168', ' محمد عزت محمد عرفات ', ' محمد عزت محمد عرفات ', '', '', '', '', 0.000000, 0.000000),
(473, '320', ' محمد عطية ابراهيم الفيومى ', ' محمد الفيومى ', '', '', '', '', 0.000000, 0.000000),
(474, '185', ' محمد على عبد الحميد السيد ', ' محمد على عبد الحميد السيد ', '', '', '', '', 0.000000, 0.000000),
(475, '424', ' محمد على عبدالحميد عبدالجواد ', ' محمد الكيال ', '', '', '', '', 0.000000, 0.000000),
(476, '576', ' محمد عمر عمر الزير ', ' محمد عمر ', '', '', '', '', 0.000000, 0.000000),
(477, '524', ' محمد عوض السيد محمد ', ' سيد عوض ', '', '', '', '', 0.000000, 0.000000),
(478, '271', ' محمد فؤاد على عزت ', ' ايمن فؤاد ', '', '', '', '', 0.000000, 0.000000),
(479, '378', ' محمد فوزى محمود الرفاعى ', ' محمد فوزى الرفاعى ', '', '', '', '', 0.000000, 0.000000),
(480, '344', ' محمد كمال على مرعى ', ' محمد مرعى ', '', '', '', '', 0.000000, 0.000000),
(481, '284', ' محمد ماهر حامد محمد خليل ', ' محمد ماهر ', '', '', '', '', 0.000000, 0.000000),
(482, '579', ' محمد محمد زكى محمد الوحش ', ' محمد الوحش ', '', '', '', '', 0.000000, 0.000000),
(483, '277', ' محمد محمد عبد المقصود محمد ', ' محمد محمد عبد المقصود محمد ', '', '', '', '', 0.000000, 0.000000),
(484, '172', ' محمد محمد محمد ابو العينين ', ' محمد ابو العنين ', '', '', '', '', 0.000000, 0.000000),
(485, '199', ' محمد محمود احمد عبد القوى ', ' محمد محمود عبد القوى ', '', '', '', '', 0.000000, 0.000000),
(486, '487', ' محمد محمود احمد هاشم ', ' د / محمد ابو هاشم ', '', '', '', '', 0.000000, 0.000000),
(487, '245', ' محمد محمود لبيب على ', ' محمد لبيب ', '', '', '', '', 0.000000, 0.000000),
(488, '393', ' محمد مصطفى بكرى محمد ', ' مصطفي بكرى ', '', '', '', '', 0.000000, 0.000000),
(489, '227', ' محمد مصطفى محمود محمد كمال ', ' محمد مصطفى كمال ', '', '', '', '', 0.000000, 0.000000),
(490, '9', ' محمد مصطفى مصطفى السلاب ', ' محمد مصطفى السلاب ', '', '', '', '', 0.000000, 0.000000),
(491, '106', ' محمد نجيب خالد على محمد نور الدين ', ' محمد خالد نور الدين ', '', '', '', '', 0.000000, 0.000000),
(492, '220', ' محمد نشات محمد حسن ', ' محمد نشأت العمدة ', '', '', '', '', 0.000000, 0.000000),
(493, '490', ' محمد هانى درى عبد الغفار اباظة ', ' هانى اباظة ', '', '', '', '', 0.000000, 0.000000),
(494, '333', ' محمد وفيق محمد عزت مصطفى ابومصطفى ', ' وفيق عزت ', '', '', '', '', 0.000000, 0.000000),
(495, '549', ' محمد يسرى محمد عباده ', ' محمد عباده ', '', '', '', '', 0.000000, 0.000000),
(496, '109', ' محمود احمد العزب سيد احمد ', ' محمود العزب ', '', '', '', '', 0.000000, 0.000000),
(497, '299', ' محمود اسماعيل منصور اسماعيل بدر ', ' محمود بدر ', '', '', '', '', 0.000000, 0.000000),
(498, '545', ' محمود السيد محمد سعد ', ' محمود سعد ', '', '', '', '', 0.000000, 0.000000),
(499, '54', ' محمود حمدى احمد محمد ', ' د / محمود ابو الخير ', '', '', '', '', 0.000000, 0.000000),
(500, '41', ' محمود سامح عبد الحميد امين ', ' محمود قاسم ', '', '', '', '', 0.000000, 0.000000),
(501, '159', ' محمود عادل سعد جاد الله شعلان ', ' محمود عادل شعلان ', '', '', '', '', 0.000000, 0.000000),
(502, '93', ' محمود عباس محمد علي الصعيدي ', ' محمود الصعيدي ', '', '', '', '', 0.000000, 0.000000),
(503, '6', ' محمود عبد السميع حسن الشامى ', ' محمود الشامى ', '', '', '', '', 0.000000, 0.000000),
(504, '56', ' محمود عبدالعزيز عبدالجواد الضبع ', ' محمود الضبع ', '', '', '', '', 0.000000, 0.000000),
(505, '1', ' محمود عبده احمد حسين ', ' د / محمود حسين ', '', '', '', '', 0.000000, 0.000000),
(506, '53', ' محمود عصام احمد محمد موسى ', ' محمود عصام موسي ', '', '', '', '', 0.000000, 0.000000),
(507, '8', ' محمود محمد حمدى السيد مشعل ', ' محمود نجيب مشعل ', '', '', '', '', 0.000000, 0.000000);
INSERT INTO `parliament_members` (`PARLIAMENT_MEMBER_ID`, `MEMBERSHIP_NUMBER`, `PARLIAMENT_MEMBER_NAME`, `NICKNAME`, `MOBILE_NUMBER`, `GOVERNORATE`, `DISTRICT`, `PARTY`, `LONGITUDE`, `LATITUDE`) VALUES
(508, '151', ' محمود محمد رفعت عباس البرعى ', ' محمود البرعى ', '', '', '', '', 0.000000, 0.000000),
(509, '182', ' محمود هشام عبدالباقى احمد ', ' محمود هشام توشكى ', '', '', '', '', 0.000000, 0.000000),
(510, '317', ' مدحت محمد عطيه الكمار ', ' مدحت الكمار ', '', '', '', '', 0.000000, 0.000000),
(511, '313', 'مرثا محروس حنس واصف', 'مرثا محروس', '', '', '', '', 0.000000, 0.000000),
(512, '354', 'مرفت الكسان مطر اسعد', 'مرفت الكسان مطر اسعد', '', '', '', '', 0.000000, 0.000000),
(513, '412', ' مرفت عبدالعظيم ابراهيم خليفه ', ' مرفت عبدالعظيم ابراهيم خليفه ', '', '', '', '', 0.000000, 0.000000),
(514, '422', ' مرفت ميشيل نصيف حنين ', ' مرفت ميشيل نصيف ', '', '', '', '', 0.000000, 0.000000),
(515, '495', 'مروه رفعت محمد بيومى', 'مروه رفعت بيومى', '', '', '', '', 0.000000, 0.000000),
(516, '74', 'مروه محمد عبد الغنى محمد هاشم', 'مروه هاشم', '', '', '', '', 0.000000, 0.000000),
(517, '446', 'مريم عبدالملك القمص مينا عبدالملك', 'مريم عبدالملك القمص مينا عبدالملك', '', '', '', '', 0.000000, 0.000000),
(518, '436', 'مريم عزت عزيز جرجس', 'مريم عزت الكفورى', '', '', '', '', 0.000000, 0.000000),
(519, '231', 'مصطفى بدران مهنى مصطفى', 'مصطفى بدران', '', '', '', '', 0.000000, 0.000000),
(520, '223', ' مصطفى خالد فتح الباب احمد ', ' مصطفى خالد فتح الباب ', '', '', '', '', 0.000000, 0.000000),
(521, '141', 'مصطفى راغب على ابو زيد', 'د/ مصطفى ابو زيد', '', '', '', '', 0.000000, 0.000000),
(522, '249', ' مصطفى سيد محمد سالم ', ' مصطفى سالم ', '', '', '', '', 0.000000, 0.000000),
(523, '256', 'مصطفى محمود محمد مصطفى', 'مصطفى محمود محمد مصطفى', '', '', '', '', 0.000000, 0.000000),
(524, '467', 'معتز محمد محمود على', 'معتز محمد محمود على', '', '', '', '', 0.000000, 0.000000),
(525, '103', 'مكرم السيد المتولي رضوان', 'د/ مكرم رضوان', '', '', '', '', 0.000000, 0.000000),
(526, '435', 'منال سيد احمد نصر', 'منال نصر', '', '', '', '', 0.000000, 0.000000),
(527, '475', 'منال هلال ايوب جرجس', 'منال هلال', '', '', '', '', 0.000000, 0.000000),
(528, '415', 'منة الله سيد عبدالتواب عبدالحميد', 'منه الله عبد التواب', '', '', '', '', 0.000000, 0.000000),
(529, '592', ' منصف نجيب سليمان عبد السيد ', ' منصف نجيب سليمان عبد السيد ', '', '', '', '', 0.000000, 0.000000),
(530, '379', ' منى عبد العاطى احمد محمد عبد الكريم ', ' د / منى عبد العاطى ', '', '', '', '', 0.000000, 0.000000),
(531, '421', ' منى عبدالله عبدالغنى احمد ', ' منى عبدالله ', '', '', '', '', 0.000000, 0.000000),
(532, '543', ' منى محمد جمال الدين محمد عمر ', ' منى عمر ', '', '', '', '', 0.000000, 0.000000),
(533, '326', ' منيره عبدالحليم يوسف رزق ', ' منيره عبدالحليم يوسف رزق ', '', '', '', '', 0.000000, 0.000000),
(534, '434', ' مها رزق عبدالناصر الطرهونى ', ' مها عبد الناصر ', '', '', '', '', 0.000000, 0.000000),
(535, '341', ' مها شعبان حسان ابو سالم ', ' مها شعبان ', '', '', '', '', 0.000000, 0.000000),
(536, '501', ' مى اوسامه كمال السيد رشدى ', ' مى رشدي ', '', '', '', '', 0.000000, 0.000000),
(537, '311', ' مى كرم كامل ابراهيم جبر ', ' مى كرم جبر ', '', '', '', '', 0.000000, 0.000000),
(538, '80', ' مى محمد رشدى احمد الحسينى غيث ', ' مي رشدي غيث ', '', '', '', '', 0.000000, 0.000000),
(539, '461', ' مى محمود ابراهيم احمد ', ' مى بيومى مازن ', '', '', '', '', 0.000000, 0.000000),
(540, '310', ' ميرال جلال محمود فهمى الهريدى ', ' ميرال الهريدى ', '', '', '', '', 0.000000, 0.000000),
(541, '371', ' ميرفت عازر نصرالله عطاء لله ', ' ميرفت ', '', '', '', '', 0.000000, 0.000000),
(542, '178', ' نادر عبده صديق محمد ', ' نادر عبده صديق الخبيري ', '', '', '', '', 0.000000, 0.000000),
(543, '489', ' نادر مصطفى احمد صديق ', ' د/ نادر مصطفى ', '', '', '', '', 0.000000, 0.000000),
(544, '427', ' ناصر شعبان كامل محمود ', ' ناصر هديه ', '', '', '', '', 0.000000, 0.000000),
(545, '239', ' ناصر عثمان محمد عثمان ', ' ناصر عثمان ', '', '', '', '', 0.000000, 0.000000),
(546, '392', ' نافع عبدالهادى مرسى ابواحمد ', ' نافع عبد الهادى ', '', '', '', '', 0.000000, 0.000000),
(547, '460', ' نانسى نعيم مهنى بطرس ', ' نانسى بطرس ', '', '', '', '', 0.000000, 0.000000),
(548, '83', ' نبيل عبده ابراهيم سيد احمد عسكر ', ' نبيل عسكر ', '', '', '', '', 0.000000, 0.000000),
(549, '471', ' نجلاء باخوم رياض غبريال ', ' نجلاء باخوم رياض غبريال ', '', '', '', '', 0.000000, 0.000000),
(550, '445', ' نجلاء محمود احمد محمد ', ' نجلاء العسيلى ', '', '', '', '', 0.000000, 0.000000),
(551, '563', ' نجوى خلف محمد امام على ', ' نجوى خلف ', '', '', '', '', 0.000000, 0.000000),
(552, '582', ' ندى الفى ثابت بسالى ', ' ندى الفى ثابت بسالى ', '', '', '', '', 0.000000, 0.000000),
(553, '394', ' نرمين احمد فتحى عبدالمجيد بدراوى ', ' نرمين فتحى بدراوى ', '', '', '', '', 0.000000, 0.000000),
(554, '368', ' نسرين صلاح ابراهيم عمر ', ' نسرين صلاح عمر ', '', '', '', '', 0.000000, 0.000000),
(555, '248', ' نشات فؤاد عباس بخيت ', ' العمدة نشات ', '', '', '', '', 0.000000, 0.000000),
(556, '405', ' نشوى حامد عبدالحليم اسماعيل الشريف ', ' نشوى الشريف ', '', '', '', '', 0.000000, 0.000000),
(557, '186', ' نشوى حسن على عبد العال ديب ', ' نشوى الديب ', '', '', '', '', 0.000000, 0.000000),
(558, '447', ' نشوى محمد محمد رائف ', ' نشوى رائف ', '', '', '', '', 0.000000, 0.000000),
(559, '253', ' نور الدين اسعد صادق ابو ستيت ', ' نور ابو ستيت ', '', '', '', '', 0.000000, 0.000000),
(560, '304', ' نورا على عبدالسميع ', ' نورا على عبدالسميع ', '', '', '', '', 0.000000, 0.000000),
(561, '306', ' نى نتر اوزوريس القس مينا الغزاوى ', ' نى نتر اوزوريس الغزاوى ', '', '', '', '', 0.000000, 0.000000),
(562, '577', ' نيفين حمدي بدوي الطاهري ', ' نيفين الطاهري ', '', '', '', '', 0.000000, 0.000000),
(563, '480', ' نيفين حمدى محمد عبدالله ', ' نيفين حمدى محمد عبدالله ', '', '', '', '', 0.000000, 0.000000),
(564, '555', ' نيفين نبيل زكريا الكاتب ', ' د/ نيفين الكاتب ', '', '', '', '', 0.000000, 0.000000),
(565, '500', ' هاديه محمد حسنى السعيد محمد توفيق السعيد ', ' هادية حسنى السعيد ', '', '', '', '', 0.000000, 0.000000),
(566, '381', ' هالة فوزى ابراهيم ابو السعد ', ' هالة ابو السعد ', '', '', '', '', 0.000000, 0.000000),
(567, '430', ' هانم حسن ابو الوفا ابراهيم ', ' سلوى ابو الوفا ', '', '', '', '', 0.000000, 0.000000),
(568, '143', ' هانى مصطفى احمد خضر ', ' هانى خضر ', '', '', '', '', 0.000000, 0.000000),
(569, '540', ' هبه الله سامى جورج حبيب ', ' هبه سامى حبيب ', '', '', '', '', 0.000000, 0.000000),
(570, '382', ' هدى السيد موسى الطنبارى ', ' هدى الطنبارى ', '', '', '', '', 0.000000, 0.000000),
(571, '572', ' هدى عبدالستار كمال الدين عبد العزيز ', ' هدى عبدالستار كمال الدين عبد العزيز ', '', '', '', '', 0.000000, 0.000000),
(572, '188', ' هشام حسين محمد حسن ', ' هشام حسين محمد حسن ', '', '', '', '', 0.000000, 0.000000),
(573, '163', ' هشام سعيد فوزى الجاهل ', ' هشام الجاهل ', '', '', '', '', 0.000000, 0.000000),
(574, '360', ' هشام صلاح احمد الحصرى ', ' لواء / هشام الحصرى ', '', '', '', '', 0.000000, 0.000000),
(575, '297', ' هشام هلال عبدالمنعم ابراهيم ', ' هشام هلال عبدالمنعم ابراهيم ', '', '', '', '', 0.000000, 0.000000),
(576, '508', ' هناء احمد فاروق حسين محمد ', ' هناء فاروق ', '', '', '', '', 0.000000, 0.000000),
(577, '502', ' هناء انيس رزق الله سعد ', ' هناء انيس ', '', '', '', '', 0.000000, 0.000000),
(578, '335', ' هناء حمدى محمد حسين سرور ', ' هناء سرور ', '', '', '', '', 0.000000, 0.000000),
(579, '494', ' هند حازم طه حبيب ', ' هند حازم ', '', '', '', '', 0.000000, 0.000000),
(580, '399', ' هند محمد سامى محمد رشاد ', ' الاعلامية هند رشاد ', '', '', '', '', 0.000000, 0.000000),
(581, '499', ' هويده محمد السعيد غانم طعيمه ', ' هويده السعيدغانم ', '', '', '', '', 0.000000, 0.000000),
(582, '383', ' هيام محمد حمدى الطباخ ', ' هيام محمد الطباخ ', '', '', '', '', 0.000000, 0.000000),
(583, '17', ' وائل ابراهيم غريب على ', ' وائل الطحان ', '', '', '', '', 0.000000, 0.000000),
(584, '81', ' وجيه حسين اباظة وجية اباظة ', ' وجية اباظة ', '', '', '', '', 0.000000, 0.000000),
(585, '530', ' وجيه ظريف كامل اسكندر ', ' وجية اباظة ', '', '', '', '', 0.000000, 0.000000),
(586, '95', ' وحيد رمضان فوده محمد ', ' وحيد فوده ', '', '', '', '', 0.000000, 0.000000),
(587, '443', ' وسيم فخرى تاوضروس داود ', ' د/ وسيم فخرى ', '', '', '', '', 0.000000, 0.000000),
(588, '372', ' ولاء احمد سعد على التمامى ', ' ولاء احمد سعد على التمامى ', '', '', '', '', 0.000000, 0.000000),
(589, '369', ' ولاء عبدالفتاح احمد السيد نعمه الله ', ' ولاء عبدالفتاح ', '', '', '', '', 0.000000, 0.000000),
(590, '102', ' وليد فتحى السيد فرعون ', ' وليد فتحى السيد فرعون ', '', '', '', '', 0.000000, 0.000000),
(591, '439', ' ياسر عمر محمد عمر ', ' ياسر عمر شيبة ', '', '', '', '', 0.000000, 0.000000),
(592, '119', ' ياسر منير عبد الجواد عبد الخالق ', ' ياسر منير عبد الجواد عبد الخالق ', '', '', '', '', 0.000000, 0.000000),
(593, '251', ' ياسر نصر جلال عبد المولى ', ' ياسر الهوارى ', '', '', '', '', 0.000000, 0.000000),
(594, '413', ' ياسمين احمد حسن ابو طالب ', ' ياسمين ابو طالب ', '', '', '', '', 0.000000, 0.000000),
(595, '544', ' يحيى عيسوى عبد الفضيل عيسوى داود ', ' يحيى عيسوى داود ', '', '', '', '', 0.000000, 0.000000),
(596, '442', ' يحيى محمد احمد ابو زيد كدواني ', ' لواء/ يحيى كدواني ', '', '', '', '', 0.000000, 0.000000),
(597, '358', ' يسرى فهمى المغازى ابراهيم ', ' يسرى المغازى ', '', '', '', '', 0.000000, 0.000000),
(598, '408', ' يوسف احمد علي الصاوي ', ' يوسف الشاذلى ', '', '', '', '', 0.000000, 0.000000),
(599, '286', ' يوسف مصطفى محمد الحسينى ', ' يوسف الحسينى ', '', '', '', '', 0.000000, 0.000000),
(600, '125', ' يونس عبد الرازق عبد الرازق فرج ', ' يونس عبد الرازق فرج ', '', '', '', '', 0.000000, 0.000000),
(601, '236', ' يونس يونس احمد عمر ', ' يونس الجاحر ', '', '', '', '', 0.000000, 0.000000);

-- --------------------------------------------------------

--
-- Table structure for table `processing`
--

CREATE TABLE `processing` (
  `P_LETTER_ID` int(11) NOT NULL,
  `O_LETTER_ID` int(11) NOT NULL,
  `M_LETTER_ID` int(11) NOT NULL,
  `INPUTS_ID` int(11) DEFAULT NULL,
  `OUTPUTS_ID` int(11) DEFAULT NULL,
  `EMPLOYEE_ID` int(11) NOT NULL,
  `CURRENT_FOLLOWUP_STATUS` varchar(100) DEFAULT NULL,
  `CURRENT_FOLLOWUP_STATUS_DATE` date DEFAULT NULL,
  `FINAL_REPLY_SUMMARY` text DEFAULT NULL,
  `FINAL_REPLY_DATE` date DEFAULT NULL,
  `RESPONSE_LEVEL_ID` int(11) DEFAULT NULL,
  `CUREENT_CLOSING_TOPICS_STATUS_ID` int(11) DEFAULT NULL,
  `OUTCOME_DATE` date DEFAULT NULL,
  `TOTAL_FOLLOWUP_PERIOD` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `processing`
--

INSERT INTO `processing` (`P_LETTER_ID`, `O_LETTER_ID`, `M_LETTER_ID`, `INPUTS_ID`, `OUTPUTS_ID`, `EMPLOYEE_ID`, `CURRENT_FOLLOWUP_STATUS`, `CURRENT_FOLLOWUP_STATUS_DATE`, `FINAL_REPLY_SUMMARY`, `FINAL_REPLY_DATE`, `RESPONSE_LEVEL_ID`, `CUREENT_CLOSING_TOPICS_STATUS_ID`, `OUTCOME_DATE`, `TOTAL_FOLLOWUP_PERIOD`) VALUES
(101, 101, 1, 101, NULL, 31, 'تحت المتابعة مع العضو المتفرغ لشئون شركات التوزيع\r\n', NULL, 'تم توصيل التيار', '2025-06-22', 2, 3, NULL, 500),
(201, 201, 201, NULL, 201, 31, NULL, NULL, 'تم توصيل التيار', '2025-05-22', 2, NULL, '2025-07-06', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `processing_followup_procedure`
--

CREATE TABLE `processing_followup_procedure` (
  `INPUTS_ID` int(11) NOT NULL,
  `PROCEDURE_ORDER` tinyint(4) NOT NULL,
  `FOLLOWUP_PROCEDURE_ID` int(11) NOT NULL,
  `FOLLOWUP_PROCEDURE_DATE` datetime NOT NULL,
  `FOLLOWUP_PROCEDURE_NOTE` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `processing_followup_procedure`
--

INSERT INTO `processing_followup_procedure` (`INPUTS_ID`, `PROCEDURE_ORDER`, `FOLLOWUP_PROCEDURE_ID`, `FOLLOWUP_PROCEDURE_DATE`, `FOLLOWUP_PROCEDURE_NOTE`) VALUES
(101, 1, 1, '2025-01-01 09:38:07', 'تم المتابعة الاولية'),
(101, 2, 2, '2025-02-01 09:38:34', 'تم المتابعة الثانية'),
(101, 3, 3, '2025-03-01 09:38:50', 'تمت المتابعة الثالثة'),
(101, 4, 4, '2025-04-01 09:39:01', 'تمت المتابعة الرابعة'),
(101, 5, 5, '2025-05-01 09:39:12', 'تمت المتابعة الخامسة'),
(101, 6, 6, '2025-06-01 09:39:24', 'تم تصعيد الموضوع');

-- --------------------------------------------------------

--
-- Table structure for table `processing_followup_status`
--

CREATE TABLE `processing_followup_status` (
  `INPUTS_ID` int(11) NOT NULL,
  `FOLLOWUP_STATUS_ORDER` int(11) NOT NULL,
  `FOLLOWUP_STATUS_ID` int(11) NOT NULL,
  `FOLLOWUP_STATUS_DATE` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `processing_followup_status`
--

INSERT INTO `processing_followup_status` (`INPUTS_ID`, `FOLLOWUP_STATUS_ORDER`, `FOLLOWUP_STATUS_ID`, `FOLLOWUP_STATUS_DATE`) VALUES
(101, 1, 9, '2025-01-01 09:41:02'),
(101, 2, 23, '2025-05-01 09:41:25'),
(101, 3, 34, '2025-06-01 09:41:47');

-- --------------------------------------------------------

--
-- Table structure for table `response_level`
--

CREATE TABLE `response_level` (
  `RESPONSE_LEVEL_ID` int(11) NOT NULL,
  `RESPONSE_LEVEL` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `response_level`
--

INSERT INTO `response_level` (`RESPONSE_LEVEL_ID`, `RESPONSE_LEVEL`) VALUES
(1, 'رد إيجابي'),
(3, 'رد سلبي'),
(2, 'رد محايد');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `ROLE_ID` int(11) NOT NULL,
  `ROLE_NAME` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`ROLE_ID`, `ROLE_NAME`) VALUES
(1, 'Secretary'),
(2, 'Managers'),
(3, 'Department_managers'),
(4, 'Employee');

-- --------------------------------------------------------

--
-- Table structure for table `role_confirmation_permissions`
--

CREATE TABLE `role_confirmation_permissions` (
  `ROLE_ID` int(11) NOT NULL,
  `CONFIRMATION_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `role_confirmation_permissions`
--

INSERT INTO `role_confirmation_permissions` (`ROLE_ID`, `CONFIRMATION_ID`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(4, 5);

-- --------------------------------------------------------

--
-- Table structure for table `secretary`
--

CREATE TABLE `secretary` (
  `ENTRY_ID` int(11) NOT NULL,
  `USER_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `secretary`
--

INSERT INTO `secretary` (`ENTRY_ID`, `USER_ID`) VALUES
(1, 1),
(2, 2),
(3, 3);

-- --------------------------------------------------------

--
-- Table structure for table `sector`
--

CREATE TABLE `sector` (
  `SECTOR_ID` int(11) NOT NULL,
  `SECTOR_NAME` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sector`
--

INSERT INTO `sector` (`SECTOR_ID`, `SECTOR_NAME`) VALUES
(1, 'قطاع المتابعة والاتصال السياسي');

-- --------------------------------------------------------

--
-- Table structure for table `senate_members`
--

CREATE TABLE `senate_members` (
  `SENATE_MEMBER_ID` int(11) NOT NULL,
  `MEMBERSHIP_NUMBER` varchar(10) DEFAULT NULL,
  `SENATE_MEMBER_NAME` varchar(100) NOT NULL,
  `NICKNAME` varchar(100) DEFAULT NULL,
  `MOBILE_NUMBER` varchar(11) DEFAULT NULL,
  `GOVERNORATE` varchar(50) DEFAULT NULL,
  `DISTRICT` varchar(50) DEFAULT NULL,
  `PARTY` varchar(50) DEFAULT NULL,
  `LONGITUDE` decimal(10,6) DEFAULT NULL,
  `LATITUDE` decimal(10,6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `senate_members`
--

INSERT INTO `senate_members` (`SENATE_MEMBER_ID`, `MEMBERSHIP_NUMBER`, `SENATE_MEMBER_NAME`, `NICKNAME`, `MOBILE_NUMBER`, `GOVERNORATE`, `DISTRICT`, `PARTY`, `LONGITUDE`, `LATITUDE`) VALUES
(0, 'MEMBERSHIP', 'SENATE_MEMBER_NAME', 'NICKNAME', 'MOBILE_NUMB', 'GOVERNORATE', 'DISTRICT', 'PARTY', 0.000000, 0.000000),
(1, '1001', ' أمين عام مجلس الشيوخ', ' أمين عام مجلس الشيوخ', '', '', '', '', 0.000000, 0.000000),
(2, '1002', 'السيد المستشار وزير شئون المجالس النيابية', 'السيد المستشار وزير شئون المجالس النيابية', '', '', '', '', 0.000000, 0.000000),
(3, '1003', 'رئيس مجلس الشيوخ', 'رئيس مجلس الشيوخ', '', '', '', '', 0.000000, 0.000000),
(4, '1004', 'قطاع الاتصال السياسي بمجلس الشيوخ', 'قطاع الاتصال السياسي بمجلس الشيوخ', '', '', '', '', 0.000000, 0.000000),
(5, '1005', 'مجموعة من أعضاء مجلس الشيوخ', 'مجموعة من أعضاء مجلس الشيوخ', '', '', '', '', 0.000000, 0.000000),
(6, '1006', 'وكيل مجلس الشيوخ', 'وكيل مجلس الشيوخ', '', '', '', '', 0.000000, 0.000000),
(7, '1007', 'وكيل أول مجلس الشيوخ', 'وكيل أول مجلس الشيوخ', '', '', '', '', 0.000000, 0.000000),
(8, '1008', 'مستشار وزير شئون المجالس النيابية', 'مستشار وزير شئون المجالس النيابية', '', '', '', '', 0.000000, 0.000000),
(9, '235', ' أبوالفتوح محمد على عبدالسميع ', ' أبوالفتوح محمد على عبدالسميع ', '', '', '', '', 0.000000, 0.000000),
(10, '230', ' أحمد صلاح الدين محمد أبوالخير ', ' أحمد صلاح الدين محمد أبوالخير ', '', '', '', '', 0.000000, 0.000000),
(11, '278', ' أحمد عبدالعزيز محمد عبدالعزيز ', ' أحمد عبدالعزيز محمد عبدالعزيز ', '', '', '', '', 0.000000, 0.000000),
(12, '295', ' أحمد عبدالله زايد حجاب ', ' أحمد عبدالله زايد حجاب ', '', '', '', '', 0.000000, 0.000000),
(13, '283', ' أحمد عبدالمنعم محمد عماد الدين الجندى ', ' أحمد عبدالمنعم محمد عماد الدين الجندى ', '', '', '', '', 0.000000, 0.000000),
(14, '237', ' أحمد على البدرى على ابراهيم المصرى ', ' أحمد على البدرى على ابراهيم المصرى ', '', '', '', '', 0.000000, 0.000000),
(15, '261', ' أحمد محمد السعيد قناوى ', ' أحمد محمد السعيد قناوى ', '', '', '', '', 0.000000, 0.000000),
(16, '221', ' أسامة أحمد أحمد الجندى ', ' أسامة أحمد أحمد الجندى ', '', '', '', '', 0.000000, 0.000000),
(17, '287', ' أشرف ثابت سعد الدين السيد ', ' أشرف ثابت سعد الدين السيد ', '', '', '', '', 0.000000, 0.000000),
(18, '258', ' أكمل سامى نجاتى خطاب ', ' أكمل سامى نجاتى خطاب ', '', '', '', '', 0.000000, 0.000000),
(19, '231', ' أيمن عبدالمحسن محمد عبدالمحسن ', ' أيمن عبدالمحسن محمد عبدالمحسن ', '', '', '', '', 0.000000, 0.000000),
(20, '274', ' ابراهيم السيد ابراهيم يوسف ابوكيله ', ' ابراهيم السيد ابراهيم يوسف ابوكيله ', '', '', '', '', 0.000000, 0.000000),
(21, '288', ' ابراهيم حسن حجازى حسن ', ' ابراهيم حسن حجازى حسن ', '', '', '', '', 0.000000, 0.000000),
(22, '190', ' ابراهيم محمد ابراهيم شحاتة ', ' ابراهيم شحاتة ', '', '', '', '', 0.000000, 0.000000),
(23, '64', ' ابوالنجا محمود عثمان المحرزى ', ' ابوالنجا المحرزى ', '', '', '', '', 0.000000, 0.000000),
(24, '16', ' ابوسريع ابوسريع امام عفيفى ', ' ابوسريع امام ', '', '', '', '', 0.000000, 0.000000),
(25, '39', ' احمد احسان مصطفى دياب ', ' احمد دياب ', '', '', '', '', 0.000000, 0.000000),
(26, '78', ' احمد انور محمد شاهين ', ' احمد شاهين ', '', '', '', '', 0.000000, 0.000000),
(27, '162', ' احمد جلال ابوالدهب ', ' احمد ابوالدهب ', '', '', '', '', 0.000000, 0.000000),
(28, '2', ' احمد حسين فايق صبور ', ' احمد صبور ', '', '', '', '', 0.000000, 0.000000),
(29, '147', ' احمد حمدى ابوهشيمة عبدالعزيز ', ' احمد ابوهشيمة ', '', '', '', '', 0.000000, 0.000000),
(30, '8', ' احمد سمير سيد زكريا ', ' احمد سمير زكريا ', '', '', '', '', 0.000000, 0.000000),
(31, '174', ' احمد شعبان حسين السيد ', ' احمد شعبان ', '', '', '', '', 0.000000, 0.000000),
(32, '198', ' احمد صبيح محمد خشانه ', ' احمد خشانه ', '', '', '', '', 0.000000, 0.000000),
(33, '75', ' احمد صلاح فريد الطاروطى ', ' احمد صلاح الطاروطى ', '', '', '', '', 0.000000, 0.000000),
(34, '189', ' احمد عبدالجواد محمد محمد ', ' احمد عبدالجواد ', '', '', '', '', 0.000000, 0.000000),
(35, '80', ' احمد عبدالشافى محمد البلشى ', ' احمد البلشى ', '', '', '', '', 0.000000, 0.000000),
(36, '166', ' احمد عبدالماجد محمد محمد ', ' احمد عبدالماجد الاحمر ', '', '', '', '', 0.000000, 0.000000),
(37, '27', ' احمد على محمد حماد ', ' احمد حماد ', '', '', '', '', 0.000000, 0.000000),
(38, '62', ' احمد فوزى محمود احمد ', ' احمد فوزى عبدالكريم الحميلى ', '', '', '', '', 0.000000, 0.000000),
(39, '47', ' احمد محسن مبارك سليم ', ' احمد محيسن ', '', '', '', '', 0.000000, 0.000000),
(40, '31', ' احمد محمد احمد الشعرواى ', ' احمد الشعرواى ', '', '', '', '', 0.000000, 0.000000),
(41, '137', ' احمد محمد شرانى عيد ', ' احمد الشرانى ', '', '', '', '', 0.000000, 0.000000),
(42, '96', ' احمد محمد عبدالرحمن قرقوره ', ' احمد قرقوره ', '', '', '', '', 0.000000, 0.000000),
(43, '187', ' احمد محمد محمود على الخطيب ', ' احمد الخطيب ', '', '', '', '', 0.000000, 0.000000),
(44, '37', ' احمد يسرى السيد عبدالعال قطب ', ' احمد قطب ', '', '', '', '', 0.000000, 0.000000),
(45, '226', ' اسامة كامل منتصر ', ' اسامة كامل منتصر ', '', '', '', '', 0.000000, 0.000000),
(46, '24', ' اسامه فهيم ابراهيم منصور ', ' اسامه فهيم ', '', '', '', '', 0.000000, 0.000000),
(47, '165', ' اسامه محمد نورالدين حافظ الهوارى ', ' اسامه الهوارى ', '', '', '', '', 0.000000, 0.000000),
(48, '53', ' اشرف حسين عشيرى محمد ', ' اشرف عشيرى ', '', '', '', '', 0.000000, 0.000000),
(49, '33', ' اشرف ممدوح عبدالونيس شعبان ', ' اشرف عبدالونيس ', '', '', '', '', 0.000000, 0.000000),
(50, '105', ' اكمل الله فاروق محمد احمد عبدالعال ', ' اكمل فاروق ', '', '', '', '', 0.000000, 0.000000),
(51, '284', ' السعدى عبدالحميد محمد عماد الدين الجندى ', ' السعدى عبدالحميد محمد عماد الدين الجندى ', '', '', '', '', 0.000000, 0.000000),
(52, '89', ' السيد ابراهيم محمد عوض الله ', ' السيد جمعه ', '', '', '', '', 0.000000, 0.000000),
(53, '99', ' السيد سيد احمد القفاص ', ' السيد القفاص ', '', '', '', '', 0.000000, 0.000000),
(54, '243', ' السيد عبدالعال مصطفى كامل عبدالمجيد ', ' السيد عبدالعال مصطفى كامل عبدالمجيد ', '', '', '', '', 0.000000, 0.000000),
(55, '143', ' امل محمد رمزى محمد منير خليل ', ' امل رمزى ', '', '', '', '', 0.000000, 0.000000),
(56, '98', ' امين جابر محمود الصيرفى ', ' امين الصيرفى ', '', '', '', '', 0.000000, 0.000000),
(57, '132', ' ايرينى ثابت جورج شرقاوى ', ' ايرينى ثابت ', '', '', '', '', 0.000000, 0.000000),
(58, '188', ' ايمن محمد حامد شريف ', ' ايمن حامد ', '', '', '', '', 0.000000, 0.000000),
(59, '265', ' ايهاب زكريا عطالله عبدالمسيح ', ' ايهاب زكريا عطالله عبدالمسيح ', '', '', '', '', 0.000000, 0.000000),
(60, '173', ' ايهاب محمد محمود ابوكليله ', ' ايهاب ابوكليله ', '', '', '', '', 0.000000, 0.000000),
(61, '106', ' ايهاب وهبه لبيب وهبه ', ' ايهاب وهبه ', '', '', '', '', 0.000000, 0.000000),
(62, '28', ' ايهاب يوسف فؤاد الهرميل ', ' ايهاب الهرميل ', '', '', '', '', 0.000000, 0.000000),
(63, '256', ' باسم محمد زكريا عدلى الخواص ', ' باسم محمد زكريا عدلى الخواص ', '', '', '', '', 0.000000, 0.000000),
(64, '175', ' باهر محمد امين غازى ', ' باهر محمد امين غازى ', '', '', '', '', 0.000000, 0.000000),
(65, '249', ' بهاء الدين بدر عبدالرحيم حسن أبوشقة ', ' بهاء الدين بدر عبدالرحيم حسن أبوشقة ', '', '', '', '', 0.000000, 0.000000),
(66, '244', ' تيسير محمد رزق مطر ', ' تيسير محمد رزق مطر ', '', '', '', '', 0.000000, 0.000000),
(67, '21', ' ثروت فتح الباب ابوالفتوح محمد العجمى ', ' ثروت فتح الباب ', '', '', '', '', 0.000000, 0.000000),
(68, '223', ' جلال محمود فهمى الهريدى ', ' جلال محمود فهمى الهريدى ', '', '', '', '', 0.000000, 0.000000),
(69, '3', ' جمال ابوالفتوح محمد محمد ', ' جمال عبدالظاهر ', '', '', '', '', 0.000000, 0.000000),
(70, '234', ' جمال عبدالحليم عبدالوهاب مصطفى ', ' جمال عبدالحليم عبدالوهاب مصطفى ', '', '', '', '', 0.000000, 0.000000),
(71, '18', ' جمال عبدالظاهر محمد اسماعيل ', ' جمال عبدالظاهر ', '', '', '', '', 0.000000, 0.000000),
(72, '268', ' جميل حليم حبيب ميخائيل ', ' جميل حليم حبيب ميخائيل ', '', '', '', '', 0.000000, 0.000000),
(73, '199', ' جيفارا محمد احمد الجافى ', ' جيفارا محمد الجافى ', '', '', '', '', 0.000000, 0.000000),
(74, '229', ' حاتم حشمت فرج الدسوقى ', ' حاتم حشمت فرج الدسوقى ', '', '', '', '', 0.000000, 0.000000),
(75, '45', ' حاتم علوى السيد ادريس عبدالعال المليجى ', ' حاتم المليجى ', '', '', '', '', 0.000000, 0.000000),
(76, '130', ' حازم سيد عباس محمد الجندى ', ' حسام الجندى ', '', '', '', '', 0.000000, 0.000000),
(77, '240', ' حازم محمد سليمان محمد عمر ', ' حازم محمد سليمان محمد عمر ', '', '', '', '', 0.000000, 0.000000),
(78, '276', ' حافظ فؤاد حافظ أبوشوشة ', ' حافظ فؤاد حافظ أبوشوشة ', '', '', '', '', 0.000000, 0.000000),
(79, '128', ' حسام ابراهيم الدسوقى محمد الخولى ', ' حسام الخولى ', '', '', '', '', 0.000000, 0.000000),
(80, '152', ' حسانين احمد توفيق ', ' حسانين توفيق ', '', '', '', '', 0.000000, 0.000000),
(81, '32', ' حسن قنديل على البحيرى ', ' حسن البحيرى ', '', '', '', '', 0.000000, 0.000000),
(82, '118', ' حسين عبدالله عبدالعال خضير ', ' حسين خضير ', '', '', '', '', 0.000000, 0.000000),
(83, '169', ' حسين عبدالمجيد محمد عثمان ', ' حسين عبدالمجيد خليفه ', '', '', '', '', 0.000000, 0.000000),
(84, '196', ' حماد موسى حماد موسى ', ' حماد موسى ', '', '', '', '', 0.000000, 0.000000),
(85, '107', ' حنا جريس قلدس توماس ', ' حنا جريس ', '', '', '', '', 0.000000, 0.000000),
(86, '149', ' حنان عبد الحميد عبدالحفيظ ابراهيم ', ' حنان سليمان ', '', '', '', '', 0.000000, 0.000000),
(87, '203', ' حنان عبدالمنعم ابوالعزم على ابوالعزم ', ' خنان ', '', '', '', '', 0.000000, 0.000000),
(88, '202', ' حياة محمد عبدالرازق خطاب ', ' حياة ', '', '', '', '', 0.000000, 0.000000),
(89, '163', ' خالد ابوالوفا محمد محمد ', ' خالد ابوالوفا ', '', '', '', '', 0.000000, 0.000000),
(90, '239', ' خالد اسماعيل محمد فوزى اسماعيل ', ' خالد اسماعيل محمد فوزى اسماعيل ', '', '', '', '', 0.000000, 0.000000),
(91, '257', ' خالد عبداللطيف محمد مصطفى عيش ', ' خالد عبداللطيف محمد مصطفى عيش ', '', '', '', '', 0.000000, 0.000000),
(92, '186', ' خالد محمد سعيد حسن شحاته ', ' خالد سعيد ', '', '', '', '', 0.000000, 0.000000),
(93, '250', ' خالد محمدعبدالمنعم قنديل ', ' خالد محمدعبدالمنعم قنديل ', '', '', '', '', 0.000000, 0.000000),
(94, '279', ' خالد مصطفى أحمد سيد ', ' خالد مصطفى أحمد سيد ', '', '', '', '', 0.000000, 0.000000),
(95, '7', ' خالد مصطفى عبدالوهاب عبدالرحيم ', ' خالد مصطفى عبدالوهاب ', '', '', '', '', 0.000000, 0.000000),
(96, '210', ' خضرة سالم عبدالحميد سالم ', ' خضرة سالم عبدالحميد سالم ', '', '', '', '', 0.000000, 0.000000),
(97, '177', ' دينا محمد نبيل محمد هلالى ', ' دينا هلالى ', '', '', '', '', 0.000000, 0.000000),
(98, '208', ' راجيه سعد عبدالحميد محمد ', ' راجيه سعد عبدالحميد محمد ', '', '', '', '', 0.000000, 0.000000),
(99, '9', ' رافت كمال زكى سوس ', ' رافت العمده ', '', '', '', '', 0.000000, 0.000000),
(100, '273', ' رامى جلال عبدالقادر محمود ', ' رامى جلال عبدالقادر محمود ', '', '', '', '', 0.000000, 0.000000),
(101, '220', ' راندا محمد أحمد مصطفى ', ' راندا مصطفى ', '', '', '', '', 0.000000, 0.000000),
(102, '100', ' رزق علوانى عبدالحميد علوانى ', ' رزق علوانى ', '', '', '', '', 0.000000, 0.000000),
(103, '154', ' رشا احمد مهدى على ', ' رشا مهدى ', '', '', '', '', 0.000000, 0.000000),
(104, '164', ' رشا اسحاق فهيم نصير ', ' رشا اسحاق ', '', '', '', '', 0.000000, 0.000000),
(105, '219', ' رشا وسيم عبدالرحمن قلج ', ' رشا وسيم عبدالرحمن قلج ', '', '', '', '', 0.000000, 0.000000),
(106, '22', ' رضا محمد الحسينى الشافعى ', ' رضا الشافعى ', '', '', '', '', 0.000000, 0.000000),
(107, '82', ' رمضان امام على غنيم ', ' رمضان امام ', '', '', '', '', 0.000000, 0.000000),
(108, '281', ' رمضان سليمان موسى مرزوقة ', ' رمضان سليمان موسى مرزوقة ', '', '', '', '', 0.000000, 0.000000),
(109, '294', ' رياض اسماعيل مصطفى رياض محمد ', ' رياض اسماعيل مصطفى رياض محمد ', '', '', '', '', 0.000000, 0.000000),
(110, '117', ' ريهام مجدى محمد عفيفى ', ' ريهام عفيفى ', '', '', '', '', 0.000000, 0.000000),
(111, '49', ' زين العابدين احمد محمد ', ' زين الاطناوى ', '', '', '', '', 0.000000, 0.000000),
(112, '84', ' سالم شتيوى سالمان غنيم ', ' سالم العكش ', '', '', '', '', 0.000000, 0.000000),
(113, '126', ' سامح محمد انور عصمت السادات ', ' سامح السادات ', '', '', '', '', 0.000000, 0.000000),
(114, '86', ' سامح محمد صلاح الدين محمد ابراهيم الشيمى ', ' سامح محمد الشيمى ', '', '', '', '', 0.000000, 0.000000),
(115, '252', ' سامح محمد معروف عبدالله عاشور ', ' سامح محمد معروف عبدالله عاشور ', '', '', '', '', 0.000000, 0.000000),
(116, '127', ' ساميه انسى حبيب فهمى ', ' ساميه انسى حبيب فهمى ', '', '', '', '', 0.000000, 0.000000),
(117, '87', ' سعد عبدالمولى سعد عبدالرازق ', ' سعد الفقى ', '', '', '', '', 0.000000, 0.000000),
(118, '183', ' سعيد اسماعيل ضيف الله حسين ', ' سعيد ضيف الله ', '', '', '', '', 0.000000, 0.000000),
(119, '135', ' سلوى ابراهيم على الحداد ', ' سلوى الحداد ', '', '', '', '', 0.000000, 0.000000),
(120, '246', ' سليمان سليمان موسى ابراهيم الزملوط ', ' سليمان سليمان موسى ابراهيم الزملوط ', '', '', '', '', 0.000000, 0.000000),
(121, '215', ' سماء سليمان السيد أحمد ', ' سماء سليمان السيد أحمد ', '', '', '', '', 0.000000, 0.000000),
(122, '181', ' سمير السيد احمد قاسم ', ' سمير قاسم ', '', '', '', '', 0.000000, 0.000000),
(123, '12', ' سمير محمد البيومى احمد رمضان ', ' سمير البيومى ', '', '', '', '', 0.000000, 0.000000),
(124, '211', ' سميره عبدالعزيز عوض محمد ', ' سميره عبدالعزيز عوض محمد ', '', '', '', '', 0.000000, 0.000000),
(125, '217', ' سها سعيد عبدالمعم ابراهيم ', ' سها سعيد عبدالمعم ابراهيم ', '', '', '', '', 0.000000, 0.000000),
(126, '201', ' سهير أديب مجلع غطاس ', ' سهير اديب ', '', '', '', '', 0.000000, 0.000000),
(127, '142', ' سهير عبدالسلام حفنى عبدالسلام ', ' سهير عبدالسلام ', '', '', '', '', 0.000000, 0.000000),
(128, '11', ' سيد عبدالحميد سالم حجازى ', ' سيد حجازى ', '', '', '', '', 0.000000, 0.000000),
(129, '83', ' سيد عبده حامد الشافعى ', ' سيد عبده حامد الشافعى ', '', '', '', '', 0.000000, 0.000000),
(130, '286', ' شريف فرج خضرى محمد الجابرى ', ' شريف فرج خضرى محمد الجابرى ', '', '', '', '', 0.000000, 0.000000),
(131, '185', ' صالح سلطان حسن سلطان ', ' صالح سلطان ', '', '', '', '', 0.000000, 0.000000),
(132, '113', ' صلاح محمد فتح الله السعودى ', ' صلاح السعودى ', '', '', '', '', 0.000000, 0.000000),
(133, '17', ' طارق احمد محمد عبدالهادى ', ' طارق عبدالهادى ', '', '', '', '', 0.000000, 0.000000),
(134, '122', ' طارق السيد عبدالعزيز اسماعيل ', ' طارق عبدالعزيز ', '', '', '', '', 0.000000, 0.000000),
(135, '51', ' طارق حسن محمد مصطفى ', ' طارق حسن ', '', '', '', '', 0.000000, 0.000000),
(136, '254', ' طارق على محمد سعدة ', ' طارق على محمد سعدة ', '', '', '', '', 0.000000, 0.000000),
(137, '227', ' طارق فاروق محمود نصير ', ' طارق فاروق محمود نصير ', '', '', '', '', 0.000000, 0.000000),
(138, '139', ' طارق مصطفى حسانين عبدالله ', ' طارق تهامى ', '', '', '', '', 0.000000, 0.000000),
(139, '209', ' عائشة عبدالغنى محمد هاشم ', ' عائشة عبدالغنى محمد هاشم ', '', '', '', '', 0.000000, 0.000000),
(140, '97', ' عادل حسن ابوالفتح الطنيخى ', ' علاء الطنيخى ', '', '', '', '', 0.000000, 0.000000),
(141, '35', ' عادل عبدالفتاح مامون ناصر ', ' عادل ناصر ', '', '', '', '', 0.000000, 0.000000),
(142, '57', ' عادل محمد حجازى احمد ', ' ناجى حجازى ', '', '', '', '', 0.000000, 0.000000),
(143, '112', ' عاطف حسن احمد يوسف ', ' عاطف النمكى ', '', '', '', '', 0.000000, 0.000000),
(144, '81', ' عاطف محمد محمد علم الدين ', ' عاطف علم الدين ', '', '', '', '', 0.000000, 0.000000),
(145, '111', ' عايده نصيف ايوب عوض الله ', ' عايده نصيف ', '', '', '', '', 0.000000, 0.000000),
(146, '245', ' عبدالحكيم أحمد عصمت السادات ', ' عبدالحكيم أحمد عصمت السادات ', '', '', '', '', 0.000000, 0.000000),
(147, '61', ' عبدالحكيم حسانى احمد محمد ', ' عبدالحكيم العش ', '', '', '', '', 0.000000, 0.000000),
(148, '1', ' عبدالحى الرفاعى محمد عبيد ', ' عبدالحى عبيد ', '', '', '', '', 0.000000, 0.000000),
(149, '131', ' عبدالخالق محمد محمد عياد ', ' صفوت عياد ', '', '', '', '', 0.000000, 0.000000),
(150, '170', ' عبدالرحيم كمال طه محمد ', ' عبدالرحيم حمام ', '', '', '', '', 0.000000, 0.000000),
(151, '119', ' عبدالسلام عبدالسلام مصطفى الجبلى ', ' عبدالسلام الجبلى ', '', '', '', '', 0.000000, 0.000000),
(152, '133', ' عبدالسميع عبدالقادر يوسف احمد ', ' عبدالسميع يوسف ', '', '', '', '', 0.000000, 0.000000),
(153, '248', ' عبدالعزيز عبدالعزيز محمد النحاس ', ' عبدالعزيز عبدالعزيز محمد النحاس ', '', '', '', '', 0.000000, 0.000000),
(154, '66', ' عبدالفتاح حسن احمد دنقل ', ' العمده عبدالفتاح دنقل ', '', '', '', '', 0.000000, 0.000000),
(155, '144', ' عبدالقادر ابراهيم عبدالقادر عبدالبصير ', ' عبدالقادر الجارحى ', '', '', '', '', 0.000000, 0.000000),
(156, '291', ' عبدالله أمين محمود عصر ', ' عبدالله أمين محمود عصر ', '', '', '', '', 0.000000, 0.000000),
(157, '72', ' عبدالمجيد عبدالعاطى عبدالمجيد الاشقر ', ' عبوده الاشقر ', '', '', '', '', 0.000000, 0.000000),
(158, '296', ' عبدالمنعم سعيد على عبدالعال ', ' عبدالمنعم سعيد على عبدالعال ', '', '', '', '', 0.000000, 0.000000),
(159, '228', ' عبدالمنعم عبدالحميد السيد امام ', ' عبدالمنعم عبدالحميد السيد امام ', '', '', '', '', 0.000000, 0.000000),
(160, '150', ' عبدالوهاب عبدالرزاق حسن عبدالوهاب ', ' عبدالوهاب عبدالرزاق عبدالوهاب عبدالرزاق ', '', '', '', '', 0.000000, 0.000000),
(161, '20', ' عبده عبده عطيه على عايشه ', ' عبده ابوعايشه ', '', '', '', '', 0.000000, 0.000000),
(162, '134', ' عز الدين حسن عبدالله جوده ', ' عز الدين حسن عبدالله جوده ', '', '', '', '', 0.000000, 0.000000),
(163, '36', ' عصام هلال محمود محمد عفيفي ', ' عصام هلال عفيفى ', '', '', '', '', 0.000000, 0.000000),
(164, '88', ' علاء الدين محمد جاد احمد ', ' علاء جاد ', '', '', '', '', 0.000000, 0.000000),
(165, '260', ' علاء الدين مصطفى على حسن ', ' علاء الدين مصطفى على حسن ', '', '', '', '', 0.000000, 0.000000),
(166, '23', ' علاء الدين ناصف عبدالمقصود طاحون ', ' علاء طاحون ', '', '', '', '', 0.000000, 0.000000),
(167, '85', ' على عطوه مضعان عواد ', ' على عطوه ', '', '', '', '', 0.000000, 0.000000),
(168, '155', ' على محمد عبدالرحمن مهران ', ' على مهران ', '', '', '', '', 0.000000, 0.000000),
(169, '34', ' على محمد على العجوانى ', ' على العجوانى ', '', '', '', '', 0.000000, 0.000000),
(170, '270', ' عماد الدين حسن أحمد محمد ', ' عماد الدين حسن أحمد محمد ', '', '', '', '', 0.000000, 0.000000),
(171, '38', ' عمر احمد عمر محمد زايد ', ' عمر زايد ', '', '', '', '', 0.000000, 0.000000),
(172, '241', ' عمر المختار حسين عمر صميدة ', ' عمر المختار حسين عمر صميدة ', '', '', '', '', 0.000000, 0.000000),
(173, '42', ' عمرو ابراهيم على محمد ', ' عمرو القطامى ', '', '', '', '', 0.000000, 0.000000),
(174, '232', ' عمرو حسين محمد حجاب ', ' عمرو حسين محمد حجاب ', '', '', '', '', 0.000000, 0.000000),
(175, '140', ' عمرو عزت محمد السيد ', ' عمرو عزت حجاج ', '', '', '', '', 0.000000, 0.000000),
(176, '29', ' عمرو محمد السعيد فهمى ', ' عمرو السعيد فهمى ', '', '', '', '', 0.000000, 0.000000),
(177, '74', ' عمرو محمد عبدالحميد التونسى ', ' عمرو التونسى ', '', '', '', '', 0.000000, 0.000000),
(178, '44', ' عمرو محمد نبيل عبدالظاهر ', ' عمرو ابوالسعود ', '', '', '', '', 0.000000, 0.000000),
(179, '40', ' عمرو محمد يسرى ابراهيم عكاشه ', ' عمرو عكاشه ', '', '', '', '', 0.000000, 0.000000),
(180, '262', ' عمرو نبيل محمد عبدالرحمن ', ' عمرو نبيل محمد عبدالرحمن ', '', '', '', '', 0.000000, 0.000000),
(181, '266', ' عياد راغب خليل بسطا ', ' عياد راغب خليل بسطا ', '', '', '', '', 0.000000, 0.000000),
(182, '95', ' عيد على مهدى بلبع ', ' عيد بلبع ', '', '', '', '', 0.000000, 0.000000),
(183, '5', ' فؤاد سعد عبدالسلام القاضى ', ' فؤاد القاضى ', '', '', '', '', 0.000000, 0.000000),
(184, '238', ' فاروق حافظ عبدالحليم المقرحى ', ' فاروق حافظ عبدالحليم المقرحى ', '', '', '', '', 0.000000, 0.000000),
(185, '200', ' فايز ابراهيم محمد احمد ', ' فايز ابوحرب ', '', '', '', '', 0.000000, 0.000000),
(186, '275', ' فرج حافظ محمد الدرى ', ' فرج حافظ محمد الدرى ', '', '', '', '', 0.000000, 0.000000),
(187, '138', ' فرج فتحى فرج على ', ' فرج فتحى فرج ', '', '', '', '', 0.000000, 0.000000),
(188, '292', ' فرج موسى على زاهر ', ' فرج موسى على زاهر ', '', '', '', '', 0.000000, 0.000000),
(189, '123', ' فريده عبدالمؤمن محمد النقاش ', ' فريده النقاش ', '', '', '', '', 0.000000, 0.000000),
(190, '161', ' فكتور فاروق جرجس ابراهيم ', ' فكتور فاروق ', '', '', '', '', 0.000000, 0.000000),
(191, '197', ' فيبى فوزى جرجس فلمون ', ' فيبى فوزى ', '', '', '', '', 0.000000, 0.000000),
(192, '267', ' كامل ميشيل كامل عبدالمسيح ', ' كامل ميشيل كامل عبدالمسيح ', '', '', '', '', 0.000000, 0.000000),
(193, '218', ' كاميليا صبحى عبدالنور محمد ', ' كاميليا صبحى عبدالنور محمد ', '', '', '', '', 0.000000, 0.000000),
(194, '204', ' كوثر محمود محمود محمد ', ' خنان ', '', '', '', '', 0.000000, 0.000000),
(195, '159', ' مؤمن محمد إسماعيل معاذ ', ' مؤمن معاذ ', '', '', '', '', 0.000000, 0.000000),
(196, '69', ' مجد الدين حسيبو ابوالحسن طه ', ' مجدى حسيبو ', '', '', '', '', 0.000000, 0.000000),
(197, '59', ' مجدى احمد محمد خراجه ', ' مجدى القاضى ', '', '', '', '', 0.000000, 0.000000),
(198, '54', ' مجدى عبدالرحيم سليم عبدالرحمن ', ' مجدى سليم ', '', '', '', '', 0.000000, 0.000000),
(199, '298', ' محب محمود كامل حافظ ', ' محب محمود كامل حافظ ', '', '', '', '', 0.000000, 0.000000),
(200, '280', ' محمد أحمد عبدالسلام حنفى هيبه ', ' محمد أحمد عبدالسلام حنفى هيبه ', '', '', '', '', 0.000000, 0.000000),
(201, '90', ' محمد احمد حسن على ', ' محمد الرشيدى ', '', '', '', '', 0.000000, 0.000000),
(202, '194', ' محمد احمد ماهر السباعى احمد ', ' محمد السباعى ', '', '', '', '', 0.000000, 0.000000),
(203, '101', ' محمد اسماعيل محمد منظور ', ' محمد منظور ', '', '', '', '', 0.000000, 0.000000),
(204, '180', ' محمد اشرف محمود حلمى الصرفى ', ' اشرف الصرفى ', '', '', '', '', 0.000000, 0.000000),
(205, '70', ' محمد الانور سليمان عبدالحفيظ ', ' الشريف محمد الانور الشيخ ', '', '', '', '', 0.000000, 0.000000),
(206, '129', ' محمد السعيد محمد عريبى ', ' محمد عريبى ', '', '', '', '', 0.000000, 0.000000),
(207, '125', ' محمد توفيق محمد الجمل ', ' محمد توفيق الجمل ', '', '', '', '', 0.000000, 0.000000),
(208, '236', ' محمد جاد محمد جاد ', ' محمد جاد محمد جاد ', '', '', '', '', 0.000000, 0.000000),
(209, '104', ' محمد حسن محمود مرشدى ', ' محمد مرشدى ', '', '', '', '', 0.000000, 0.000000),
(210, '93', ' محمد حميده على البنا ', ' محمد البنا ', '', '', '', '', 0.000000, 0.000000),
(211, '171', ' محمد رشاد عثمان محمد قاسم ', ' محمد رشاد ', '', '', '', '', 0.000000, 0.000000),
(212, '141', ' محمد رمضان سيد احمد عماره ', ' محمد عماره ', '', '', '', '', 0.000000, 0.000000),
(213, '94', ' محمد سعد ذكى السعدى ', ' محمد سعد الشمله ', '', '', '', '', 0.000000, 0.000000),
(214, '71', ' محمد سعيد حسب النبى طه ', ' محمد سعيد الدابى ', '', '', '', '', 0.000000, 0.000000),
(215, '76', ' محمد سليم السيد عطيه ابوالخير ', ' محمد سليم ', '', '', '', '', 0.000000, 0.000000),
(216, '253', ' محمد شبانه عبدالعزيز بدوى ', ' محمد شبانه عبدالعزيز بدوى ', '', '', '', '', 0.000000, 0.000000),
(217, '297', ' محمد شوقى عبدالعال حافظ ', ' محمد شوقى عبدالعال حافظ ', '', '', '', '', 0.000000, 0.000000),
(218, '172', ' محمد صبرى محمد ابوابراهيم ', ' محمد صبرى ابوابراهيم ', '', '', '', '', 0.000000, 0.000000),
(219, '299', ' محمد صلاح الدين محمد البدرى محمد ', ' محمد صلاح الدين محمد البدرى محمد ', '', '', '', '', 0.000000, 0.000000),
(220, '167', ' محمد طارق محمد محمود رسلان ', ' طارق رسلان ', '', '', '', '', 0.000000, 0.000000),
(221, '145', ' محمد طه عبدالحفيظ عبدالله عليوه ', ' محمد طه عليوه ', '', '', '', '', 0.000000, 0.000000),
(222, '50', ' محمد عبدالحفيظ صالح محمود ', ' محمد عبدالحفيظ هيبه ', '', '', '', '', 0.000000, 0.000000),
(223, '67', ' محمد عبدالعليم حسين محمد ', ' الشيخ الضبعاوى ', '', '', '', '', 0.000000, 0.000000),
(224, '19', ' محمد عبدالمعطى على السيد ', ' محمد عبدالمعطى ', '', '', '', '', 0.000000, 0.000000),
(225, '55', ' محمد عبدالمنعم زين قرشى ', ' حماده قرشى ', '', '', '', '', 0.000000, 0.000000),
(226, '195', ' محمد عبده صديق اللمعى ', ' عادل اللمعى ', '', '', '', '', 0.000000, 0.000000),
(227, '68', ' محمد عطاالله اسماعيل ابراهيم ', ' محمد عطاالله اسماعيل ابراهيم ', '', '', '', '', 0.000000, 0.000000),
(228, '58', ' محمد على احمد سيد ', ' محمد على عبدالغنى ', '', '', '', '', 0.000000, 0.000000),
(229, '46', ' محمد على عبدالفضيل قنديل ', ' محمد على عبدالفضيل قنديل ', '', '', '', '', 0.000000, 0.000000),
(230, '193', ' محمد على عبده ابوحجازى ', ' محمد ابوحجازى ', '', '', '', '', 0.000000, 0.000000),
(231, '157', ' محمد فهمى محمد احمد صالح ', ' محمد فهمى صالح ', '', '', '', '', 0.000000, 0.000000),
(232, '65', ' محمد كمال محمود موسى ', ' محمد كمال موسى ', '', '', '', '', 0.000000, 0.000000),
(233, '263', ' محمد لطفى طه الساعى ', ' محمد لطفى طه الساعى ', '', '', '', '', 0.000000, 0.000000),
(234, '285', ' محمد ماهر مصطفى أبوغالب ', ' محمد ماهر مصطفى أبوغالب ', '', '', '', '', 0.000000, 0.000000),
(235, '233', ' محمد مجد الدين محمد محمد بركات ', ' محمد مجد الدين محمد محمد بركات ', '', '', '', '', 0.000000, 0.000000),
(236, '6', ' محمد مجدالدين فاروق المنزلاوى ', ' محمد المنزلاوى ', '', '', '', '', 0.000000, 0.000000),
(237, '259', ' محمد مجدى فريد محمد ', ' محمد مجدى فريد محمد ', '', '', '', '', 0.000000, 0.000000),
(238, '73', ' محمد محمد السيد صالحى ', ' محمد الصالحى ', '', '', '', '', 0.000000, 0.000000),
(239, '282', ' محمد محمد زكى محمد جزر ', ' محمد محمد زكى محمد جزر ', '', '', '', '', 0.000000, 0.000000),
(240, '255', ' محمد محمد منصور الشيخ ', ' محمد محمد منصور الشيخ ', '', '', '', '', 0.000000, 0.000000),
(241, '91', ' محمد محمود محمد حمزه ', ' محمد حمزه ', '', '', '', '', 0.000000, 0.000000),
(242, '242', ' محمد نبيل سليمان دعبس ', ' محمد نبيل سليمان دعبس ', '', '', '', '', 0.000000, 0.000000),
(243, '114', ' محمد نبيل محمد حلاوه ', ' محمد حلاوه ', '', '', '', '', 0.000000, 0.000000),
(244, '178', ' محمد وجيه عبدالله محمد خالد ', ' محمد وجيه خالد ', '', '', '', '', 0.000000, 0.000000),
(245, '108', ' محمد يحيى حسين محمد عزمى ', ' محمد عزمى ', '', '', '', '', 0.000000, 0.000000),
(246, '269', ' محمد يحيى محمد ابراهيم مصطفى الفخرانى ', ' يحيى الفخرانى ', '', '', '', '', 0.000000, 0.000000),
(247, '290', ' محمود أشرف ابراهيم حسنى محمود أبوالنصر ', 'اشرف أبو النصر', '', '', '', '', 0.000000, 0.000000),
(248, '121', ' محمود سامى محمد على السيد ', ' محمود سامى الامام ', '', '', '', '', 0.000000, 0.000000),
(249, '247', ' محمود سمير عبدالجليل مرسى تركى ', ' محمود سمير عبدالجليل مرسى تركى ', '', '', '', '', 0.000000, 0.000000),
(250, '271', ' محمود سيد محمود سيد الكردوسى ', ' محمود سيد محمود سيد الكردوسى ', '', '', '', '', 0.000000, 0.000000),
(251, '60', ' محمود عبدالرحيم ابوسديره ', ' محمود ابوسديره ', '', '', '', '', 0.000000, 0.000000),
(252, '124', ' محمود عبدالعليم حافظ منصور ', ' محمود منصور ', '', '', '', '', 0.000000, 0.000000),
(253, '30', ' محمود عبدالله احمد حسين ', ' محمود عبدالله حسين ', '', '', '', '', 0.000000, 0.000000),
(254, '26', ' محمود فريد محمود شراره ', ' محمود فريد ', '', '', '', '', 0.000000, 0.000000),
(255, '109', ' محمود فيصل فايز السعيد القط ', ' محمود القط ', '', '', '', '', 0.000000, 0.000000),
(256, '289', ' محمود محمد صلاح محمود سعد ', ' محمود محمد صلاح محمود سعد ', '', '', '', '', 0.000000, 0.000000),
(257, '272', ' محمود محمد محمود مسلم ', ' محمود محمد محمود مسلم ', '', '', '', '', 0.000000, 0.000000),
(258, '103', ' محمود مصطفى بكرى محمد ', ' محمود بكرى ', '', '', '', '', 0.000000, 0.000000),
(259, '41', ' محيى محمد حافظ عثمان عثمان ', ' محيى حافظ ', '', '', '', '', 0.000000, 0.000000),
(260, '160', ' مدحت محمد عبدالجابر محمد المدنى ', ' مدحت المدنى ', '', '', '', '', 0.000000, 0.000000),
(261, '15', ' مصطفى بيومى محمد بيومى النفيلى ', ' مصطفى النفيلى ', '', '', '', '', 0.000000, 0.000000),
(262, '13', ' مصطفى سعيد امين الطربانى ', ' مصطفى الطربانى ', '', '', '', '', 0.000000, 0.000000),
(263, '63', ' مصطفى قدرى مصطفى الشريف ', ' مصطفى قدرى الشريف ', '', '', '', '', 0.000000, 0.000000),
(264, '224', ' مصطفى كامل محمد السيد ', ' مصطفى كامل محمد السيد ', '', '', '', '', 0.000000, 0.000000),
(265, '156', ' مصطفى محمد سالمان حسن ', ' مصطفى سالمان السيوطى ', '', '', '', '', 0.000000, 0.000000),
(266, '300', ' مصطفى محمد عبدالغنى خير الدين ', ' مصطفى محمد عبدالغنى خير الدين ', '', '', '', '', 0.000000, 0.000000),
(267, '56', ' مصطفى محمود ابراهيم عبدالمجيد ', ' مصطفى الكحيلى ', '', '', '', '', 0.000000, 0.000000),
(268, '52', ' معتز احمد صفوت ابوزيد ابوطالب ', ' معتز صفوت ', '', '', '', '', 0.000000, 0.000000),
(269, '146', ' منى عبدالتواب عبداللطيف الخشاب ', ' منى الخشاب ', '', '', '', '', 0.000000, 0.000000),
(270, '102', ' ناجح محمد سيد عبدالفتاح جلال ', ' ناجح جلال ', '', '', '', '', 0.000000, 0.000000),
(271, '148', ' نادر يوسف نسيم هندى ', ' نادر نسيم ', '', '', '', '', 0.000000, 0.000000),
(272, '214', ' نادية مبروك عبدالعزيز عماره خليفة ', ' نادية مبروك عبدالعزيز عماره خليفة ', '', '', '', '', 0.000000, 0.000000),
(273, '48', ' نبيل حميده عبدالخالق ثروت محمد سليمان ', ' نبيل ثروت حميدة ', '', '', '', '', 0.000000, 0.000000),
(274, '213', ' نجوى أحمد الشافعى عمران ', ' نجوى أحمد الشافعى عمران ', '', '', '', '', 0.000000, 0.000000),
(275, '92', ' نشأت مترى صليب جندى ', ' نشأت مترى ', '', '', '', '', 0.000000, 0.000000),
(276, '14', ' نصيف حفناوى احمد سيد احمد العفيفى ', ' نصيف حفناوى احمد العفيفى ', '', '', '', '', 0.000000, 0.000000),
(277, '192', ' نفين جورج ميخائيل الانطونى ', ' نفين جورج الانطونى ', '', '', '', '', 0.000000, 0.000000),
(278, '212', ' نهال مجدى احمد فهمى المغربل ', ' نهال مجدى احمد فهمى المغربل ', '', '', '', '', 0.000000, 0.000000),
(279, '207', ' نهى أشرف محمد الشريف ', ' نهى أشرف محمد الشريف ', '', '', '', '', 0.000000, 0.000000),
(280, '206', ' نهى احمد فتحى احمد زكى ', ' نهى احمد فتحى احمد زكى ', '', '', '', '', 0.000000, 0.000000),
(281, '77', ' نور الدين السيد على هاشم ', ' نور هاشم ', '', '', '', '', 0.000000, 0.000000),
(282, '10', ' هادى لويس بباوى مرجان ', ' هادى مرجان ', '', '', '', '', 0.000000, 0.000000),
(283, '225', ' هارون عبدالحميد هارون أبوسحلى ', ' هارون عبدالحميد هارون أبوسحلى ', '', '', '', '', 0.000000, 0.000000),
(284, '110', ' هالة كمال عبدالجابر ', ' هخالة كمال ', '', '', '', '', 0.000000, 0.000000),
(285, '153', ' هانئ يوسف عبدالشهيد ', ' هانئ عبدالشهيد ', '', '', '', '', 0.000000, 0.000000),
(286, '264', ' هانى حنا جبران نعمت الله ', ' هانى حنا جبران نعمت الله ', '', '', '', '', 0.000000, 0.000000),
(287, '251', ' هانى صلاح محمد سرى الدين ', ' هانى صلاح محمد سرى الدين ', '', '', '', '', 0.000000, 0.000000),
(288, '120', ' هانى محمد ابراهيم العسال ', ' هانى العسال ', '', '', '', '', 0.000000, 0.000000),
(289, '184', ' هبه مكرم كامل شاوربيم ', ' هبه شاوربيم ', '', '', '', '', 0.000000, 0.000000),
(290, '216', ' هدى جمال عبدالناصر ', ' هدى جمال عبدالناصر ', '', '', '', '', 0.000000, 0.000000),
(291, '116', ' هشام حماده فايد سويلم ', ' هشام سويلم ', '', '', '', '', 0.000000, 0.000000),
(292, '25', ' هشام على احمد على الحاج على ', ' هشام الحاج على ', '', '', '', '', 0.000000, 0.000000),
(293, '158', ' هند جوزيف امين شحاته ', ' هند جوزيف ', '', '', '', '', 0.000000, 0.000000),
(294, '176', ' هند محمد ممدوح حنفى ', ' هند حنفى ', '', '', '', '', 0.000000, 0.000000),
(295, '205', ' هيام فاروق فؤاد بنيامين ', ' هيام فاروق فؤاد بنيامين ', '', '', '', '', 0.000000, 0.000000),
(296, '168', ' وائل زكريا محمد الأمير إبراهيم ', ' وائل زكريا الأمير أبو الشيخ ', '', '', '', '', 0.000000, 0.000000),
(297, '182', ' وجيه رشدى يسى سنبل ', ' وجيه سنبل ', '', '', '', '', 0.000000, 0.000000),
(298, '151', ' وحيد مصطفى على عامر ', ' وحيد مصطفى عامر ', '', '', '', '', 0.000000, 0.000000),
(299, '43', ' وليد احمد عبدالرحمن ابوبكر ', ' وليد احمد هويدى ', '', '', '', '', 0.000000, 0.000000),
(300, '79', ' وليد صلاح مصطفى التمامى ', ' وليد التمامى ', '', '', '', '', 0.000000, 0.000000),
(301, '179', ' وليد محمود ابراهيم الشرمه ', ' وليد الشرمه ', '', '', '', '', 0.000000, 0.000000),
(302, '115', ' ياسر محمد اسماعيل الهضيبي ', ' ياسر الهضيبى ', '', '', '', '', 0.000000, 0.000000),
(303, '4', ' ياسر محمد زكى ابراهيم ', ' ياسر زكى ', '', '', '', '', 0.000000, 0.000000),
(304, '277', ' يحيى شوقى محمد حسانين المشد ', ' يحيى شوقى محمد حسانين المشد ', '', '', '', '', 0.000000, 0.000000),
(305, '191', ' يسرا احمد فؤاد سليمان اباظة ', ' يسرا أباظة ', '', '', '', '', 0.000000, 0.000000),
(306, '293', ' يوسف السيد يوسف عامر ', ' يوسف السيد يوسف عامر ', '', '', '', '', 0.000000, 0.000000),
(307, '222', ' يونس السيد حامد المصرى ', ' يونس السيد حامد المصرى ', '', '', '', '', 0.000000, 0.000000);

-- --------------------------------------------------------

--
-- Table structure for table `source_entities`
--

CREATE TABLE `source_entities` (
  `SOURCE_ENTITY_ID` int(11) NOT NULL,
  `SOURCE_ENTITY_NAME` varchar(100) NOT NULL,
  `SUB_DEPARTMENT_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `source_entities`
--

INSERT INTO `source_entities` (`SOURCE_ENTITY_ID`, `SOURCE_ENTITY_NAME`, `SUB_DEPARTMENT_ID`) VALUES
(1, 'مجلس النواب', 21),
(2, 'مجلس الشيوخ', 21),
(3, 'شاكى شخصية طبيعية', 22),
(4, 'شاكى شخصية اعتبارية', 22),
(5, 'موقع شكاوى مجلس الوزراء', 22),
(6, 'موقع شكاوى وزارة الكهرباء والطاقة', 22),
(7, 'تواصل اجتماعى', 23),
(8, 'رئاسة مجلس الوزراء', 22),
(9, 'وزارة الكهرباء والطاقة المتجددة', 31),
(10, 'وزارة التموين والتجارة الداخلية', 31),
(11, 'وزارة الدولة للإعلام', 31),
(12, 'وزارة التربية والتعليم والتعليم الفنى', 31),
(13, 'وزارة التعليم العالي والبحث العلمي', 31),
(14, 'وزارة الموارد المائية والري', 31),
(15, 'وزارة الدولة لشئون البيئة', 31),
(16, 'وزارة الدفاع والانتاج الحربي', 31),
(17, 'وزارة الشباب والرياضة', 31),
(18, 'وزارة البترول والثروة المعدنية', 31),
(19, 'وزارة السياحة والأثار', 31),
(20, 'وزارة المالية', 31),
(21, 'وزارة الصحة والسكان', 31),
(22, 'وزارة الزراعة وإستصلاح الأراضي', 31),
(23, 'وزارة الطيران المدني', 31),
(24, 'وزارة الدولة للانتاج الحربي', 31),
(25, 'وزارة الصناعة', 31),
(26, 'وزارة الداخلية', 31),
(27, 'وزارة العدل', 31),
(28, 'وزارة النقل', 31),
(29, 'وزارة الأوقاف', 31),
(30, 'وزارة الخارجية والهجرة وشئون المصريين فى الخارج', 31),
(31, 'وزارة الشئون النيابية والقانونية والاتصال السياسي', 31),
(32, 'وزارة التضامن الإجتماعي', 31),
(33, 'وزارة الإتصالات وتكنولوجيا المعلومات', 31),
(34, 'وزارة العمل', 31),
(35, 'وزارة الثقافة', 31),
(36, 'وزارة الاسكان والمرافق والمجتمعات العمرانية', 31),
(37, 'وزارة الدولة للتنمية المحلية', 31),
(38, 'وزارة التخطيط والتنمية الاقتصادية والتعاون الدولي', 31),
(39, 'وزارة قطاع الاعمال العام', 31),
(40, 'وزارة الاستثمار والتجارة الخارجية', 31),
(41, 'محافظة أسوان', 31),
(42, 'محافظة أسيوط', 31),
(43, 'محافظة الأقصر', 31),
(44, 'محافظة الإسكندرية', 31),
(45, 'محافظة الإسماعيلية', 31),
(46, 'محافظة البحر الأحمر', 31),
(47, 'محافظة البحيرة', 31),
(48, 'محافظة الجيزة', 31),
(49, 'محافظة الدقهلية', 31),
(50, 'محافظة السويس', 31),
(51, 'محافظة الشرقية', 31),
(52, 'محافظة الغربية', 31),
(53, 'محافظة الفيوم', 31),
(54, 'محافظة القاهرة', 31),
(55, 'محافظة القليوبية', 31),
(56, 'محافظة المنوفية', 31),
(57, 'محافظة المنيا', 31),
(58, 'محافظة الوادي الجديد', 31),
(59, 'محافظة بني سويف', 31),
(60, 'محافظة بورسعيد', 31),
(61, 'محافظة جنوب سيناء', 31),
(62, 'محافظة دمياط', 31),
(63, 'محافظة سوهاج', 31),
(64, 'محافظة شمال سيناء', 31),
(65, 'محافظة قنا', 31),
(66, 'محافظة كفر الشيخ', 31),
(67, 'محافظة مطروح', 31),
(68, 'الهيئة القومية لسكك حديد مصر', 31),
(69, 'الهيئة القومية للطرق والكبارى', 31),
(70, 'الهيئة العربية للتصنيع', 31),
(71, 'الهيئة العامة للإستثمار', 31),
(72, 'الهيئة العامة للتخطيط العمرانى', 31),
(73, 'هيئات أخري', 31),
(74, 'الجهاز التنفيذى لصندوق مشروعات الاراضي', 31),
(75, 'الجهاز الوطنى لتنمية شبه جزيرة سيناء', 31),
(76, 'الجهاز المركزى للتعبئة والإحصاء', 31),
(77, 'الجهاز المركزى للتنظيم والإدارة', 31),
(78, 'الجهاز المركزى للمحاسبات', 31),
(79, 'الشركة المصرية للإتصالات', 31),
(80, 'الشركة القابضة لمياه الشرب والصرف الصحي', 31),
(81, 'الشركات البريطانية العاملة بمصر', 31),
(82, 'شركات تابعة وزارة البترول والثورة المعدنية', 31),
(83, 'شركات قطاع خاص', 31),
(84, 'رئاسة الجمهورية', 31),
(85, 'جهاز تنظيم مرفق الكهرباء وحماية المستهلك', 31),
(86, 'البنك الاسلامى للتنمية', 31),
(87, 'البنك المركزى المصرى', 31),
(88, 'الشركة المصرية القابضة للمطارات والملاحة الجوية', 31),
(89, 'الهيئة العامة لمشروعات التعمير والتنمية الزراعية', 31),
(90, 'المجلس الاعلى للاثار', 31),
(91, 'الهيئة القومية للانتاج الحربي', 31),
(92, 'رئيس قطاع الشئون الفنية لسوق الكهرباء', 31),
(93, 'الامم المتحدة', 31),
(94, 'شركات تابعة للشركة القابضة لكهرباء مصر', 31),
(95, 'مركز اعداد القادة', 31),
(96, 'جهات أخرى', 31);

-- --------------------------------------------------------

--
-- Table structure for table `sub_departments`
--

CREATE TABLE `sub_departments` (
  `SUB_DEPARTMENT_ID` int(11) NOT NULL,
  `SUB_DEPARTMENT_NAME` varchar(100) NOT NULL,
  `DEPARTMENT_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sub_departments`
--

INSERT INTO `sub_departments` (`SUB_DEPARTMENT_ID`, `SUB_DEPARTMENT_NAME`, `DEPARTMENT_ID`) VALUES
(11, 'ادارة السكرتارية', 1),
(20, ' مكتب مدير عام الاتصال السياسي', 2),
(21, 'ادارة الاتصال السياسي', 2),
(22, 'ادارة الشكاوى', 2),
(23, 'ادارة التواصل الاجتماعى', 2),
(30, 'مكتب مدير عام المتابعة', 3),
(31, 'إدارة المتابعة', 3);

-- --------------------------------------------------------

--
-- Table structure for table `topics_classification`
--

CREATE TABLE `topics_classification` (
  `TOPIC_CLASSIFICATION_ID` int(11) NOT NULL,
  `TOPIC_CLASSIFICATION` varchar(100) NOT NULL,
  `TOPIC_SCOPE_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `topics_classification`
--

INSERT INTO `topics_classification` (`TOPIC_CLASSIFICATION_ID`, `TOPIC_CLASSIFICATION`, `TOPIC_SCOPE_ID`) VALUES
(1, 'طلب مستحقات مالية', 1),
(2, 'طلبات علاوات او زيادات مادية', 1),
(3, 'ارتفاع الفواتير أو أسعار المهمات والمقايسات', 1),
(4, 'تسوية مديونية', 1),
(5, 'تعويض مالى', 1),
(6, 'صرف علاج طبى', 1),
(7, 'شكوى من خدمات طبية', 2),
(8, 'عودة للعمل', 2),
(9, 'طلب تعيين بسبب إصابة عمل', 2),
(10, 'تعيينات', 2),
(11, 'طلب نقل', 2),
(12, 'تظلم من الجزاء', 3),
(13, 'تظلم بسبب الفصل', 3),
(14, 'تظلم من عدم الترقية', 3),
(15, 'تسوية حالة وظيفية', 2),
(16, 'إجازة بدون مرتب', 2),
(17, 'إحلال وتجديد وتدعيم', 4),
(18, 'توصيل تيار', 4),
(19, 'انقطاع التيار او سوء الخدمة', 4),
(20, 'سرقة تيار', 4),
(21, 'تقوية تيار', 4),
(22, 'تنفيذ مقايسة توصيل', 4),
(23, 'تغيير كابلات', 4),
(24, 'تركيب عداد', 4),
(25, 'تركيب محول', 4),
(26, 'التضرر من فصل التيار', 4),
(27, 'التضرر من زرع أعمدة او أبراج', 4),
(28, 'التضرر من الخطوط الهوائية', 4),
(29, 'انارة عامة', 4),
(30, 'فساد مالى او ادارى', 3),
(31, 'شكوى من محصل او قارى', 2),
(32, 'شكاوى من مسئولين', 2),
(33, 'أفكار ومقترحات مالية', 1),
(34, 'أفكار ومقترحات ادارية', 2),
(35, 'أفكار ومقترحات فنية', 4),
(36, 'طلب تعاقد على تقديم خدمات', 4),
(37, 'التضرر من تخفيف الاحمال', 4),
(38, 'طلب تفرغ عن العمل', 2),
(39, 'طاقة جديدة ومتجددة', 4),
(40, 'تقسيط التزامات مالية', 1),
(41, 'الربط الكهربائي', 4),
(42, 'شراء مهمات من جهات اخرى', 4),
(43, 'سكن مصلحى', 2);

-- --------------------------------------------------------

--
-- Table structure for table `topics_scope`
--

CREATE TABLE `topics_scope` (
  `TOPIC_SCOPE_ID` int(11) NOT NULL,
  `TOPIC_SCOPE` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `topics_scope`
--

INSERT INTO `topics_scope` (`TOPIC_SCOPE_ID`, `TOPIC_SCOPE`) VALUES
(2, 'ادارية'),
(4, 'فنية'),
(3, 'قانونية'),
(1, 'مالية');

-- --------------------------------------------------------

--
-- Table structure for table `topic_type`
--

CREATE TABLE `topic_type` (
  `TOPIC_TYPE_ID` int(11) NOT NULL,
  `TOPIC_TYPE` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `topic_type`
--

INSERT INTO `topic_type` (`TOPIC_TYPE_ID`, `TOPIC_TYPE`) VALUES
(14, 'إستجواب'),
(7, 'إقتراح برغبة'),
(6, 'التماسات'),
(13, 'بيان عاجل'),
(5, 'تساؤلات'),
(10, 'تقرير استعجالات'),
(16, 'تقرير استعجالات'),
(8, 'تقرير برنامج الحكومة'),
(11, 'توصيات لجان'),
(12, 'جلسة عامة'),
(2, 'شكوى شخصية اعتبارية'),
(1, 'شكوى شخصية طبيعية'),
(4, 'طلب إحاطة'),
(3, 'طلب مزكى'),
(9, 'طلب مناقشة'),
(15, 'طلبات قطاع الشكاوى والتواصل المجتمعى'),
(28, 'لجنة الإتصالات وتكنولوجيا المعلومات'),
(26, 'لجنة الإسكان والإدارة المحلية والنقل'),
(27, 'لجنة الإعلام والثقافة والأثار'),
(19, 'لجنة الإقتراحات والشكاوي'),
(21, 'لجنة الادارة المحلية'),
(29, 'لجنة التضامن الإجتماعى'),
(30, 'لجنة التعليم والبحث العلمى'),
(22, 'لجنة الخطة والموازنة'),
(31, 'لجنة الدفاع والأمن القومى'),
(41, 'لجنة الزراعة والرى والأمن الغذائي والثروة الحيوانية'),
(32, 'لجنة السياحة والطيران المدنى'),
(33, 'لجنة الشئون الأفريقية'),
(23, 'لجنة الشئون الإقتصادية'),
(34, 'لجنة الشئون الدستورية والقانونية'),
(35, 'لجنة الشئون الدينة والأوقاف'),
(40, 'لجنة الشئون الصحية'),
(17, 'لجنة الشئون العربية'),
(42, 'لجنة الشئون العربية'),
(36, 'لجنة الشباب والرياضة'),
(18, 'لجنة الصناعة'),
(20, 'لجنة الطاقة والبيئة'),
(37, 'لجنة العلاقات الخارجية'),
(24, 'لجنة القوى العاملة'),
(25, 'لجنة المشروعات المتوسطة والصغيرة'),
(38, 'لجنة النقل والمواصلات'),
(39, 'لجنة حقوق الإنسان');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `USER_ID` int(11) NOT NULL,
  `USER_NAME` varchar(100) NOT NULL,
  `USER_EMAIL` varchar(100) DEFAULT NULL,
  `USER_PASSWORD` varchar(20) DEFAULT NULL,
  `USER_STATUS` varchar(20) DEFAULT NULL,
  `ROLE_ID` int(11) NOT NULL,
  `SUB_DEPARTMENT_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`USER_ID`, `USER_NAME`, `USER_EMAIL`, `USER_PASSWORD`, `USER_STATUS`, `ROLE_ID`, `SUB_DEPARTMENT_ID`) VALUES
(1, 'محمد ناجى عبد الرؤوف', NULL, NULL, NULL, 1, 11),
(2, 'اسلام محمد محمد امام', NULL, NULL, NULL, 1, 11),
(3, 'ابراهيم محسن ابراهيم احمد', NULL, NULL, NULL, 1, 11),
(4, 'محمد أحمد ماهر محمد', NULL, NULL, NULL, 2, 20),
(5, 'داليا محمد مصطفى محمد', NULL, NULL, NULL, 2, 30),
(6, 'شريف علاء الدين محمد', NULL, NULL, NULL, 3, 21),
(7, 'عمرو صابر أحمد رمضان', NULL, NULL, NULL, 3, 21),
(8, 'رحاب رضا محمد', NULL, NULL, NULL, 4, 21),
(9, 'صافيناز أحمد كامل', NULL, NULL, NULL, 4, 21),
(10, 'أحمد سامى أحمد مهدى', NULL, NULL, NULL, 4, 21),
(11, 'عبد المنعم ابراهيم جنيدى', NULL, NULL, NULL, 4, 21),
(12, 'أمنية مجدى إبراهيم أمين خضير', NULL, NULL, NULL, 4, 21),
(13, 'ايناس محمد عبد الرحمن غنيمه', NULL, NULL, NULL, 4, 21),
(14, 'سها عادل شوقى على', NULL, NULL, NULL, 4, 21),
(15, 'مها سيد رياض قطب', NULL, NULL, NULL, 4, 21),
(16, 'رحاب محمد محمود احمد', NULL, NULL, NULL, 3, 22),
(17, 'احمد شعبان صديق سيد', NULL, NULL, NULL, 3, 22),
(18, 'محمد مصطفى عبد المنعم', NULL, NULL, NULL, 4, 22),
(19, 'محمد إسماعيل حسن طلب', NULL, NULL, NULL, 4, 22),
(20, 'عمرو عبد المنعم عبد الرازق', NULL, NULL, NULL, 4, 22),
(21, 'الشيماء زكريا محمد الأمين', NULL, NULL, NULL, 4, 22),
(22, 'سمر يحيي الشربينى أحمد', NULL, NULL, NULL, 4, 22),
(23, 'محمد محمد عبد الرحمن الصاوى', NULL, NULL, NULL, 4, 22),
(24, 'محمد عبد العزيز عبد الفتاح الصيرفى', NULL, NULL, NULL, 4, 22),
(25, 'لبنى محمد حسن محمد', NULL, NULL, NULL, 4, 22),
(26, 'عصام عبد الفتاح عبد العليم', NULL, NULL, NULL, 3, 23),
(27, 'ابراهيم جمال ابراهيم عبد الحليم', NULL, NULL, NULL, 3, 23),
(28, 'محمود سعيد ابراهيم احمد عمار', NULL, NULL, NULL, 4, 23),
(29, 'شريف محمد عبد المنعم بكر', NULL, NULL, NULL, 4, 23),
(30, 'محمود محمد شندى رياض', NULL, NULL, NULL, 4, 23),
(31, 'مصطفى احمد محمد متولى', NULL, NULL, NULL, 4, 23),
(32, 'منى مصطفى محمد إبراهيم', NULL, NULL, NULL, 4, 23),
(33, 'داليا محمد حمزة إبراهيم', NULL, NULL, NULL, 4, 23),
(34, 'سامح محمود عطا', NULL, NULL, NULL, 4, 31),
(35, 'وليد سيد محمد طه', NULL, NULL, NULL, 4, 31),
(36, 'سارة يوسف احمد يوسف', NULL, NULL, NULL, 4, 31),
(37, 'نجلاء الحسينى مصطفى الشريف', NULL, NULL, NULL, 4, 31),
(38, 'محمد ابراهيم الدسوقى عبد المنصف', NULL, NULL, NULL, 4, 31),
(39, 'محمود محمد أبو الفتوح', NULL, NULL, NULL, 4, 31),
(40, 'نشأت ناجى بشري سعيد', NULL, NULL, NULL, 4, 31),
(41, 'ندى مرسي خميس مرسي', NULL, NULL, NULL, 4, 31),
(42, 'محمد عبد الفتاح عبد الهادى عسل', NULL, NULL, NULL, 3, 31),
(43, 'رامى منير باقى ناروز', NULL, NULL, NULL, 3, 31),
(44, 'عمرو الشافعى', NULL, NULL, NULL, 4, 21),
(45, 'محمد عسل', NULL, NULL, NULL, 4, 31),
(46, 'رامى منير', NULL, NULL, NULL, 4, 31),
(47, 'احمد شعبان', NULL, NULL, NULL, 4, 22),
(48, 'رحاب محمد', NULL, NULL, NULL, 2, 20);

-- --------------------------------------------------------

--
-- Structure for view `followup_responsible_ query`
--
DROP TABLE IF EXISTS `followup_responsible_ query`;

CREATE ALGORITHM=UNDEFINED DEFINER=`followup_responsible_ query`@`%` SQL SECURITY DEFINER VIEW `followup_responsible_ query`  AS SELECT `followup_responsibles`.`RESPONSIBLE_NAME` AS `RESPONSIBLE_NAME`, `followup_responsibles`.`JOB_TITLE` AS `JOB_TITLE`, `followup_responsibles`.`MOBILE_NUMBER` AS `MOBILE_NUMBER`, `followup_responsibles`.`INTERNAL_NUMBER` AS `INTERNAL_NUMBER`, `followup_responsibles`.`SUB_DEPARTMENT_ID` AS `SUB_DEPARTMENT_ID` FROM (`followup_responsibles` left join `sub_departments` on(`followup_responsibles`.`SUB_DEPARTMENT_ID` = `sub_departments`.`SUB_DEPARTMENT_ID`)) ;

-- --------------------------------------------------------

--
-- Structure for view `inputs_veiw`
--
DROP TABLE IF EXISTS `inputs_veiw`;

CREATE ALGORITHM=UNDEFINED DEFINER=`inputs`@`%` SQL SECURITY DEFINER VIEW `inputs_veiw`  AS SELECT `a`.`INPUTS_ID` AS `INPUTS_ID`, `a`.`SUB_DEPARTMENT_ID` AS `SUB_DEPARTMENT_ID`, `a`.`ENTRY_ID` AS `ENTRY_ID`, `a`.`SOURCE_ENTITY_ID` AS `SOURCE_ENTITY_ID`, `a`.`LETTER_TYPE_ID` AS `LETTER_TYPE_ID`, `a`.`DIRECTION_ID` AS `DIRECTION_ID`, `a`.`MANAGER_ID` AS `MANAGER_ID`, `a`.`ATTACHED_FILE_PATH` AS `ATTACHED_FILE_PATH`, `a`.`WEBSITE_CODE` AS `WEBSITE_CODE`, `a`.`NPS_ADDRESS` AS `NPS_ADDRESS`, `a`.`LETTER_SUMMARY` AS `LETTER_SUMMARY`, `a`.`NPS_LETTER` AS `NPS_LETTER`, `a`.`MOBILE_NUMBER` AS `MOBILE_NUMBER`, `a`.`INCOMING_NUMBER` AS `INCOMING_NUMBER`, `a`.`INCOMING_DATE` AS `INCOMING_DATE`, `a`.`EMPLOYEE_ID` AS `EMPLOYEE_ID`, `b`.`SUB_DEPARTMENT_NAME` AS `SUB_DEPARTMENT_NAME`, `c`.`SOURCE_ENTITY_NAME` AS `SOURCE_ENTITY_NAME`, `d`.`LETTER_TYPE` AS `LETTER_TYPE`, `f`.`DIRECTION_TYPE` AS `DIRECTION_TYPE`, `g`.`TITLE` AS `Manager_Title`, `h`.`USER_ID` AS `DATA_ENTRY_ID`, `j`.`USER_NAME` AS `DATA_ENTRY_NAME`, `k`.`USER_ID` AS `EMPLOYEE_DATA_ENTRY_ID`, `m`.`USER_NAME` AS `DATA_ENTRY_EMPLOYEE`, `l`.`INPUTS_ID` AS `LETTER_CONFIRMATION_ID`, `l`.`CONFIRMATION_DATE` AS `ENTRY_CONFIRMATION`, `l1`.`CONFIRMATION_DATE` AS `MANAGER_CONFIRMATION`, `l2`.`CONFIRMATION_DATE` AS `DM_MANAGER_CONFIRMATION`, `l3`.`CONFIRMATION_DATE` AS `EMPLOYEE_CONFIRMATION`, `l4`.`CONFIRMATION_DATE` AS `FOLLOWUP_CONFIRMATION`, `followup_data`.`followup_entities` AS `followup_entities`, `management`.`MANAGER_NOTES` AS `MANAGER_NOTES`, `department_managers`.`USER_ID` AS `DM_user_ID`, `dm_name`.`USER_NAME` AS `DM_Name`, `employee`.`USER_ID` AS `employee_user_ID`, `employee_name`.`USER_NAME` AS `Followup_Employee_name`, `parliament_members`.`MEMBERSHIP_NUMBER` AS `parliament_members__NUMBER`, `parliament_members`.`PARLIAMENT_MEMBER_NAME` AS `parliament_members_full_name`, `parliament_members`.`NICKNAME` AS `parliament_members_NICKNAME`, `senate_members`.`MEMBERSHIP_NUMBER` AS `senate_members_NUMBER`, `senate_members`.`SENATE_MEMBER_NAME` AS `senate_members_members_full_name`, `senate_members`.`NICKNAME` AS `senate_members_NICKNAME`, `operations`.`FILE_NUMBER` AS `Scan_File_Number`, `topic_type`.`TOPIC_TYPE` AS `TOPIC_TYPE`, `topics_classification`.`TOPIC_CLASSIFICATION` AS `TOPIC_CLASSIFICATION`, `topics_scope`.`TOPIC_SCOPE_ID` AS `topics_scope_ID`, `topics_scope`.`TOPIC_SCOPE` AS `TOPIC_SCOPE`, `followup_entities`.`ENTITY_NAME` AS `final_followup_entity`, `p1`.`FOLLOWUP_PROCEDURE_DATE` AS `followup_procedure_1_Date`, `n1`.`FOLLOWUP_PROCEDURE_NOTE` AS `followup_procedure_1_Note`, `p2`.`FOLLOWUP_PROCEDURE_DATE` AS `followup_procedure_2_Date`, `n2`.`FOLLOWUP_PROCEDURE_NOTE` AS `followup_procedure_2_Note`, `p3`.`FOLLOWUP_PROCEDURE_DATE` AS `followup_procedure_3_Date`, `n3`.`FOLLOWUP_PROCEDURE_NOTE` AS `followup_procedure_3_Note`, `p4`.`FOLLOWUP_PROCEDURE_DATE` AS `followup_procedure_4_Date`, `n4`.`FOLLOWUP_PROCEDURE_NOTE` AS `followup_procedure_4_Note`, `p5`.`FOLLOWUP_PROCEDURE_DATE` AS `followup_procedure_5_Date`, `n5`.`FOLLOWUP_PROCEDURE_NOTE` AS `followup_procedure_5_Note`, `p6`.`FOLLOWUP_PROCEDURE_DATE` AS `followup_procedure_6_Date`, `n6`.`FOLLOWUP_PROCEDURE_NOTE` AS `followup_procedure_6_Note`, `d1`.`FOLLOWUP_STATUS_DATE` AS `followup_status_1_Date`, `fs1`.`FOLLOWUP_STATUS` AS `followup_status_1`, `ct1`.`CT_STATUS` AS `followup_status_1_closing_type`, `d2`.`FOLLOWUP_STATUS_DATE` AS `followup_status_2_Date`, `fs2`.`FOLLOWUP_STATUS` AS `followup_status_2`, `ct2`.`CT_STATUS` AS `followup_status_2_closing_type`, `d3`.`FOLLOWUP_STATUS_DATE` AS `followup_status_3_Date`, `fs3`.`FOLLOWUP_STATUS` AS `followup_status_3`, `ct3`.`CT_STATUS` AS `followup_status_3_closing_type`, `d4`.`FOLLOWUP_STATUS_DATE` AS `followup_status_4_Date`, `fs4`.`FOLLOWUP_STATUS` AS `followup_status_4`, `ct4`.`CT_STATUS` AS `followup_status_4_closing_type`, `d5`.`FOLLOWUP_STATUS_DATE` AS `followup_status_5_Date`, `fs5`.`FOLLOWUP_STATUS` AS `followup_status_5`, `ct5`.`CT_STATUS` AS `followup_status_5_closing_type`, `d6`.`FOLLOWUP_STATUS_DATE` AS `followup_status_6_Date`, `fs6`.`FOLLOWUP_STATUS` AS `followup_status_6`, `ct6`.`CT_STATUS` AS `followup_status_6_closing_type`, `processing`.`FINAL_REPLY_SUMMARY` AS `FINAL_REPLY_SUMMARY`, `processing`.`FINAL_REPLY_DATE` AS `FINAL_REPLY_DATE`, `latest_status`.`CURRENT_FOLLOWUP_STATUS` AS `CURRENT_FOLLOWUP_STATUS`, `latest_status`.`CURRENT_FOLLOWUP_STATUS_DATE` AS `CURRENT_FOLLOWUP_STATUS_DATE`, `latest_status`.`CURRENT_CLOSING_TOPICS_STATUS` AS `CUREENT_CLOSING_TOPICS_STATUS`, CASE WHEN `latest_status`.`CURRENT_CLOSING_TOPICS_STATUS` in ('open','under closing') THEN timestampdiff(DAY,`a`.`INCOMING_DATE`,current_timestamp()) WHEN `latest_status`.`CURRENT_CLOSING_TOPICS_STATUS` = 'closed' THEN timestampdiff(DAY,`a`.`INCOMING_DATE`,`processing`.`FINAL_REPLY_DATE`) ELSE NULL END AS `TOTAL_FOLLOWUP_PERIOD`, `rl`.`RESPONSE_LEVEL` AS `response_level` FROM ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((`inputs` `a` left join `sub_departments` `b` on(`a`.`SUB_DEPARTMENT_ID` = `b`.`SUB_DEPARTMENT_ID`)) left join `source_entities` `c` on(`a`.`SOURCE_ENTITY_ID` = `c`.`SOURCE_ENTITY_ID`)) left join `letter_type` `d` on(`a`.`LETTER_TYPE_ID` = `d`.`LETTER_TYPE_ID`)) left join `directions` `f` on(`a`.`DIRECTION_ID` = `f`.`DIRECTION_ID`)) left join `managers` `g` on(`a`.`MANAGER_ID` = `g`.`MANAGER_ID`)) left join `secretary` `h` on(`a`.`ENTRY_ID` = `h`.`ENTRY_ID`)) left join `users` `j` on(`h`.`USER_ID` = `j`.`USER_ID`)) left join `employee` `k` on(`a`.`EMPLOYEE_ID` = `k`.`EMPLOYEE_ID`)) left join `users` `m` on(`k`.`USER_ID` = `m`.`USER_ID`)) left join `letter_confirmation` `l` on(`a`.`INPUTS_ID` = `l`.`INPUTS_ID` and `l`.`CONFIRMATION_ID` = 1)) left join `letter_confirmation` `l1` on(`a`.`INPUTS_ID` = `l1`.`INPUTS_ID` and `l1`.`CONFIRMATION_ID` = 2)) left join `letter_confirmation` `l2` on(`a`.`INPUTS_ID` = `l2`.`INPUTS_ID` and `l2`.`CONFIRMATION_ID` = 3)) left join `letter_confirmation` `l3` on(`a`.`INPUTS_ID` = `l3`.`INPUTS_ID` and `l3`.`CONFIRMATION_ID` = 4)) left join `letter_confirmation` `l4` on(`a`.`INPUTS_ID` = `l4`.`INPUTS_ID` and `l4`.`CONFIRMATION_ID` = 5)) left join (select `ife`.`INPUTS_ID` AS `INPUTS_ID`,group_concat(`fe`.`ENTITY_NAME` order by `fe`.`ENTITY_NAME` ASC separator ', ') AS `followup_entities` from (`inputs_followup_entity` `ife` join `followup_entities` `fe` on(`ife`.`ENTITY_ID` = `fe`.`ENTITY_ID`)) group by `ife`.`INPUTS_ID`) `followup_data` on(`a`.`INPUTS_ID` = `followup_data`.`INPUTS_ID`)) left join `management` on(`management`.`INPUTS_ID` = `a`.`INPUTS_ID`)) left join `department_managers` on(`management`.`DM_ID` = `department_managers`.`DM_ID`)) left join `employee` on(`management`.`EMPLOYEE_ID` = `employee`.`EMPLOYEE_ID`)) left join `users` `dm_name` on(`department_managers`.`USER_ID` = `dm_name`.`USER_ID`)) left join `users` `employee_name` on(`employee`.`USER_ID` = `employee_name`.`USER_ID`)) left join `operations` on(`a`.`INPUTS_ID` = `operations`.`INPUTS_ID`)) left join `parliament_members` on(`operations`.`PARLIAMENT_MEMBER_ID` = `parliament_members`.`PARLIAMENT_MEMBER_ID`)) left join `senate_members` on(`operations`.`SENATE_MEMBER_ID` = `senate_members`.`SENATE_MEMBER_ID`)) left join `topic_type` on(`operations`.`TOPIC_TYPE_ID` = `topic_type`.`TOPIC_TYPE_ID`)) left join `topics_classification` on(`operations`.`TOPIC_CLASSIFICATION_ID` = `topics_classification`.`TOPIC_CLASSIFICATION_ID`)) left join `topics_scope` on(`topics_classification`.`TOPIC_SCOPE_ID` = `topics_scope`.`TOPIC_SCOPE_ID`)) left join `followup_entities` on(`operations`.`ENTITY_ID` = `followup_entities`.`ENTITY_ID`)) left join `processing_followup_procedure` `p1` on(`a`.`INPUTS_ID` = `p1`.`INPUTS_ID` and `p1`.`FOLLOWUP_PROCEDURE_ID` = 1)) left join `processing_followup_procedure` `p2` on(`a`.`INPUTS_ID` = `p2`.`INPUTS_ID` and `p2`.`FOLLOWUP_PROCEDURE_ID` = 2)) left join `processing_followup_procedure` `p3` on(`a`.`INPUTS_ID` = `p3`.`INPUTS_ID` and `p3`.`FOLLOWUP_PROCEDURE_ID` = 3)) left join `processing_followup_procedure` `p4` on(`a`.`INPUTS_ID` = `p4`.`INPUTS_ID` and `p4`.`FOLLOWUP_PROCEDURE_ID` = 4)) left join `processing_followup_procedure` `p5` on(`a`.`INPUTS_ID` = `p5`.`INPUTS_ID` and `p5`.`FOLLOWUP_PROCEDURE_ID` = 5)) left join `processing_followup_procedure` `p6` on(`a`.`INPUTS_ID` = `p6`.`INPUTS_ID` and `p6`.`FOLLOWUP_PROCEDURE_ID` = 6)) left join `processing_followup_procedure` `n1` on(`a`.`INPUTS_ID` = `n1`.`INPUTS_ID` and `n1`.`FOLLOWUP_PROCEDURE_ID` = 1)) left join `processing_followup_procedure` `n2` on(`a`.`INPUTS_ID` = `n2`.`INPUTS_ID` and `n2`.`FOLLOWUP_PROCEDURE_ID` = 2)) left join `processing_followup_procedure` `n3` on(`a`.`INPUTS_ID` = `n3`.`INPUTS_ID` and `n3`.`FOLLOWUP_PROCEDURE_ID` = 3)) left join `processing_followup_procedure` `n4` on(`a`.`INPUTS_ID` = `n4`.`INPUTS_ID` and `n4`.`FOLLOWUP_PROCEDURE_ID` = 4)) left join `processing_followup_procedure` `n5` on(`a`.`INPUTS_ID` = `n5`.`INPUTS_ID` and `n5`.`FOLLOWUP_PROCEDURE_ID` = 5)) left join `processing_followup_procedure` `n6` on(`a`.`INPUTS_ID` = `n6`.`INPUTS_ID` and `n6`.`FOLLOWUP_PROCEDURE_ID` = 6)) left join `processing_followup_status` `d1` on(`a`.`INPUTS_ID` = `d1`.`INPUTS_ID` and `d1`.`FOLLOWUP_STATUS_ORDER` = 1)) left join `followup_status` `fs1` on(`fs1`.`FOLLOWUP_STATUS_ID` = `d1`.`FOLLOWUP_STATUS_ID`)) left join `closing_topics_status` `ct1` on(`fs1`.`CT_STATUS_ID` = `ct1`.`CT_STATUS_ID`)) left join `processing_followup_status` `d2` on(`a`.`INPUTS_ID` = `d2`.`INPUTS_ID` and `d2`.`FOLLOWUP_STATUS_ORDER` = 2)) left join `followup_status` `fs2` on(`fs2`.`FOLLOWUP_STATUS_ID` = `d2`.`FOLLOWUP_STATUS_ID`)) left join `closing_topics_status` `ct2` on(`fs2`.`CT_STATUS_ID` = `ct2`.`CT_STATUS_ID`)) left join `processing_followup_status` `d3` on(`a`.`INPUTS_ID` = `d3`.`INPUTS_ID` and `d3`.`FOLLOWUP_STATUS_ORDER` = 3)) left join `followup_status` `fs3` on(`fs3`.`FOLLOWUP_STATUS_ID` = `d3`.`FOLLOWUP_STATUS_ID`)) left join `closing_topics_status` `ct3` on(`fs3`.`CT_STATUS_ID` = `ct3`.`CT_STATUS_ID`)) left join `processing_followup_status` `d4` on(`a`.`INPUTS_ID` = `d4`.`INPUTS_ID` and `d4`.`FOLLOWUP_STATUS_ORDER` = 4)) left join `followup_status` `fs4` on(`fs4`.`FOLLOWUP_STATUS_ID` = `d4`.`FOLLOWUP_STATUS_ID`)) left join `closing_topics_status` `ct4` on(`fs4`.`CT_STATUS_ID` = `ct4`.`CT_STATUS_ID`)) left join `processing_followup_status` `d5` on(`a`.`INPUTS_ID` = `d5`.`INPUTS_ID` and `d5`.`FOLLOWUP_STATUS_ORDER` = 5)) left join `followup_status` `fs5` on(`fs5`.`FOLLOWUP_STATUS_ID` = `d5`.`FOLLOWUP_STATUS_ID`)) left join `closing_topics_status` `ct5` on(`fs5`.`CT_STATUS_ID` = `ct5`.`CT_STATUS_ID`)) left join `processing_followup_status` `d6` on(`a`.`INPUTS_ID` = `d6`.`INPUTS_ID` and `d6`.`FOLLOWUP_STATUS_ORDER` = 6)) left join `followup_status` `fs6` on(`fs6`.`FOLLOWUP_STATUS_ID` = `d6`.`FOLLOWUP_STATUS_ID`)) left join `closing_topics_status` `ct6` on(`fs6`.`CT_STATUS_ID` = `ct6`.`CT_STATUS_ID`)) left join `processing` on(`a`.`INPUTS_ID` = `processing`.`INPUTS_ID`)) left join (select `processing_followup_status`.`INPUTS_ID` AS `INPUTS_ID`,`followup_status`.`FOLLOWUP_STATUS` AS `CURRENT_FOLLOWUP_STATUS`,`processing_followup_status`.`FOLLOWUP_STATUS_DATE` AS `CURRENT_FOLLOWUP_STATUS_DATE`,`closing_topics_status`.`CT_STATUS` AS `CURRENT_CLOSING_TOPICS_STATUS` from ((`processing_followup_status` join `followup_status` on(`processing_followup_status`.`FOLLOWUP_STATUS_ID` = `followup_status`.`FOLLOWUP_STATUS_ID`)) join `closing_topics_status` on(`followup_status`.`CT_STATUS_ID` = `closing_topics_status`.`CT_STATUS_ID`)) where (`processing_followup_status`.`INPUTS_ID`,`processing_followup_status`.`FOLLOWUP_STATUS_DATE`) in (select `processing_followup_status`.`INPUTS_ID`,max(`processing_followup_status`.`FOLLOWUP_STATUS_DATE`) from `processing_followup_status` group by `processing_followup_status`.`INPUTS_ID`)) `latest_status` on(`a`.`INPUTS_ID` = `latest_status`.`INPUTS_ID`)) left join `response_level` `rl` on(`processing`.`RESPONSE_LEVEL_ID` = `rl`.`RESPONSE_LEVEL_ID`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `closing_topics_status`
--
ALTER TABLE `closing_topics_status`
  ADD PRIMARY KEY (`CT_STATUS_ID`),
  ADD KEY `CT_STATUS` (`CT_STATUS`);

--
-- Indexes for table `confirmation_status`
--
ALTER TABLE `confirmation_status`
  ADD PRIMARY KEY (`CONFIRMATION_ID`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`DEPARTMENT_ID`),
  ADD KEY `FK_SECTOR_DEPARTMENT_ID` (`SECTOR_ID`),
  ADD KEY `DEPARTMENT_NAME` (`DEPARTMENT_NAME`);

--
-- Indexes for table `department_managers`
--
ALTER TABLE `department_managers`
  ADD PRIMARY KEY (`DM_ID`),
  ADD KEY `FK_DEPARTMENT_MANAGERS_USER_ID` (`USER_ID`);

--
-- Indexes for table `directions`
--
ALTER TABLE `directions`
  ADD PRIMARY KEY (`DIRECTION_ID`),
  ADD KEY `DIRECTION_TYPE` (`DIRECTION_TYPE`);

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`EMPLOYEE_ID`),
  ADD KEY `FK_EMPLOYEE_USER_ID` (`USER_ID`);

--
-- Indexes for table `followup_entities`
--
ALTER TABLE `followup_entities`
  ADD PRIMARY KEY (`ENTITY_ID`),
  ADD KEY `ENTITY_NAME` (`ENTITY_NAME`);

--
-- Indexes for table `followup_logs`
--
ALTER TABLE `followup_logs`
  ADD PRIMARY KEY (`LOG_ID`),
  ADD KEY `FK_FOLLOWUP_LOGS_INPUTS_ID` (`INPUTS_ID`),
  ADD KEY `FK_FOLLOWUP_LOGS_OUTPUTS_ID` (`OUTPUTS_ID`),
  ADD KEY `FK_FOLLOWUP_LOGS_USER_ID` (`USER_ID`),
  ADD KEY `FK_FOLLOWUP_LOGS_ROLE_ID` (`ROLE_ID`);

--
-- Indexes for table `followup_procedures`
--
ALTER TABLE `followup_procedures`
  ADD PRIMARY KEY (`FOLLOWUP_PROCEDURE_ID`),
  ADD KEY `FOLLOWUP_PROCEDURE` (`FOLLOWUP_PROCEDURE`);

--
-- Indexes for table `followup_responsibles`
--
ALTER TABLE `followup_responsibles`
  ADD PRIMARY KEY (`RESPONSIBLE_ID`),
  ADD KEY `FK_FOLLOWUP_RESPONSIBLES_ENTITY_ID` (`ENTITY_ID`),
  ADD KEY `FK_FOLLOWUP_RESPONSIBLES_SUB_DEPARTMENT_ID` (`SUB_DEPARTMENT_ID`);

--
-- Indexes for table `followup_status`
--
ALTER TABLE `followup_status`
  ADD PRIMARY KEY (`FOLLOWUP_STATUS_ID`),
  ADD KEY `FK_FOLLOWUP_STATUS_CT_STATUS_ID` (`CT_STATUS_ID`),
  ADD KEY `FOLLOWUP_STATUS` (`FOLLOWUP_STATUS`);

--
-- Indexes for table `inputs`
--
ALTER TABLE `inputs`
  ADD PRIMARY KEY (`INPUTS_ID`),
  ADD KEY `FK_INPUTS_SUB_DEPARTMENT_ID` (`SUB_DEPARTMENT_ID`),
  ADD KEY `FK_INPUTS_ENTRY_ID` (`ENTRY_ID`),
  ADD KEY `FK_INPUTS_SOURCE_ENTITY_ID` (`SOURCE_ENTITY_ID`),
  ADD KEY `FK_INPUTS_LETTER_TYPE_ID` (`LETTER_TYPE_ID`),
  ADD KEY `FK_INPUTS_DIRECTION_ID` (`DIRECTION_ID`),
  ADD KEY `FK_INPUTS_MANAGER_ID` (`MANAGER_ID`),
  ADD KEY `FK_INPUTS_EMPLOYEE_ID` (`EMPLOYEE_ID`);

--
-- Indexes for table `inputs_followup_entity`
--
ALTER TABLE `inputs_followup_entity`
  ADD PRIMARY KEY (`INPUTS_ID`,`ENTITY_ID`),
  ADD KEY `FK_INPUTS_FOLLOWUP_ENTITY_ENTITY_ID` (`ENTITY_ID`);

--
-- Indexes for table `letter_confirmation`
--
ALTER TABLE `letter_confirmation`
  ADD PRIMARY KEY (`INPUTS_ID`,`CONFIRMATION_ORDER`),
  ADD KEY `FK_LETTER_CONFIRMATION_USER_ID` (`USER_ID`),
  ADD KEY `FK_LETTER_CONFIRMATION_ROLE_ID` (`ROLE_ID`),
  ADD KEY `FK_LETTER_CONFIRMATION_CONFIRMATION_ID` (`CONFIRMATION_ID`);

--
-- Indexes for table `letter_type`
--
ALTER TABLE `letter_type`
  ADD PRIMARY KEY (`LETTER_TYPE_ID`),
  ADD KEY `LETTER_TYPE` (`LETTER_TYPE`);

--
-- Indexes for table `management`
--
ALTER TABLE `management`
  ADD PRIMARY KEY (`M_LETTER_ID`),
  ADD KEY `FK_MANAGEMENT_INPUTS_ID` (`INPUTS_ID`),
  ADD KEY `FK_MANAGEMENT_DM_ID` (`DM_ID`),
  ADD KEY `FK_MANAGEMENT_EMPLOYEE_ID` (`EMPLOYEE_ID`),
  ADD KEY `FK_MANAGEMENT_OUTPUTS_ID` (`OUTPUTS_ID`);

--
-- Indexes for table `managers`
--
ALTER TABLE `managers`
  ADD PRIMARY KEY (`MANAGER_ID`),
  ADD KEY `FK_MANAGERS_USER_ID` (`USER_ID`);

--
-- Indexes for table `operations`
--
ALTER TABLE `operations`
  ADD PRIMARY KEY (`O_LETTER_ID`),
  ADD KEY `FK_OPERATIONS_M_LETTER_ID` (`M_LETTER_ID`),
  ADD KEY `FK_OPERATIONS_INPUTS_ID` (`INPUTS_ID`),
  ADD KEY `FK_OPERATIONS_EMPLOYEE_ID` (`EMPLOYEE_ID`),
  ADD KEY `FK_OPERATIONS_PARLIAMENT_MEMBER_ID` (`PARLIAMENT_MEMBER_ID`),
  ADD KEY `FK_OPERATIONS_SENATE_MEMBER_ID` (`SENATE_MEMBER_ID`),
  ADD KEY `FK_OPERATIONS_TOPIC_TYPE_ID` (`TOPIC_TYPE_ID`),
  ADD KEY `FK_OPERATIONS_TOPIC_CLASSIFICATION_ID` (`TOPIC_CLASSIFICATION_ID`),
  ADD KEY `FK_OPERATIONS_TOPIC_SCOPE_ID` (`TOPIC_SCOPE_ID`),
  ADD KEY `FK_OPERATIONS_ENTITY_ID` (`ENTITY_ID`),
  ADD KEY `FK_OPERATIONS_OUTPUTS_ID` (`OUTPUTS_ID`);

--
-- Indexes for table `outputs`
--
ALTER TABLE `outputs`
  ADD PRIMARY KEY (`OUTPUTS_ID`),
  ADD KEY `FK_OUTPUTS_SUB_DEPARTMENT_ID` (`SUB_DEPARTMENT_ID`),
  ADD KEY `FK_OUTPUTS_ENTRY_ID` (`ENTRY_ID`),
  ADD KEY `FK_OUTPUTS_SOURCE_ENTITY_ID` (`SOURCE_ENTITY_ID`),
  ADD KEY `FK_OUTPUTS_LETTER_TYPE_ID` (`LETTER_TYPE_ID`),
  ADD KEY `FK_OUTPUTS_DIRECTION_ID` (`DIRECTION_ID`),
  ADD KEY `FK_OUTPUTS_MANAGER_ID` (`MANAGER_ID`);

--
-- Indexes for table `outputs_followup_entity`
--
ALTER TABLE `outputs_followup_entity`
  ADD PRIMARY KEY (`OUTPUTS_ID`,`ENTITY_ID`),
  ADD KEY `FK_OUTPUTS_FOLLOWUP_ENTITY_ENTITY_ID` (`ENTITY_ID`);

--
-- Indexes for table `o_letter_confirmation`
--
ALTER TABLE `o_letter_confirmation`
  ADD PRIMARY KEY (`OUTPUTS_ID`,`CONFIRMATION_ORDER`),
  ADD KEY `FK_O_LETTER_CONFIRMATION_USER_ID` (`USER_ID`),
  ADD KEY `FK_O_LETTER_CONFIRMATION_ROLE_ID` (`ROLE_ID`),
  ADD KEY `FK_O_LETTER_CONFIRMATION_CONFIRMATION_ID` (`CONFIRMATION_ID`);

--
-- Indexes for table `parliament_members`
--
ALTER TABLE `parliament_members`
  ADD PRIMARY KEY (`PARLIAMENT_MEMBER_ID`),
  ADD KEY `PARLIAMENT_MEMBER_NAME` (`PARLIAMENT_MEMBER_NAME`,`NICKNAME`);

--
-- Indexes for table `processing`
--
ALTER TABLE `processing`
  ADD PRIMARY KEY (`P_LETTER_ID`),
  ADD KEY `FK_PROCESSING_O_LETTER_ID` (`O_LETTER_ID`),
  ADD KEY `FK_PROCESSING_M_LETTER_ID` (`M_LETTER_ID`),
  ADD KEY `FK_PROCESSING_INPUTS_ID` (`INPUTS_ID`),
  ADD KEY `FK_PROCESSING_OUTPUTS_ID` (`OUTPUTS_ID`),
  ADD KEY `FK_PROCESSING_EMPLOYEE_ID` (`EMPLOYEE_ID`),
  ADD KEY `FK_PROCESSING_RESPONSE_LEVEL_ID` (`RESPONSE_LEVEL_ID`),
  ADD KEY `FK_CURRENT_CLOSING-STATUS_ID` (`CUREENT_CLOSING_TOPICS_STATUS_ID`) USING BTREE;

--
-- Indexes for table `processing_followup_procedure`
--
ALTER TABLE `processing_followup_procedure`
  ADD PRIMARY KEY (`INPUTS_ID`,`PROCEDURE_ORDER`),
  ADD KEY `FK_PROCESSING_FOLLOWUP_PROCEDURE_FOLLOWUP_PROCEDURE_ID` (`FOLLOWUP_PROCEDURE_ID`);

--
-- Indexes for table `processing_followup_status`
--
ALTER TABLE `processing_followup_status`
  ADD PRIMARY KEY (`INPUTS_ID`,`FOLLOWUP_STATUS_ORDER`) USING BTREE,
  ADD KEY `FK_PROCESSING_FOLLOWUP_STATUS_FOLLOWUP_STATUS_ID` (`FOLLOWUP_STATUS_ID`);

--
-- Indexes for table `response_level`
--
ALTER TABLE `response_level`
  ADD PRIMARY KEY (`RESPONSE_LEVEL_ID`),
  ADD KEY `RESPONSE_LEVEL` (`RESPONSE_LEVEL`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`ROLE_ID`);

--
-- Indexes for table `role_confirmation_permissions`
--
ALTER TABLE `role_confirmation_permissions`
  ADD PRIMARY KEY (`ROLE_ID`,`CONFIRMATION_ID`),
  ADD KEY `FK_RCP_CONFIRMATION` (`CONFIRMATION_ID`);

--
-- Indexes for table `secretary`
--
ALTER TABLE `secretary`
  ADD PRIMARY KEY (`ENTRY_ID`),
  ADD KEY `FK_SECRETARY_USER_ID` (`USER_ID`);

--
-- Indexes for table `sector`
--
ALTER TABLE `sector`
  ADD PRIMARY KEY (`SECTOR_ID`),
  ADD KEY `SECTOR_NAME` (`SECTOR_NAME`);

--
-- Indexes for table `senate_members`
--
ALTER TABLE `senate_members`
  ADD PRIMARY KEY (`SENATE_MEMBER_ID`),
  ADD KEY `SENATE_MEMBER_NAME` (`SENATE_MEMBER_NAME`,`NICKNAME`);

--
-- Indexes for table `source_entities`
--
ALTER TABLE `source_entities`
  ADD PRIMARY KEY (`SOURCE_ENTITY_ID`),
  ADD KEY `FK_SOURCE_ENTITIES_SUB_DEPARTMENT_ID` (`SUB_DEPARTMENT_ID`),
  ADD KEY `SOURCE_ENTITY_NAME` (`SOURCE_ENTITY_NAME`);

--
-- Indexes for table `sub_departments`
--
ALTER TABLE `sub_departments`
  ADD PRIMARY KEY (`SUB_DEPARTMENT_ID`),
  ADD KEY `FK_SUB_DEPARTMENTS_DEPARTMENT_ID` (`DEPARTMENT_ID`),
  ADD KEY `SUB_DEPARTMENT_NAME` (`SUB_DEPARTMENT_NAME`);

--
-- Indexes for table `topics_classification`
--
ALTER TABLE `topics_classification`
  ADD PRIMARY KEY (`TOPIC_CLASSIFICATION_ID`),
  ADD KEY `FK_TOPICS_CLASSIFICATION_TOPIC_SCOPE_ID` (`TOPIC_SCOPE_ID`),
  ADD KEY `TOPIC_CLASSIFICATION` (`TOPIC_CLASSIFICATION`);

--
-- Indexes for table `topics_scope`
--
ALTER TABLE `topics_scope`
  ADD PRIMARY KEY (`TOPIC_SCOPE_ID`),
  ADD KEY `TOPIC_SCOPE` (`TOPIC_SCOPE`);

--
-- Indexes for table `topic_type`
--
ALTER TABLE `topic_type`
  ADD PRIMARY KEY (`TOPIC_TYPE_ID`),
  ADD KEY `TOPIC_TYPE` (`TOPIC_TYPE`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`USER_ID`),
  ADD KEY `FK_USERS_ROLE_ID` (`ROLE_ID`),
  ADD KEY `FK_USERS_SUB_DEPARTMENT_ID` (`SUB_DEPARTMENT_ID`),
  ADD KEY `USER_NAME` (`USER_NAME`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `followup_logs`
--
ALTER TABLE `followup_logs`
  MODIFY `LOG_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `inputs`
--
ALTER TABLE `inputs`
  MODIFY `INPUTS_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=102;

--
-- AUTO_INCREMENT for table `management`
--
ALTER TABLE `management`
  MODIFY `M_LETTER_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=202;

--
-- AUTO_INCREMENT for table `operations`
--
ALTER TABLE `operations`
  MODIFY `O_LETTER_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=202;

--
-- AUTO_INCREMENT for table `outputs`
--
ALTER TABLE `outputs`
  MODIFY `OUTPUTS_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=202;

--
-- AUTO_INCREMENT for table `processing`
--
ALTER TABLE `processing`
  MODIFY `P_LETTER_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=202;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `departments`
--
ALTER TABLE `departments`
  ADD CONSTRAINT `FK_SECTOR_DEPARTMENT_ID` FOREIGN KEY (`SECTOR_ID`) REFERENCES `sector` (`SECTOR_ID`);

--
-- Constraints for table `department_managers`
--
ALTER TABLE `department_managers`
  ADD CONSTRAINT `FK_DEPARTMENT_MANAGERS_USER_ID` FOREIGN KEY (`USER_ID`) REFERENCES `users` (`USER_ID`);

--
-- Constraints for table `employee`
--
ALTER TABLE `employee`
  ADD CONSTRAINT `FK_EMPLOYEE_USER_ID` FOREIGN KEY (`USER_ID`) REFERENCES `users` (`USER_ID`);

--
-- Constraints for table `followup_logs`
--
ALTER TABLE `followup_logs`
  ADD CONSTRAINT `FK_FOLLOWUP_LOGS_INPUTS_ID` FOREIGN KEY (`INPUTS_ID`) REFERENCES `inputs` (`INPUTS_ID`),
  ADD CONSTRAINT `FK_FOLLOWUP_LOGS_OUTPUTS_ID` FOREIGN KEY (`OUTPUTS_ID`) REFERENCES `outputs` (`OUTPUTS_ID`),
  ADD CONSTRAINT `FK_FOLLOWUP_LOGS_ROLE_ID` FOREIGN KEY (`ROLE_ID`) REFERENCES `roles` (`ROLE_ID`),
  ADD CONSTRAINT `FK_FOLLOWUP_LOGS_USER_ID` FOREIGN KEY (`USER_ID`) REFERENCES `users` (`USER_ID`);

--
-- Constraints for table `followup_responsibles`
--
ALTER TABLE `followup_responsibles`
  ADD CONSTRAINT `FK_FOLLOWUP_RESPONSIBLES_ENTITY_ID` FOREIGN KEY (`ENTITY_ID`) REFERENCES `followup_entities` (`ENTITY_ID`),
  ADD CONSTRAINT `FK_FOLLOWUP_RESPONSIBLES_SUB_DEPARTMENT_ID` FOREIGN KEY (`SUB_DEPARTMENT_ID`) REFERENCES `sub_departments` (`SUB_DEPARTMENT_ID`);

--
-- Constraints for table `followup_status`
--
ALTER TABLE `followup_status`
  ADD CONSTRAINT `FK_FOLLOWUP_STATUS_CT_STATUS_ID` FOREIGN KEY (`CT_STATUS_ID`) REFERENCES `closing_topics_status` (`CT_STATUS_ID`);

--
-- Constraints for table `inputs`
--
ALTER TABLE `inputs`
  ADD CONSTRAINT `FK_INPUTS_DIRECTION_ID` FOREIGN KEY (`DIRECTION_ID`) REFERENCES `directions` (`DIRECTION_ID`),
  ADD CONSTRAINT `FK_INPUTS_EMPLOYEE_ID` FOREIGN KEY (`EMPLOYEE_ID`) REFERENCES `employee` (`EMPLOYEE_ID`),
  ADD CONSTRAINT `FK_INPUTS_ENTRY_ID` FOREIGN KEY (`ENTRY_ID`) REFERENCES `secretary` (`ENTRY_ID`),
  ADD CONSTRAINT `FK_INPUTS_LETTER_TYPE_ID` FOREIGN KEY (`LETTER_TYPE_ID`) REFERENCES `letter_type` (`LETTER_TYPE_ID`),
  ADD CONSTRAINT `FK_INPUTS_MANAGER_ID` FOREIGN KEY (`MANAGER_ID`) REFERENCES `managers` (`MANAGER_ID`),
  ADD CONSTRAINT `FK_INPUTS_SOURCE_ENTITY_ID` FOREIGN KEY (`SOURCE_ENTITY_ID`) REFERENCES `source_entities` (`SOURCE_ENTITY_ID`),
  ADD CONSTRAINT `FK_INPUTS_SUB_DEPARTMENT_ID` FOREIGN KEY (`SUB_DEPARTMENT_ID`) REFERENCES `sub_departments` (`SUB_DEPARTMENT_ID`),
  ADD CONSTRAINT `inputs_ibfk_1` FOREIGN KEY (`SUB_DEPARTMENT_ID`) REFERENCES `sub_departments` (`SUB_DEPARTMENT_ID`);

--
-- Constraints for table `inputs_followup_entity`
--
ALTER TABLE `inputs_followup_entity`
  ADD CONSTRAINT `FK_INPUTS_FOLLOWUP_ENTITY_ENTITY_ID` FOREIGN KEY (`ENTITY_ID`) REFERENCES `followup_entities` (`ENTITY_ID`),
  ADD CONSTRAINT `FK_INPUTS_FOLLOWUP_ENTITY_INPUTS_ID` FOREIGN KEY (`INPUTS_ID`) REFERENCES `inputs` (`INPUTS_ID`);

--
-- Constraints for table `letter_confirmation`
--
ALTER TABLE `letter_confirmation`
  ADD CONSTRAINT `FK_LETTER_CONFIRMATION_CONFIRMATION_ID` FOREIGN KEY (`CONFIRMATION_ID`) REFERENCES `confirmation_status` (`CONFIRMATION_ID`),
  ADD CONSTRAINT `FK_LETTER_CONFIRMATION_INPUTS_ID` FOREIGN KEY (`INPUTS_ID`) REFERENCES `inputs` (`INPUTS_ID`),
  ADD CONSTRAINT `FK_LETTER_CONFIRMATION_ROLE_ID` FOREIGN KEY (`ROLE_ID`) REFERENCES `roles` (`ROLE_ID`),
  ADD CONSTRAINT `FK_LETTER_CONFIRMATION_USER_ID` FOREIGN KEY (`USER_ID`) REFERENCES `users` (`USER_ID`);

--
-- Constraints for table `management`
--
ALTER TABLE `management`
  ADD CONSTRAINT `FK_MANAGEMENT_DM_ID` FOREIGN KEY (`DM_ID`) REFERENCES `department_managers` (`DM_ID`),
  ADD CONSTRAINT `FK_MANAGEMENT_EMPLOYEE_ID` FOREIGN KEY (`EMPLOYEE_ID`) REFERENCES `employee` (`EMPLOYEE_ID`),
  ADD CONSTRAINT `FK_MANAGEMENT_INPUTS_ID` FOREIGN KEY (`INPUTS_ID`) REFERENCES `inputs` (`INPUTS_ID`),
  ADD CONSTRAINT `FK_MANAGEMENT_OUTPUTS_ID` FOREIGN KEY (`OUTPUTS_ID`) REFERENCES `outputs` (`OUTPUTS_ID`);

--
-- Constraints for table `managers`
--
ALTER TABLE `managers`
  ADD CONSTRAINT `FK_MANAGERS_USER_ID` FOREIGN KEY (`USER_ID`) REFERENCES `users` (`USER_ID`);

--
-- Constraints for table `operations`
--
ALTER TABLE `operations`
  ADD CONSTRAINT `FK_OPERATIONS_EMPLOYEE_ID` FOREIGN KEY (`EMPLOYEE_ID`) REFERENCES `employee` (`EMPLOYEE_ID`),
  ADD CONSTRAINT `FK_OPERATIONS_ENTITY_ID` FOREIGN KEY (`ENTITY_ID`) REFERENCES `followup_entities` (`ENTITY_ID`),
  ADD CONSTRAINT `FK_OPERATIONS_INPUTS_ID` FOREIGN KEY (`INPUTS_ID`) REFERENCES `inputs` (`INPUTS_ID`),
  ADD CONSTRAINT `FK_OPERATIONS_M_LETTER_ID` FOREIGN KEY (`M_LETTER_ID`) REFERENCES `management` (`M_LETTER_ID`),
  ADD CONSTRAINT `FK_OPERATIONS_OUTPUTS_ID` FOREIGN KEY (`OUTPUTS_ID`) REFERENCES `outputs` (`OUTPUTS_ID`),
  ADD CONSTRAINT `FK_OPERATIONS_PARLIAMENT_MEMBER_ID` FOREIGN KEY (`PARLIAMENT_MEMBER_ID`) REFERENCES `parliament_members` (`PARLIAMENT_MEMBER_ID`),
  ADD CONSTRAINT `FK_OPERATIONS_SENATE_MEMBER_ID` FOREIGN KEY (`SENATE_MEMBER_ID`) REFERENCES `senate_members` (`SENATE_MEMBER_ID`),
  ADD CONSTRAINT `FK_OPERATIONS_TOPIC_CLASSIFICATION_ID` FOREIGN KEY (`TOPIC_CLASSIFICATION_ID`) REFERENCES `topics_classification` (`TOPIC_CLASSIFICATION_ID`),
  ADD CONSTRAINT `FK_OPERATIONS_TOPIC_SCOPE_ID` FOREIGN KEY (`TOPIC_SCOPE_ID`) REFERENCES `topics_scope` (`TOPIC_SCOPE_ID`),
  ADD CONSTRAINT `FK_OPERATIONS_TOPIC_TYPE_ID` FOREIGN KEY (`TOPIC_TYPE_ID`) REFERENCES `topic_type` (`TOPIC_TYPE_ID`);

--
-- Constraints for table `outputs`
--
ALTER TABLE `outputs`
  ADD CONSTRAINT `FK_OUTPUTS_DIRECTION_ID` FOREIGN KEY (`DIRECTION_ID`) REFERENCES `directions` (`DIRECTION_ID`),
  ADD CONSTRAINT `FK_OUTPUTS_ENTRY_ID` FOREIGN KEY (`ENTRY_ID`) REFERENCES `secretary` (`ENTRY_ID`),
  ADD CONSTRAINT `FK_OUTPUTS_LETTER_TYPE_ID` FOREIGN KEY (`LETTER_TYPE_ID`) REFERENCES `letter_type` (`LETTER_TYPE_ID`),
  ADD CONSTRAINT `FK_OUTPUTS_MANAGER_ID` FOREIGN KEY (`MANAGER_ID`) REFERENCES `managers` (`MANAGER_ID`),
  ADD CONSTRAINT `FK_OUTPUTS_SOURCE_ENTITY_ID` FOREIGN KEY (`SOURCE_ENTITY_ID`) REFERENCES `source_entities` (`SOURCE_ENTITY_ID`),
  ADD CONSTRAINT `FK_OUTPUTS_SUB_DEPARTMENT_ID` FOREIGN KEY (`SUB_DEPARTMENT_ID`) REFERENCES `sub_departments` (`SUB_DEPARTMENT_ID`);

--
-- Constraints for table `outputs_followup_entity`
--
ALTER TABLE `outputs_followup_entity`
  ADD CONSTRAINT `FK_OUTPUTS_FOLLOWUP_ENTITY_ENTITY_ID` FOREIGN KEY (`ENTITY_ID`) REFERENCES `followup_entities` (`ENTITY_ID`),
  ADD CONSTRAINT `FK_OUTPUTS_FOLLOWUP_ENTITY_OUTPUTS_ID` FOREIGN KEY (`OUTPUTS_ID`) REFERENCES `outputs` (`OUTPUTS_ID`);

--
-- Constraints for table `o_letter_confirmation`
--
ALTER TABLE `o_letter_confirmation`
  ADD CONSTRAINT `FK_O_LETTER_CONFIRMATION_CONFIRMATION_ID` FOREIGN KEY (`CONFIRMATION_ID`) REFERENCES `confirmation_status` (`CONFIRMATION_ID`),
  ADD CONSTRAINT `FK_O_LETTER_CONFIRMATION_OUTPUTS_ID` FOREIGN KEY (`OUTPUTS_ID`) REFERENCES `outputs` (`OUTPUTS_ID`),
  ADD CONSTRAINT `FK_O_LETTER_CONFIRMATION_ROLE_ID` FOREIGN KEY (`ROLE_ID`) REFERENCES `roles` (`ROLE_ID`),
  ADD CONSTRAINT `FK_O_LETTER_CONFIRMATION_USER_ID` FOREIGN KEY (`USER_ID`) REFERENCES `users` (`USER_ID`);

--
-- Constraints for table `processing`
--
ALTER TABLE `processing`
  ADD CONSTRAINT `FK_PROCESSING_CT_STATUS_ID` FOREIGN KEY (`CUREENT_CLOSING_TOPICS_STATUS_ID`) REFERENCES `closing_topics_status` (`CT_STATUS_ID`),
  ADD CONSTRAINT `FK_PROCESSING_EMPLOYEE_ID` FOREIGN KEY (`EMPLOYEE_ID`) REFERENCES `employee` (`EMPLOYEE_ID`),
  ADD CONSTRAINT `FK_PROCESSING_INPUTS_ID` FOREIGN KEY (`INPUTS_ID`) REFERENCES `inputs` (`INPUTS_ID`),
  ADD CONSTRAINT `FK_PROCESSING_M_LETTER_ID` FOREIGN KEY (`M_LETTER_ID`) REFERENCES `management` (`M_LETTER_ID`),
  ADD CONSTRAINT `FK_PROCESSING_OUTPUTS_ID` FOREIGN KEY (`OUTPUTS_ID`) REFERENCES `outputs` (`OUTPUTS_ID`),
  ADD CONSTRAINT `FK_PROCESSING_O_LETTER_ID` FOREIGN KEY (`O_LETTER_ID`) REFERENCES `operations` (`O_LETTER_ID`),
  ADD CONSTRAINT `FK_PROCESSING_RESPONSE_LEVEL_ID` FOREIGN KEY (`RESPONSE_LEVEL_ID`) REFERENCES `response_level` (`RESPONSE_LEVEL_ID`);

--
-- Constraints for table `processing_followup_procedure`
--
ALTER TABLE `processing_followup_procedure`
  ADD CONSTRAINT `FK_PROCESSING_FOLLOWUP_PROCEDURE_FOLLOWUP_PROCEDURE_ID` FOREIGN KEY (`FOLLOWUP_PROCEDURE_ID`) REFERENCES `followup_procedures` (`FOLLOWUP_PROCEDURE_ID`),
  ADD CONSTRAINT `FK_PROCESSING_FOLLOWUP_PROCEDURE_P_LETTER_ID` FOREIGN KEY (`INPUTS_ID`) REFERENCES `inputs` (`INPUTS_ID`);

--
-- Constraints for table `processing_followup_status`
--
ALTER TABLE `processing_followup_status`
  ADD CONSTRAINT `FK_PROCESSING_FOLLOWUP_STATUS_FOLLOWUP_STATUS_ID` FOREIGN KEY (`FOLLOWUP_STATUS_ID`) REFERENCES `followup_status` (`FOLLOWUP_STATUS_ID`),
  ADD CONSTRAINT `FK_PROCESSING_FOLLOWUP_STATUS_P_LETTER_ID` FOREIGN KEY (`INPUTS_ID`) REFERENCES `inputs` (`INPUTS_ID`);

--
-- Constraints for table `role_confirmation_permissions`
--
ALTER TABLE `role_confirmation_permissions`
  ADD CONSTRAINT `FK_RCP_CONFIRMATION` FOREIGN KEY (`CONFIRMATION_ID`) REFERENCES `confirmation_status` (`CONFIRMATION_ID`),
  ADD CONSTRAINT `FK_RCP_ROLE` FOREIGN KEY (`ROLE_ID`) REFERENCES `roles` (`ROLE_ID`);

--
-- Constraints for table `secretary`
--
ALTER TABLE `secretary`
  ADD CONSTRAINT `FK_SECRETARY_USER_ID` FOREIGN KEY (`USER_ID`) REFERENCES `users` (`USER_ID`);

--
-- Constraints for table `source_entities`
--
ALTER TABLE `source_entities`
  ADD CONSTRAINT `FK_SOURCE_ENTITIES_SUB_DEPARTMENT_ID` FOREIGN KEY (`SUB_DEPARTMENT_ID`) REFERENCES `sub_departments` (`SUB_DEPARTMENT_ID`);

--
-- Constraints for table `sub_departments`
--
ALTER TABLE `sub_departments`
  ADD CONSTRAINT `FK_SUB_DEPARTMENTS_DEPARTMENT_ID` FOREIGN KEY (`DEPARTMENT_ID`) REFERENCES `departments` (`DEPARTMENT_ID`);

--
-- Constraints for table `topics_classification`
--
ALTER TABLE `topics_classification`
  ADD CONSTRAINT `FK_TOPICS_CLASSIFICATION_TOPIC_SCOPE_ID` FOREIGN KEY (`TOPIC_SCOPE_ID`) REFERENCES `topics_scope` (`TOPIC_SCOPE_ID`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `FK_USERS_ROLE_ID` FOREIGN KEY (`ROLE_ID`) REFERENCES `roles` (`ROLE_ID`),
  ADD CONSTRAINT `FK_USERS_SUB_DEPARTMENT_ID` FOREIGN KEY (`SUB_DEPARTMENT_ID`) REFERENCES `sub_departments` (`SUB_DEPARTMENT_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
