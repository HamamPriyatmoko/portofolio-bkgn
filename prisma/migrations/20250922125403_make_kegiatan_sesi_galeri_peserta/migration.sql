-- CreateTable
CREATE TABLE `kegiatan` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nama_kegiatan` VARCHAR(150) NOT NULL,
    `content` TEXT NOT NULL,
    `status` BOOLEAN NOT NULL DEFAULT true,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `sesi_kegiatan` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `kegiatan_id` INTEGER NOT NULL,
    `hari` VARCHAR(10) NOT NULL,
    `mulai_sesi` DATETIME(3) NOT NULL,
    `akhir_sesi` DATETIME(3) NOT NULL,
    `kuota` INTEGER NOT NULL,
    `link_group` VARCHAR(255) NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `galeri_kegiatan` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `kegiatan_id` INTEGER NOT NULL,
    `image` MEDIUMBLOB NOT NULL,
    `mimeType` VARCHAR(100) NOT NULL,
    `caption` VARCHAR(191) NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `pasien` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `kegiatan_id` INTEGER NOT NULL,
    `sesi_kegiatan_id` INTEGER NOT NULL,
    `nama` VARCHAR(150) NOT NULL,
    `email` VARCHAR(191) NOT NULL,
    `nik` VARCHAR(191) NOT NULL,
    `tempat_lahir` VARCHAR(100) NOT NULL,
    `tanggal_lahir` DATETIME(3) NOT NULL,
    `no_whatsapp` VARCHAR(13) NOT NULL,
    `alamat` TEXT NOT NULL,
    `tanggal_daftar` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `tanggal_checkin` DATETIME(3) NULL,

    UNIQUE INDEX `pasien_email_key`(`email`),
    UNIQUE INDEX `pasien_nik_key`(`nik`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `sesi_kegiatan` ADD CONSTRAINT `sesi_kegiatan_kegiatan_id_fkey` FOREIGN KEY (`kegiatan_id`) REFERENCES `kegiatan`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `galeri_kegiatan` ADD CONSTRAINT `galeri_kegiatan_kegiatan_id_fkey` FOREIGN KEY (`kegiatan_id`) REFERENCES `kegiatan`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `pasien` ADD CONSTRAINT `pasien_kegiatan_id_fkey` FOREIGN KEY (`kegiatan_id`) REFERENCES `kegiatan`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `pasien` ADD CONSTRAINT `pasien_sesi_kegiatan_id_fkey` FOREIGN KEY (`sesi_kegiatan_id`) REFERENCES `sesi_kegiatan`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
