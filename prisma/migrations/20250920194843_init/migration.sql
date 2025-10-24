/*
  Warnings:

  - You are about to alter the column `status` on the `galeris` table. The data in that column could be lost. The data in that column will be cast from `Enum(EnumId(0))` to `TinyInt`.
  - You are about to alter the column `status` on the `sponsors` table. The data in that column could be lost. The data in that column will be cast from `Enum(EnumId(1))` to `TinyInt`.

*/
-- AlterTable
ALTER TABLE `galeris` MODIFY `status` BOOLEAN NOT NULL DEFAULT true;

-- AlterTable
ALTER TABLE `sponsors` MODIFY `status` BOOLEAN NOT NULL DEFAULT true;
