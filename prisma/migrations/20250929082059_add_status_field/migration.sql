-- AlterTable
ALTER TABLE `sesi_kegiatan` ADD COLUMN `deletedAt` DATETIME(3) NULL,
    ADD COLUMN `status` BOOLEAN NOT NULL DEFAULT true;
