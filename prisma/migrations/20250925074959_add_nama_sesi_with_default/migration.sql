/*
  Warnings:

  - Added the required column `nama_sesi` to the `sesi_kegiatan` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE `sesi_kegiatan` ADD COLUMN `nama_sesi` VARCHAR(100) NOT NULL DEFAULT 'Sesi Default';
