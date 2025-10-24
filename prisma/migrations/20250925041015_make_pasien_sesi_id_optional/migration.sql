-- DropForeignKey
ALTER TABLE `pasien` DROP FOREIGN KEY `pasien_sesi_kegiatan_id_fkey`;

-- DropIndex
DROP INDEX `pasien_sesi_kegiatan_id_fkey` ON `pasien`;

-- AlterTable
ALTER TABLE `pasien` MODIFY `sesi_kegiatan_id` INTEGER NULL;

-- AddForeignKey
ALTER TABLE `pasien` ADD CONSTRAINT `pasien_sesi_kegiatan_id_fkey` FOREIGN KEY (`sesi_kegiatan_id`) REFERENCES `sesi_kegiatan`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;
