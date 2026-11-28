-- AlterTable
ALTER TABLE "RideBooking" ADD COLUMN "dropLocationId" TEXT;
ALTER TABLE "RideBooking" ADD COLUMN "idempotencyKey" TEXT;
ALTER TABLE "RideBooking" ADD COLUMN "pickupLocationId" TEXT;
ALTER TABLE "RideBooking" ADD COLUMN "quoteId" TEXT;
ALTER TABLE "RideBooking" ADD COLUMN "scheduledAt" DATETIME;

-- CreateTable
CREATE TABLE "RideVehicle" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "name" TEXT NOT NULL,
    "capacity" INTEGER NOT NULL,
    "baseFarePaise" INTEGER NOT NULL,
    "perKmPaise" INTEGER NOT NULL,
    "platformFeePaise" INTEGER NOT NULL DEFAULT 0,
    "waitMinutes" INTEGER NOT NULL
);

-- CreateTable
CREATE TABLE "RideQuote" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "pickupLocationName" TEXT NOT NULL,
    "dropLocationName" TEXT NOT NULL,
    "distanceKm" REAL NOT NULL,
    "estimatesJson" TEXT NOT NULL,
    "expiresAt" DATETIME NOT NULL,
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- CreateTable
CREATE TABLE "RideStatusEvent" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "bookingId" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "RideStatusEvent_bookingId_fkey" FOREIGN KEY ("bookingId") REFERENCES "RideBooking" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateIndex
CREATE INDEX "RideStatusEvent_bookingId_createdAt_idx" ON "RideStatusEvent"("bookingId", "createdAt");

-- CreateIndex
CREATE UNIQUE INDEX "RideBooking_userId_idempotencyKey_key" ON "RideBooking"("userId", "idempotencyKey");

