/*
  Warnings:

  - You are about to alter the column `nama_sesi` on the `sesi_kegiatan` table. The data in that column could be lost. The data in that column will be cast from `VarChar(100)` to `Int`.

*/
-- AlterTable
ALTER TABLE `sesi_kegiatan` MODIFY `nama_sesi` INTEGER NOT NULL;
