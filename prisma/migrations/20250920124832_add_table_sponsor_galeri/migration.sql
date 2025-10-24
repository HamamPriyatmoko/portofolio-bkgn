/*
  Warnings:

  - You are about to drop the `refresh_tokens` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropForeignKey
ALTER TABLE `refresh_tokens` DROP FOREIGN KEY `refresh_tokens_adminId_fkey`;

-- DropTable
DROP TABLE `refresh_tokens`;

-- CreateTable
CREATE TABLE `sponsors` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name_sponsor` VARCHAR(150) NOT NULL,
    `urutan_tampil` INTEGER NOT NULL,
    `image` MEDIUMBLOB NOT NULL,
    `status` ENUM('TRUE', 'FALSE') NOT NULL DEFAULT 'TRUE',

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Galeris` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `caption` VARCHAR(100) NOT NULL,
    `image` MEDIUMBLOB NOT NULL,
    `status` ENUM('TRUE', 'FALSE') NOT NULL DEFAULT 'TRUE',

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
