-- AlterTable
ALTER TABLE `sesi_kegiatan` MODIFY `hari` VARCHAR(30) NOT NULL,
    MODIFY `mulai_sesi` TIME NOT NULL,
    MODIFY `akhir_sesi` TIME NOT NULL;
