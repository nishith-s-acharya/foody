-- ============================================
-- Instafood (Tapify Food) - Database Schema
-- MySQL 8.0+ required
-- ============================================

-- Create database
CREATE DATABASE IF NOT EXISTS foody;
USE foody;

-- ============================================
-- 1. USER TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS `user` (
    `userId` INT NOT NULL AUTO_INCREMENT,
    `userName` VARCHAR(100) NOT NULL,
    `password` VARCHAR(255) NOT NULL,
    `email` VARCHAR(150) NOT NULL UNIQUE,
    `address` VARCHAR(255) DEFAULT NULL,
    `role` VARCHAR(50) DEFAULT 'customer',
    `createDate` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `lastLoginDate` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`userId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ============================================
-- 2. RESTAURANT TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS `restaurant` (
    `restaurantId` INT NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(150) NOT NULL,
    `cuisineType` VARCHAR(200) DEFAULT NULL,
    `deliveryTime` INT DEFAULT 30,
    `address` VARCHAR(255) DEFAULT NULL,
    `rating` DECIMAL(3,1) DEFAULT 0.0,
    `isActive` TINYINT(1) DEFAULT 1,
    `imagePath` VARCHAR(500) DEFAULT NULL,
    PRIMARY KEY (`restaurantId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ============================================
-- 3. MENU TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS `menu` (
    `menuId` INT NOT NULL AUTO_INCREMENT,
    `restaurantId` INT NOT NULL,
    `itemName` VARCHAR(150) NOT NULL,
    `description` TEXT,
    `price` DECIMAL(10,2) NOT NULL,
    `isAvailable` TINYINT(1) DEFAULT 1,
    `image` VARCHAR(500) DEFAULT NULL,
    PRIMARY KEY (`menuId`),
    KEY `restaurantId` (`restaurantId`),
    CONSTRAINT `menu_ibfk_1` FOREIGN KEY (`restaurantId`)
        REFERENCES `restaurant` (`restaurantId`)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ============================================
-- 4. ORDER TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS `ordertable` (
    `orderId` INT NOT NULL AUTO_INCREMENT,
    `userId` INT NOT NULL,
    `orderDate` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `totalAmount` DECIMAL(10,2) NOT NULL,
    `status` VARCHAR(50) DEFAULT 'Pending',
    `paymentMethod` VARCHAR(100) DEFAULT NULL,
    `restaurantId` INT NOT NULL,
    PRIMARY KEY (`orderId`),
    KEY `userId` (`userId`),
    KEY `restaurantId` (`restaurantId`),
    CONSTRAINT `ordertable_ibfk_1` FOREIGN KEY (`userId`)
        REFERENCES `user` (`userId`)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT `ordertable_ibfk_2` FOREIGN KEY (`restaurantId`)
        REFERENCES `restaurant` (`restaurantId`)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ============================================
-- 5. ORDER ITEM TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS `orderitem` (
    `orderItemId` INT NOT NULL AUTO_INCREMENT,
    `orderId` INT NOT NULL,
    `quantity` INT NOT NULL DEFAULT 1,
    `itemTotal` DECIMAL(10,2) NOT NULL,
    `menuId` INT NOT NULL,
    PRIMARY KEY (`orderItemId`),
    KEY `orderId` (`orderId`),
    KEY `menuId` (`menuId`),
    CONSTRAINT `orderitem_ibfk_1` FOREIGN KEY (`orderId`)
        REFERENCES `ordertable` (`orderId`)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT `orderitem_ibfk_2` FOREIGN KEY (`menuId`)
        REFERENCES `menu` (`menuId`)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
