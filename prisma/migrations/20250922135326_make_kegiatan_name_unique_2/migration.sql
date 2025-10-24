/*
  Warnings:

  - A unique constraint covering the columns `[nama_kegiatan]` on the table `kegiatan` will be added. If there are existing duplicate values, this will fail.

*/
-- DropIndex
DROP INDEX `sponsors_name_sponsor_key` ON `sponsors`;

-- CreateIndex
CREATE UNIQUE INDEX `kegiatan_nama_kegiatan_key` ON `kegiatan`(`nama_kegiatan`);
