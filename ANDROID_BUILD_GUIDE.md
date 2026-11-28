# AeroPool Android build and installation

AeroPool retains its Next.js website and Express/Prisma/SQLite backend. Capacitor 7 packages a **local static client**, including Airport Pool and City Rides; it does not load a remotely hosted website. The backend runs separately. All transport reservations, driver assignments, identity checks and payments are simulations.

## Delivered APK

- File: `dist/android/AeroPool-debug.apk`
- Package: `com.aeropool.app`
- Launcher: `com.aeropool.app.MainActivity`
- Version: `1.0.0` (code 1)
- Minimum Android: 6.0 / API 23; target and compile SDK: 35
- Signing: Android development/debug certificate, not a release keystore
- Native project: `apps/web/android`
- Build tools: JDK 21, Gradle wrapper 8.11.1, Capacitor 7

This delivered build defaults to `http://10.16.200.224:4000/api/v1`, the Mac's LAN address at build time. That address can change with Wi-Fi or DHCP. **Profile → Backend connection** tests and saves another URL without rebuilding. Android must never use `localhost:4000` for the Mac. The WebView's own `http://localhost` origin serves bundled assets and is not the backend.

## Transfer and install

1. Transfer `AeroPool-debug.apk` from this Mac to the phone using USB file transfer, LocalSend, or a cloud drive you control.
2. Open the APK from the phone's Files/Downloads app.
3. If prompted, allow that file manager to **install unknown apps**, then tap Install.
4. Open AeroPool. Keep the Mac and phone on the same network for LAN testing, keep the backend running, and permit incoming connections for Node if macOS asks. Guest Wi-Fi client isolation may prevent LAN connectivity.
5. If the Mac's address changed, run `ipconfig getifaddr en0`, then update **Profile → Backend connection** to `http://<address>:4000/api/v1`.

USB development install:

```bash
export ANDROID_HOME="$HOME/Library/Android/sdk"
"$ANDROID_HOME/platform-tools/adb" install -r dist/android/AeroPool-debug.apk
"$ANDROID_HOME/platform-tools/adb" shell am start -n com.aeropool.app/.MainActivity
```

## Start the backend

From the project root:

```bash
npm install
npm run db:generate
npm run build --workspace=packages/shared
npm run dev:api
```

The existing database was migrated and City Rides fixtures were added without resetting existing records. For a **fresh checkout/database**, copy `.env.example` to `apps/api/.env`, run `npm run db:migrate`, `npm run db:seed`, and `npm run db:seed:city` first. Do not reseed an existing demo unless you intend to reset its airport fixtures. City seeding uses upserts and does not delete records.

For a compiled backend: `npm run build --workspace=apps/api`, then `npm run start:api`. Its SQLite file must be on a persistent writable disk. No cloud backend was deployed. A phone away from this LAN needs a reachable HTTPS deployment of the API and persistent database storage. Preserve the Android origin in `CORS_ORIGIN`. The existing mock authentication is intended for controlled demos, not public production accounts.

## Rebuild the APK

Installed tools on this Apple Silicon Mac:

```bash
export JAVA_HOME=/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home
export ANDROID_HOME="$HOME/Library/Android/sdk"
export NEXT_PUBLIC_API_BASE_URL="http://<your-mac-ip>:4000/api/v1"
npm run android:build
```

The build script builds the shared package, creates the mobile static export, synchronizes Capacitor, runs `assembleDebug`, copies the APK, and verifies its signature. It fails if the backend address is absent or points to localhost. For another Mac, set `JAVA_HOME` and `ANDROID_HOME` to its installed paths and set `apps/web/android/local.properties` to `sdk.dir=/absolute/sdk/path`.

SDK packages used: `platform-tools`, `platforms;android-35`, `build-tools;35.0.0`, plus AGP's build-tools 34.0.0 dependency. Android Studio is optional for this command-line build; install it if you want its graphical SDK Manager and project editor. An Android 15 ARM64 emulator was installed for QA.

The web build remains `npm run build` and retains dynamic `/pools/[id]` and `/pools/[id]/review` routes. `scripts/build-mobile.mjs` copies the frontend into ignored `.mobile/web`, excludes only those two dynamic wrappers, and exports equivalent `/pool-detail?id=…` and `/pool-review?id=…` screens using shared React components. Neither the Express API nor database is bundled in the APK.

## Native behavior

- Branded airplane icon and blue Android splash screen.
- Android Back returns through navigation; at Home it minimizes the application.
- Native system bar/cutout insets, readable status bar icons, bottom navigation and keyboard resizing.
- The native WebView client maps nested document requests to their exported HTML files, so direct navigation and page reloads render the correct screen.
- Local session and trip restoration after restart.
- Internet permission; optional coarse/fine location, requested only on **Use Current Location**. Manual addresses remain available after denial.
- HTTP LAN traffic is allowed only by the debug manifest. Use HTTPS for release deployment.
- No camera, contacts or SMS permissions. No release signing keys were created or committed.

## City Rides implementation

Routes: public vehicle types, location search and estimates; authenticated booking, history, details, cancellation and rating; demo-gated ride advancement. All requested `/api/v1/rides/*` paths and `/api/v1/demo/rides/:id/advance` are connected.

The six City Rides tables are Prisma `RideBooking`, `RideDriver`, `RideVehicle`, `RideLocation`, `RideQuote` and `RideStatusEvent`. Existing table names were retained to avoid data loss. `RideVehicle` stores configurable integer-paise tariffs and platform fees. A symmetric seeded route matrix drives demo distances. Unrecognized manual/GPS coordinates use a clearly labeled illustrative 8.5 km estimate, not routing or geocoding. Connaught Place → India Gate uses 4.2 km; Bike ₹62.80, Auto ₹93.80, Mini ₹122.20, Sedan ₹159.80, SUV ₹225.00 with default fees.

Booking creation uses a transaction, a user-scoped unique idempotency key, server-side prices and a persisted quote. Quotes expire after ten minutes. Repeated requests with the same key cannot create another booking; changed payloads with that key are rejected. Requests begin at `REQUESTED`; the demo progression assigns an available seeded driver and reserves it until cancellation/completion. All seven requested statuses are supported and logged. Detail, cancellation, rating and advancement enforce ownership. Completion and cancellation are terminal. Scheduling uses actual server time; a future ride cannot start early. Favorites are saved on the device; booking history, ratings, schedules and events are stored in SQLite.

Migration SQL for the previously existing schema is in `apps/api/prisma/migrations/202611280001_city_rides/migration.sql`. It adds columns, three tables and indexes without dropping tables. It was applied once to this database; **do not execute it again** on the delivered database. A source/database snapshot is retained in ignored `.backups/`. `npm run db:migrate` uses the project's existing Prisma `db push` workflow for fresh setup; the additive SQL documents the existing-database upgrade rather than claiming a Prisma migration-history baseline.

## Verification and repeatable QA

- `npm test`: creates a temporary SQLite database, applies the schema, runs 44 tests, then removes only that temporary database. Never runs regression tests against the user's live database.
- `npm run typecheck`: all workspaces.
- `npm run build`: shared package, backend and website.
- `npm run android:build`: mobile export, native Gradle build and APK signature verification.
- `scripts/qa-web.mjs`: browser City Rides flow, reload persistence, cancellations, network errors and 360/390/430px layouts. Uses a dedicated QA backend on port 4100 and exported assets at port 4173.
- `scripts/qa-android.mjs`: installed APK WebView, LAN connectivity, Auto progression/rating, process restart, saved history and hardware Back. Uses Playwright's Android adapter and ADB; requires an emulator running the app and the QA backend on port 4100.
- `scripts/qa-airport-android.mjs`: installed APK airport pooling and fallback regression against the QA backend.

See `dist/android/QA_REPORT.md` for actual results and remaining limits. These QA scripts contain the build-time LAN address; update it if moving machines. Do not point scenario-reset tests at a database whose demo airport fixtures you want to retain.
