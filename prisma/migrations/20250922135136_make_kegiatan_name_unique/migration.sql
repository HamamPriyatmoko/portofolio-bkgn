/*
  Warnings:

  - A unique constraint covering the columns `[name_sponsor]` on the table `sponsors` will be added. If there are existing duplicate values, this will fail.

*/
-- CreateIndex
CREATE UNIQUE INDEX `sponsors_name_sponsor_key` ON `sponsors`(`name_sponsor`);
