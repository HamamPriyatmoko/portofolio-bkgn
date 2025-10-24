/*
  Warnings:

  - You are about to alter the column `hari` on the `sesi_kegiatan` table. The data in that column could be lost. The data in that column will be cast from `VarChar(100)` to `Date`.

*/
-- AlterTable
ALTER TABLE `sesi_kegiatan` MODIFY `hari` DATE NOT NULL;
