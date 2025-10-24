/*
  Warnings:

  - Added the required column `mimeType` to the `Galeris` table without a default value. This is not possible if the table is not empty.
  - Added the required column `mimeType` to the `sponsors` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE `galeris` ADD COLUMN `mimeType` VARCHAR(100) NOT NULL;

-- AlterTable
ALTER TABLE `sponsors` ADD COLUMN `mimeType` VARCHAR(100) NOT NULL;
