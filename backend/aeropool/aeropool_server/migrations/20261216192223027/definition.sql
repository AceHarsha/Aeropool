BEGIN;

--
-- Class AeroUser as table aero_user
--
CREATE TABLE "aero_user" (
    "id" bigserial PRIMARY KEY,
    "externalId" text NOT NULL,
    "fullName" text NOT NULL,
    "displayName" text NOT NULL,
    "email" text NOT NULL,
    "verificationMethod" text NOT NULL,
    "verificationStatus" text NOT NULL,
    "verificationIsSimulated" boolean NOT NULL DEFAULT true,
    "corporateDomain" text,
    "linkedinProfileUrl" text,
    "gender" text NOT NULL,
    "genderPreference" text NOT NULL,
    "luggageSize" text NOT NULL,
    "luggageUnits" bigint NOT NULL DEFAULT 2,
    "destinationZoneId" text,
    "rating" double precision NOT NULL DEFAULT 5.0,
    "ratingIsSimulated" boolean NOT NULL DEFAULT true,
    "completedRides" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "aero_user__externalId__unique_idx" ON "aero_user" USING btree ("externalId");
CREATE UNIQUE INDEX "aero_user__email__unique_idx" ON "aero_user" USING btree ("email");
CREATE INDEX "aero_user_verif_status_idx" ON "aero_user" USING btree ("verificationStatus");

--
-- Class DemoClockState as table demo_clock_state
--
CREATE TABLE "demo_clock_state" (
    "id" bigserial PRIMARY KEY,
    "singletonKey" text NOT NULL,
    "mockNow" timestamp without time zone NOT NULL,
    "activeScenario" text NOT NULL DEFAULT 'SUCCESSFUL_POOL'::text,
    "isClockAdvanced" boolean NOT NULL DEFAULT false,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "demo_clock_state__singletonKey__unique_idx" ON "demo_clock_state" USING btree ("singletonKey");

--
-- Class FallbackOffer as table fallback_offer
--
CREATE TABLE "fallback_offer" (
    "id" bigserial PRIMARY KEY,
    "externalId" text NOT NULL,
    "userRowId" bigint NOT NULL,
    "poolMemberRowId" bigint,
    "userId" text NOT NULL,
    "poolMemberId" text,
    "tripId" text,
    "offerType" text NOT NULL,
    "providerName" text NOT NULL,
    "estimatedPricePaise" bigint NOT NULL,
    "estimatedWaitMinutes" bigint NOT NULL,
    "status" text NOT NULL,
    "isSimulated" boolean NOT NULL DEFAULT true,
    "offeredAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "acceptedAt" timestamp without time zone,
    "reservationReference" text
);

-- Indexes
CREATE UNIQUE INDEX "fallback_offer__externalId__unique_idx" ON "fallback_offer" USING btree ("externalId");
CREATE INDEX "fallback_offer_user_idx" ON "fallback_offer" USING btree ("userId");

--
-- Class Flight as table flight
--
CREATE TABLE "flight" (
    "id" bigserial PRIMARY KEY,
    "externalId" text NOT NULL,
    "flightNumber" text NOT NULL,
    "airline" text NOT NULL,
    "originAirportCode" text NOT NULL,
    "destinationAirportCode" text NOT NULL,
    "flightDate" text NOT NULL,
    "scheduledDepartureAt" timestamp without time zone NOT NULL,
    "scheduledArrivalAt" timestamp without time zone NOT NULL,
    "estimatedArrivalAt" timestamp without time zone NOT NULL,
    "pickupReadyAt" timestamp without time zone NOT NULL,
    "arrivalTerminal" text NOT NULL,
    "flightStatus" text NOT NULL,
    "dataSource" text NOT NULL DEFAULT 'MOCK'::text,
    "isSimulated" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "flight__externalId__unique_idx" ON "flight" USING btree ("externalId");
CREATE UNIQUE INDEX "flight_num_date_uq" ON "flight" USING btree ("flightNumber", "flightDate");
CREATE INDEX "flight_dest_arr_idx" ON "flight" USING btree ("destinationAirportCode", "estimatedArrivalAt");

--
-- Class Pool as table pool
--
CREATE TABLE "pool" (
    "id" bigserial PRIMARY KEY,
    "externalId" text NOT NULL,
    "poolCode" text NOT NULL,
    "createdByUserId" text NOT NULL,
    "creatorUserRowId" bigint NOT NULL,
    "airportCode" text NOT NULL,
    "destinationZoneId" text NOT NULL,
    "destinationZoneName" text NOT NULL,
    "status" text NOT NULL,
    "vehicleType" text NOT NULL DEFAULT 'Standard sedan'::text,
    "maxPassengers" bigint NOT NULL DEFAULT 4,
    "luggageCapacityUnits" bigint NOT NULL DEFAULT 6,
    "currentPassengers" bigint NOT NULL DEFAULT 0,
    "estimatedPickupAt" timestamp without time zone NOT NULL,
    "estimatedTotalFarePaise" bigint NOT NULL,
    "estimatedIndividualFarePaise" bigint NOT NULL,
    "baseSoloFarePaise" bigint NOT NULL,
    "pickupZone" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "pool__externalId__unique_idx" ON "pool" USING btree ("externalId");
CREATE UNIQUE INDEX "pool__poolCode__unique_idx" ON "pool" USING btree ("poolCode");
CREATE INDEX "pool_airport_zone_status_idx" ON "pool" USING btree ("airportCode", "destinationZoneId", "status");
CREATE INDEX "pool_pickup_idx" ON "pool" USING btree ("estimatedPickupAt");

--
-- Class PoolMember as table pool_member
--
CREATE TABLE "pool_member" (
    "id" bigserial PRIMARY KEY,
    "externalId" text NOT NULL,
    "poolRowId" bigint NOT NULL,
    "userRowId" bigint NOT NULL,
    "flightRowId" bigint NOT NULL,
    "poolId" text NOT NULL,
    "userId" text NOT NULL,
    "flightId" text NOT NULL,
    "membershipStatus" text NOT NULL,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "confirmedAt" timestamp without time zone,
    "plannedAt" timestamp without time zone NOT NULL,
    "guaranteeCutoffAt" timestamp without time zone NOT NULL,
    "guaranteeEligible" boolean NOT NULL,
    "guaranteeStatus" text NOT NULL,
    "estimatedFarePaise" bigint NOT NULL,
    "fallbackStatus" text NOT NULL DEFAULT 'NONE'::text
);

-- Indexes
CREATE UNIQUE INDEX "pool_member__externalId__unique_idx" ON "pool_member" USING btree ("externalId");
CREATE UNIQUE INDEX "pool_member_pool_user_uq" ON "pool_member" USING btree ("poolId", "userId");
CREATE INDEX "pool_member_user_idx" ON "pool_member" USING btree ("userId");
CREATE INDEX "pool_member_pool_idx" ON "pool_member" USING btree ("poolId");
CREATE INDEX "pool_member_guarantee_idx" ON "pool_member" USING btree ("guaranteeStatus");

--
-- Class RideBooking as table ride_booking
--
CREATE TABLE "ride_booking" (
    "id" bigserial PRIMARY KEY,
    "externalId" text NOT NULL,
    "bookingReference" text NOT NULL,
    "userRowId" bigint NOT NULL,
    "driverRowId" bigint,
    "userId" text NOT NULL,
    "pickupLocationName" text NOT NULL,
    "dropLocationName" text NOT NULL,
    "vehicleType" text NOT NULL,
    "vehicleName" text NOT NULL,
    "distanceKm" double precision NOT NULL,
    "estimatedFarePaise" bigint NOT NULL,
    "estimatedWaitMinutes" bigint NOT NULL,
    "paymentMethod" text NOT NULL DEFAULT 'CASH'::text,
    "status" text NOT NULL DEFAULT 'REQUESTED'::text,
    "pickupLocationId" text,
    "dropLocationId" text,
    "idempotencyKey" text,
    "scheduledAt" timestamp without time zone,
    "quoteId" text,
    "driverId" text,
    "driverName" text,
    "driverRating" double precision,
    "vehicleModel" text,
    "vehiclePlate" text,
    "userRating" bigint,
    "cancelledAt" timestamp without time zone,
    "cancellationReason" text,
    "isSimulated" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "ride_booking__externalId__unique_idx" ON "ride_booking" USING btree ("externalId");
CREATE UNIQUE INDEX "ride_booking__bookingReference__unique_idx" ON "ride_booking" USING btree ("bookingReference");
CREATE INDEX "ride_booking_user_idx" ON "ride_booking" USING btree ("userId");
CREATE INDEX "ride_booking_status_idx" ON "ride_booking" USING btree ("status");
CREATE UNIQUE INDEX "ride_booking_user_idemp_uq" ON "ride_booking" USING btree ("userId", "idempotencyKey");

--
-- Class RideDriver as table ride_driver
--
CREATE TABLE "ride_driver" (
    "id" bigserial PRIMARY KEY,
    "externalId" text NOT NULL,
    "name" text NOT NULL,
    "rating" double precision NOT NULL DEFAULT 4.8,
    "vehicleType" text NOT NULL,
    "vehicleModel" text NOT NULL,
    "vehiclePlate" text NOT NULL,
    "phone" text NOT NULL DEFAULT 'Simulated Driver'::text,
    "isAvailable" boolean NOT NULL DEFAULT true,
    "isSimulated" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "ride_driver__externalId__unique_idx" ON "ride_driver" USING btree ("externalId");
CREATE INDEX "ride_driver_type_avail_idx" ON "ride_driver" USING btree ("vehicleType", "isAvailable");

--
-- Class RideLocation as table ride_location
--
CREATE TABLE "ride_location" (
    "id" bigserial PRIMARY KEY,
    "externalId" text NOT NULL,
    "name" text NOT NULL,
    "address" text NOT NULL,
    "area" text NOT NULL,
    "city" text NOT NULL DEFAULT 'Delhi NCR'::text,
    "lat" double precision NOT NULL,
    "lng" double precision NOT NULL,
    "isPopular" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "ride_location__externalId__unique_idx" ON "ride_location" USING btree ("externalId");
CREATE UNIQUE INDEX "ride_location__name__unique_idx" ON "ride_location" USING btree ("name");

--
-- Class RideQuote as table ride_quote
--
CREATE TABLE "ride_quote" (
    "id" bigserial PRIMARY KEY,
    "externalId" text NOT NULL,
    "pickupLocationName" text NOT NULL,
    "dropLocationName" text NOT NULL,
    "distanceKm" double precision NOT NULL,
    "estimatesJson" text NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "ride_quote__externalId__unique_idx" ON "ride_quote" USING btree ("externalId");

--
-- Class RideStatusEvent as table ride_status_event
--
CREATE TABLE "ride_status_event" (
    "id" bigserial PRIMARY KEY,
    "externalId" text NOT NULL,
    "bookingRowId" bigint NOT NULL,
    "bookingId" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "ride_status_event__externalId__unique_idx" ON "ride_status_event" USING btree ("externalId");
CREATE INDEX "ride_status_booking_created_idx" ON "ride_status_event" USING btree ("bookingId", "createdAt");

--
-- Class RideVehicle as table ride_vehicle
--
CREATE TABLE "ride_vehicle" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "name" text NOT NULL,
    "capacity" bigint NOT NULL,
    "baseFarePaise" bigint NOT NULL,
    "perKmPaise" bigint NOT NULL,
    "platformFeePaise" bigint NOT NULL DEFAULT 0,
    "waitMinutes" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "ride_vehicle__code__unique_idx" ON "ride_vehicle" USING btree ("code");

--
-- Class Trip as table trip
--
CREATE TABLE "trip" (
    "id" bigserial PRIMARY KEY,
    "externalId" text NOT NULL,
    "userRowId" bigint NOT NULL,
    "flightRowId" bigint NOT NULL,
    "userId" text NOT NULL,
    "flightId" text NOT NULL,
    "destinationZoneId" text NOT NULL,
    "luggageSize" text NOT NULL,
    "genderPreference" text NOT NULL,
    "plannedAt" timestamp without time zone NOT NULL,
    "guaranteeCutoffAt" timestamp without time zone NOT NULL,
    "guaranteeEligible" boolean NOT NULL,
    "status" text NOT NULL DEFAULT 'ACTIVE'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "trip__externalId__unique_idx" ON "trip" USING btree ("externalId");
CREATE INDEX "trip_user_idx" ON "trip" USING btree ("userId");

--
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json,
    "serializedRetryPolicy" text,
    "failedAttempts" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Foreign relations for "fallback_offer" table
--
ALTER TABLE ONLY "fallback_offer"
    ADD CONSTRAINT "fallback_offer_fk_0"
    FOREIGN KEY("userRowId")
    REFERENCES "aero_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "fallback_offer"
    ADD CONSTRAINT "fallback_offer_fk_1"
    FOREIGN KEY("poolMemberRowId")
    REFERENCES "pool_member"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "pool" table
--
ALTER TABLE ONLY "pool"
    ADD CONSTRAINT "pool_fk_0"
    FOREIGN KEY("creatorUserRowId")
    REFERENCES "aero_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "pool_member" table
--
ALTER TABLE ONLY "pool_member"
    ADD CONSTRAINT "pool_member_fk_0"
    FOREIGN KEY("poolRowId")
    REFERENCES "pool"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "pool_member"
    ADD CONSTRAINT "pool_member_fk_1"
    FOREIGN KEY("userRowId")
    REFERENCES "aero_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "pool_member"
    ADD CONSTRAINT "pool_member_fk_2"
    FOREIGN KEY("flightRowId")
    REFERENCES "flight"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "ride_booking" table
--
ALTER TABLE ONLY "ride_booking"
    ADD CONSTRAINT "ride_booking_fk_0"
    FOREIGN KEY("userRowId")
    REFERENCES "aero_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_booking"
    ADD CONSTRAINT "ride_booking_fk_1"
    FOREIGN KEY("driverRowId")
    REFERENCES "ride_driver"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "ride_status_event" table
--
ALTER TABLE ONLY "ride_status_event"
    ADD CONSTRAINT "ride_status_event_fk_0"
    FOREIGN KEY("bookingRowId")
    REFERENCES "ride_booking"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "trip" table
--
ALTER TABLE ONLY "trip"
    ADD CONSTRAINT "trip_fk_0"
    FOREIGN KEY("userRowId")
    REFERENCES "aero_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "trip"
    ADD CONSTRAINT "trip_fk_1"
    FOREIGN KEY("flightRowId")
    REFERENCES "flight"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR aeropool
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aeropool', '20261216192223027', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216192223027', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
