-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 09, 2025 at 04:08 AM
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
-- Database: `pntc.net`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id_cart` int(11) NOT NULL,
  `amount` int(11) NOT NULL,
  `id_f` int(11) NOT NULL,
  `id_cus` int(11) NOT NULL,
  `id_rest` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `code_discount`
--

CREATE TABLE `code_discount` (
  `id_code` int(11) NOT NULL,
  `code` varchar(100) NOT NULL,
  `price` int(11) NOT NULL,
  `id_admin` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `code_discount`
--

INSERT INTO `code_discount` (`id_code`, `code`, `price`, `id_admin`) VALUES
(1, 'PNTC', 10, 5);

-- --------------------------------------------------------

--
-- Table structure for table `food`
--

CREATE TABLE `food` (
  `id_f` int(11) NOT NULL,
  `name_f` varchar(100) NOT NULL,
  `price_f` int(11) NOT NULL,
  `discount_f` int(11) NOT NULL,
  `img_f` varchar(100) NOT NULL,
  `id_rest` int(11) NOT NULL,
  `type_f` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `food`
--

INSERT INTO `food` (`id_f`, `name_f`, `price_f`, `discount_f`, `img_f`, `id_rest`, `type_f`) VALUES
(2, 'กระเพรา', 50, 10, '953492578.jpeg', 1, 2),
(3, 'นมชมพู', 20, 0, '541436103.jpeg', 1, 1),
(4, 'ชาเย็น', 20, 0, '119499933.jpeg', 1, 1),
(5, 'ราดหน้า', 60, 5, '455281981.jpg', 1, 2),
(6, 'กาแฟดำ', 50, 10, '302663796.jpeg', 2, 4),
(7, 'น้ำส้ม', 30, 0, '340304911.jpg', 2, 4),
(8, 'ข้าวผัด', 50, 5, '510110514.jpg', 2, 5),
(9, 'แก้งส้ม', 50, 0, '1086532344.jpg', 2, 5),
(10, 'testy', 123, 1, 'default.png', 3, 6),
(12, '123', 123, 1, 'default.png', 4, 8);

-- --------------------------------------------------------

--
-- Table structure for table `orderd`
--

CREATE TABLE `orderd` (
  `id_or` int(11) NOT NULL,
  `status_or` int(11) NOT NULL DEFAULT 0,
  `status_pay` int(11) NOT NULL DEFAULT 0,
  `time` date NOT NULL DEFAULT current_timestamp(),
  `total` float NOT NULL,
  `dis` int(11) NOT NULL DEFAULT 0,
  `id_sen` int(11) DEFAULT NULL,
  `id_cus` int(11) NOT NULL,
  `id_rest` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orderd`
--

INSERT INTO `orderd` (`id_or`, `status_or`, `status_pay`, `time`, `total`, `dis`, `id_sen`, `id_cus`, `id_rest`) VALUES
(34145788, 0, 0, '2025-02-28', 2313.63, 23, NULL, 9, 3),
(64788477, 4, 1, '2025-02-28', 117, 13, 4, 9, 1),
(273961089, 4, 1, '2025-02-12', 54, 6, 4, 6, 1),
(297872803, 0, 0, '2025-02-28', 24354, 246, NULL, 9, 3),
(369085053, 4, 1, '2025-02-12', 80.1, 9, 4, 3, 1),
(741708435, 3, 0, '2025-02-11', 40.5, 5, 4, 3, 1),
(768638858, 4, 1, '2025-02-12', 121.77, 1, 4, 3, 5),
(832425845, 4, 1, '2025-02-12', 121.77, 1, 4, 3, 4),
(1103496100, 0, 0, '2025-02-28', 365.31, 4, NULL, 9, 3),
(1214164901, 4, 1, '2025-02-12', 121.77, 1, 4, 3, 3),
(1240161905, 0, 0, '2025-02-28', 121.77, 1, NULL, 9, 3),
(1378014614, 4, 1, '2025-02-12', 57, 3, 4, 3, 1),
(1475243150, 4, 1, '2025-02-12', 45, 5, 4, 3, 2),
(1769329737, 0, 0, '2025-02-28', 1217700, 12300, NULL, 9, 3);

-- --------------------------------------------------------

--
-- Table structure for table `order_detail`
--

CREATE TABLE `order_detail` (
  `id_or` int(11) NOT NULL,
  `id_f` int(11) NOT NULL,
  `sum` float NOT NULL,
  `discount` float NOT NULL,
  `amount` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_detail`
--

INSERT INTO `order_detail` (`id_or`, `id_f`, `sum`, `discount`, `amount`) VALUES
(741708435, 2, 45, 5, 1),
(369085053, 3, 44, 6, 1),
(369085053, 2, 45, 5, 1),
(1475243150, 6, 45, 5, 1),
(1378014614, 5, 57, 3, 1),
(1214164901, 10, 121.77, 1.23, 1),
(832425845, 12, 121.77, 1.23, 1),
(273961089, 3, 40, 0, 2),
(273961089, 4, 20, 0, 1),
(64788477, 3, 40, 0, 2),
(64788477, 2, 90, 10, 2),
(1240161905, 10, 121.77, 1.23, 1),
(1103496100, 10, 365.31, 3.69, 3),
(34145788, 10, 2313.63, 23.37, 19),
(297872803, 10, 24354, 246, 200),
(1769329737, 10, 1217700, 12300, 10000);

-- --------------------------------------------------------

--
-- Table structure for table `rest`
--

CREATE TABLE `rest` (
  `id_rest` int(11) NOT NULL,
  `username_rest` varchar(100) NOT NULL,
  `password_rest` varchar(100) NOT NULL,
  `name_rest` varchar(100) NOT NULL,
  `address_rest` varchar(100) NOT NULL,
  `phone_rest` varchar(100) NOT NULL,
  `img_rest` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL DEFAULT 'new',
  `status_rest` int(11) NOT NULL DEFAULT 0,
  `type_rest` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rest`
--

INSERT INTO `rest` (`id_rest`, `username_rest`, `password_rest`, `name_rest`, `address_rest`, `phone_rest`, `img_rest`, `status`, `status_rest`, `type_rest`) VALUES
(1, 'r', '1234', 'ร้านตามใจสั่ง', '140/7', '0635566894', '1978053362.jpg', 'old', 1, 1),
(2, 'r1', 'r1', 'ร้านกินยัง', '154/4', '0452133658', '1873261115.jpg', 'new', 1, 1),
(3, 'r2', 'r2', 'ร้านหัวโคง', '168/33', '02333115465', '1403053371.jpg', 'new', 1, 1),
(4, 'r4', 'r4', 'ร้านนิวโภชณา', '124/1', '09663568564', '1954755826.jpg', 'new', 1, 1),
(5, 'r3', 'r3', 'ร้านบรรยากาศ', '453/13', '069468498', '782437560.jpg', 'new', 1, 1),
(6, 'r5', 'r5', 'chen restorent', '154/56', '0124527885', '318479323.jpg', 'new', 1, 2),
(7, 'r6', 'r6', 'six rest', '154/163', '0683544582', '1025242381.jpg', 'new', 1, 2),
(8, 'r7', 'r7', 'jarka dinner', '154/78', '04245468685', '1714523503.jpg', 'new', 1, 2),
(9, 'r8', 'r8', 'indomie rest', '132/98', '07586854242', '222375241.jpg', 'new', 1, 2),
(10, 'r9', 'r9', 'fusionflame', '175/265', '09886828688', '1364390169.jpg', 'new', 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `review`
--

CREATE TABLE `review` (
  `id_re` int(11) NOT NULL,
  `comment` varchar(100) NOT NULL,
  `id_cus` int(11) NOT NULL,
  `id_or` int(11) NOT NULL,
  `id_rest` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `review`
--

INSERT INTO `review` (`id_re`, `comment`, `id_cus`, `id_or`, `id_rest`) VALUES
(2, 'อร่อย', 3, 369085053, 1),
(3, 'hhh', 9, 64788477, 1);

-- --------------------------------------------------------

--
-- Table structure for table `type_f`
--

CREATE TABLE `type_f` (
  `id_typef` int(11) NOT NULL,
  `name_typef` varchar(100) NOT NULL,
  `id_rest` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `type_f`
--

INSERT INTO `type_f` (`id_typef`, `name_typef`, `id_rest`) VALUES
(1, 'เครื่องดื่ม', 1),
(2, 'อาหาร', 1),
(4, 'เครื่องดื่ม', 2),
(5, 'อาหาร', 2),
(6, 'test', 3),
(7, 'test', 5),
(8, 'test', 4);

-- --------------------------------------------------------

--
-- Table structure for table `type_rest`
--

CREATE TABLE `type_rest` (
  `id_typerest` int(11) NOT NULL,
  `name_typerest` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `type_rest`
--

INSERT INTO `type_rest` (`id_typerest`, `name_typerest`) VALUES
(1, 'ร้านอาหารไทย'),
(2, 'ร้านอาหารต่างประเทศ');

-- --------------------------------------------------------

--
-- Table structure for table `type_user`
--

CREATE TABLE `type_user` (
  `id_typeuser` int(11) NOT NULL,
  `name_typeuser` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `type_user`
--

INSERT INTO `type_user` (`id_typeuser`, `name_typeuser`) VALUES
(1, 'admin'),
(2, 'customer'),
(3, 'sender');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `username_user` varchar(100) NOT NULL,
  `password_user` varchar(100) NOT NULL,
  `fname_user` varchar(100) NOT NULL,
  `lname_user` varchar(100) NOT NULL,
  `address_user` varchar(100) NOT NULL,
  `phone_user` varchar(100) NOT NULL,
  `email_user` varchar(100) NOT NULL,
  `img_user` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL DEFAULT 'new',
  `status_user` int(11) NOT NULL DEFAULT 0,
  `type_user` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username_user`, `password_user`, `fname_user`, `lname_user`, `address_user`, `phone_user`, `email_user`, `img_user`, `status`, `status_user`, `type_user`) VALUES
(3, 'c', '1234', 'สมสัก', 'ทองเท้', '156/45', '098234', 'c@c', '1872028489.jpeg', 'old', 1, 2),
(4, 's', '1234', 'ภูมิรพี', 'ศรีเพชร', '49/20', '093232', 's@s', '342777100.png', 'old', 1, 3),
(5, 'a', '1234', 'admin', 'number1', '152/98', '09663868665', 'admin@gmail.com', '1643093568.jpeg', 'new', 1, 1),
(6, 'ui', '123', 'yt', 'ui', '86/9', '0923', 'fd@fd', '461412350.png', 'old', 1, 2),
(7, 'f', '123', '12p', '12', '902 ', '09', 'fd@fd', '205417757.png', 'old', 1, 3),
(8, ' f', '1', 'f', 'oo', 'fffff', '085005508', 'teerapatchuchuay4240@gmail.com', '1774706304.jpg', 'new', 0, 2),
(9, 'q', '11', 'qqqqq', 'qq', 'krasom', '7777777', 'hmc39501@gmail.com', '1696565941.jpg', 'old', 1, 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id_cart`),
  ADD KEY `id_f` (`id_f`,`id_cus`,`id_rest`),
  ADD KEY `id_cus` (`id_cus`),
  ADD KEY `id_rest` (`id_rest`);

--
-- Indexes for table `code_discount`
--
ALTER TABLE `code_discount`
  ADD PRIMARY KEY (`id_code`),
  ADD KEY `id_admin` (`id_admin`);

--
-- Indexes for table `food`
--
ALTER TABLE `food`
  ADD PRIMARY KEY (`id_f`),
  ADD KEY `id_rest` (`id_rest`,`type_f`),
  ADD KEY `type_f` (`type_f`);

--
-- Indexes for table `orderd`
--
ALTER TABLE `orderd`
  ADD PRIMARY KEY (`id_or`),
  ADD KEY `id_sen` (`id_sen`,`id_cus`,`id_rest`),
  ADD KEY `id_cus` (`id_cus`),
  ADD KEY `id_rest` (`id_rest`);

--
-- Indexes for table `order_detail`
--
ALTER TABLE `order_detail`
  ADD KEY `id_or` (`id_or`,`id_f`),
  ADD KEY `id_f` (`id_f`);

--
-- Indexes for table `rest`
--
ALTER TABLE `rest`
  ADD PRIMARY KEY (`id_rest`),
  ADD KEY `type_rest` (`type_rest`);

--
-- Indexes for table `review`
--
ALTER TABLE `review`
  ADD PRIMARY KEY (`id_re`),
  ADD KEY `id_cus` (`id_cus`,`id_or`,`id_rest`),
  ADD KEY `id_rest` (`id_rest`),
  ADD KEY `id_or` (`id_or`);

--
-- Indexes for table `type_f`
--
ALTER TABLE `type_f`
  ADD PRIMARY KEY (`id_typef`),
  ADD KEY `id_rest` (`id_rest`);

--
-- Indexes for table `type_rest`
--
ALTER TABLE `type_rest`
  ADD PRIMARY KEY (`id_typerest`);

--
-- Indexes for table `type_user`
--
ALTER TABLE `type_user`
  ADD PRIMARY KEY (`id_typeuser`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD KEY `type_user` (`type_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id_cart` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `code_discount`
--
ALTER TABLE `code_discount`
  MODIFY `id_code` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `food`
--
ALTER TABLE `food`
  MODIFY `id_f` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `rest`
--
ALTER TABLE `rest`
  MODIFY `id_rest` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `review`
--
ALTER TABLE `review`
  MODIFY `id_re` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `type_f`
--
ALTER TABLE `type_f`
  MODIFY `id_typef` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `type_rest`
--
ALTER TABLE `type_rest`
  MODIFY `id_typerest` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `type_user`
--
ALTER TABLE `type_user`
  MODIFY `id_typeuser` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`id_cus`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`id_rest`) REFERENCES `rest` (`id_rest`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `cart_ibfk_3` FOREIGN KEY (`id_f`) REFERENCES `food` (`id_f`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `code_discount`
--
ALTER TABLE `code_discount`
  ADD CONSTRAINT `code_discount_ibfk_1` FOREIGN KEY (`id_admin`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `food`
--
ALTER TABLE `food`
  ADD CONSTRAINT `food_ibfk_1` FOREIGN KEY (`type_f`) REFERENCES `type_f` (`id_typef`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `food_ibfk_2` FOREIGN KEY (`id_rest`) REFERENCES `rest` (`id_rest`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `orderd`
--
ALTER TABLE `orderd`
  ADD CONSTRAINT `orderd_ibfk_1` FOREIGN KEY (`id_sen`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `orderd_ibfk_2` FOREIGN KEY (`id_cus`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `orderd_ibfk_3` FOREIGN KEY (`id_rest`) REFERENCES `rest` (`id_rest`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `order_detail`
--
ALTER TABLE `order_detail`
  ADD CONSTRAINT `order_detail_ibfk_1` FOREIGN KEY (`id_or`) REFERENCES `orderd` (`id_or`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `order_detail_ibfk_2` FOREIGN KEY (`id_f`) REFERENCES `food` (`id_f`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `rest`
--
ALTER TABLE `rest`
  ADD CONSTRAINT `rest_ibfk_1` FOREIGN KEY (`type_rest`) REFERENCES `type_rest` (`id_typerest`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `review`
--
ALTER TABLE `review`
  ADD CONSTRAINT `review_ibfk_1` FOREIGN KEY (`id_rest`) REFERENCES `rest` (`id_rest`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `review_ibfk_2` FOREIGN KEY (`id_cus`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `review_ibfk_3` FOREIGN KEY (`id_or`) REFERENCES `orderd` (`id_or`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `type_f`
--
ALTER TABLE `type_f`
  ADD CONSTRAINT `type_f_ibfk_1` FOREIGN KEY (`id_rest`) REFERENCES `rest` (`id_rest`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`type_user`) REFERENCES `type_user` (`id_typeuser`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
