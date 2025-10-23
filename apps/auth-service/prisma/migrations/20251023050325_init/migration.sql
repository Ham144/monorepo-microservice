-- CreateTable
CREATE TABLE "UserRefrensi" (
    "id" TEXT NOT NULL,
    "username" TEXT NOT NULL,
    "description" TEXT NOT NULL,

    CONSTRAINT "UserRefrensi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Organization" (
    "name" TEXT NOT NULL,

    CONSTRAINT "Organization_pkey" PRIMARY KEY ("name")
);

-- CreateTable
CREATE TABLE "_OrganizationToUserRefrensi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_OrganizationToUserRefrensi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateIndex
CREATE INDEX "_OrganizationToUserRefrensi_B_index" ON "_OrganizationToUserRefrensi"("B");

-- AddForeignKey
ALTER TABLE "_OrganizationToUserRefrensi" ADD CONSTRAINT "_OrganizationToUserRefrensi_A_fkey" FOREIGN KEY ("A") REFERENCES "Organization"("name") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_OrganizationToUserRefrensi" ADD CONSTRAINT "_OrganizationToUserRefrensi_B_fkey" FOREIGN KEY ("B") REFERENCES "UserRefrensi"("id") ON DELETE CASCADE ON UPDATE CASCADE;
