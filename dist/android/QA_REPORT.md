# AeroPool Android verification — 28 November 2026

## Delivered artifact

- Absolute path: `/Users/jaya/Documents/Aeropool/dist/android/AeroPool-debug.apk`
- Size: **5,434,275 bytes** (5.43 MB / 5.18 MiB)
- SHA-256: `8ecb412ee73395dbc2b312bba8221f5a56cce78f3debaab5e4195497e060b621`
- Application ID: `com.aeropool.app`
- Launch activity: `com.aeropool.app.MainActivity`
- Version: `1.0.0` / code 1
- Minimum SDK 23, target SDK 35
- Debug signed APK; signature schemes v1 and v2 verified with Android `apksigner`.
- APK manifest/package/launcher parsed successfully with Android `aapt`.
- Android 15 / API 35 ARM64 Pixel 6 emulator: `adb install` succeeded and cold launch returned `Status: ok`.

## Checks passed

| Check | Result |
|---|---|
| TypeScript across shared, API and web | Passed |
| Shared + Express + Next.js website production build | Passed; existing dynamic pool URLs retained |
| Separate static mobile export | Passed |
| Gradle `assembleDebug` | BUILD SUCCESSFUL |
| Backend and business rules | **44 passed** in 3 suites; isolated temporary SQLite |
| Existing-record preservation | Original User, Flight, Pool, PoolMember, Trip, FallbackOffer and RideBooking rows compared to backup; unchanged |
| Airport flow inside installed APK | AP101 sync, baggage buffer, PoolRadar, TrustPanel, join, ₹350 seat confirmation |
| Flight screen reload inside installed APK | Flight/session restored and correct screen rendered |
| Fallback inside installed APK | Scenario B, clock +76 min, fallback offers, solo cab reservation |
| City flow inside installed APK | Auto quote, booking, simulated assignment, all stages, completion and rating |
| Backend from Android | Default Mac LAN endpoint returned success from installed WebView |
| Restart and Back | Force-stop/relaunch retained session and ride history; hardware Back returned Home |
| City flow in browser | Sedan completion/rating, Bike cancellation, ride-again prefill, history after reload |
| Mobile widths | No horizontal overflow at 360, 390 or 430px on Home, City, My Rides, Profile |
| Network failure | Clear connection error; no fabricated booking success |
| Driver availability and ownership | API tests cover reservation/release and rejection of another user's reads/mutations |
| Quotes, duplicate requests and schedules | API tests cover expiry, payload mismatch, duplicate keys, future scheduling and early-start rejection |
| Location and keyboard | Explicit permission request, denial/manual fallback, Android keyboard entry and reachable compare action |
| Native route reload | Correct nested HTML served after direct navigation and reload |
| Runtime | No browser JavaScript errors in browser flow; no AndroidRuntime crash observed |

Logs and representative screenshots are in this directory's `qa/` folder. QA used its own database and API on port 4100; it did not reset the user's live airport records. The API on port 4000 uses the preserved project database.

## Scope and remaining limits

- No physical phone was connected. OEM-specific keyboards, real GPS accuracy, older Android versions and physical-device Wi-Fi/firewall behavior have not been verified.
- Location denial was tested; no live road routing or driver tracking is provided. Custom addresses/GPS coordinates use a disclosed illustrative distance.
- This is a debug-signed hackathon build, not a Play Store release. No release keystore was created.
- No public HTTPS backend was deployed. The default is `http://10.16.200.224:4000/api/v1`; keep the Mac API running and use the same reachable LAN, or change the backend in Profile.
- Authentication, identity checks, drivers, transport and payments are simulations. The inherited mock authentication is not a production authentication system.
- Favorites are device-local. Ride history, quotes, status events, schedules and ratings persist in SQLite.
- Native build emits upstream dependency/deprecation warnings; compilation, APK signature verification and installation succeed.

See `../../ANDROID_BUILD_GUIDE.md` for install, backend and rebuild commands.
