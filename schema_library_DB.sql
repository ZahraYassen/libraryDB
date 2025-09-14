-- Schema library_DB
CREATE SCHEMA IF NOT EXISTS `library_DB` DEFAULT CHARACTER SET utf8;
USE `library_DB`;

-- Table: authers
CREATE TABLE `authers` (
  `auther_id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(255) NOT NULL,
  `last_name` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`auther_id`)
) ENGINE=InnoDB;

-- Table: publisher
CREATE TABLE `publisher` (
  `publisher_id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`publisher_id`)
) ENGINE=InnoDB;

-- Table: books
CREATE TABLE `books` (
  `book_id` INT NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(255) NOT NULL,
  `price` DECIMAL(10,2) NOT NULL DEFAULT 0,
  `number_of_copy` INT NOT NULL DEFAULT 0,
  `auther_id` INT NOT NULL,
  `publisher_id` INT NOT NULL,
  PRIMARY KEY (`book_id`),
  FOREIGN KEY (`auther_id`) REFERENCES `authers`(`auther_id`) ON UPDATE CASCADE,
  FOREIGN KEY (`publisher_id`) REFERENCES `publisher`(`publisher_id`) ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Table: Users
CREATE TABLE `Users` (
  `User_id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(255) NOT NULL,
  `last_name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `phone` VARCHAR(30) NOT NULL,
  PRIMARY KEY (`User_id`)
) ENGINE=InnoDB;

-- Table: Purshases
CREATE TABLE `Purshases` (
  `purshase_id` INT NOT NULL AUTO_INCREMENT,
  `User_id` INT NOT NULL,
  `book_id` INT NOT NULL,
  `quantity` INT NOT NULL,
  `date` DATE NOT NULL,
  PRIMARY KEY (`purshase_id`),
  FOREIGN KEY (`User_id`) REFERENCES `Users`(`User_id`) ON UPDATE CASCADE,
  FOREIGN KEY (`book_id`) REFERENCES `books`(`book_id`) ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Table: Reviews
CREATE TABLE `Reviews` (
  `out_of_5` INT NOT NULL,
  `User_id` INT NOT NULL,
  `book_id` INT NOT NULL,
  PRIMARY KEY (`User_id`, `book_id`),
  FOREIGN KEY (`User_id`) REFERENCES `Users`(`User_id`) ON UPDATE CASCADE,
  FOREIGN KEY (`book_id`) REFERENCES `books`(`book_id`) ON UPDATE CASCADE
) ENGINE=InnoDB;
