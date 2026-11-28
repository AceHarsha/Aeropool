# AeroPool Comprehensive Bug Report (Phase 1 Audit)

The following bugs and architectural deficiencies were identified during Phase 1 testing across Desktop (1440x900, 1280x720), Tablet (768x1024), and Mobile (390x844) viewports.

| ID | Severity | Route | Steps to Reproduce | Expected Behavior | Actual Behavior | Root Cause |
|---|---|---|---|---|---|---|
| **BUG-CLOCK-01** | Medium | `/` (Global Header) | Load any page and observe the IST clock in `DemoTopBar` | Clock should display accurate `Asia/Kolkata` IST time and tick every single second without showing `--:--` | Clock is static between 5s polling intervals; does not advance seconds smoothly; previously showed `--:--` on slow API boot | `DemoTopBar` only formats `demoStatus.mockNow` without a client-side 1-second active ticker interval; lacks instant IST fallback on mount |
| **BUG-LAYOUT-01** | High | Global (All routes) | View application on desktop viewports (1440x900, 1280x720) | Responsive desktop layout: top navbar with desktop links, centered `max-w-7xl` container (up to ~1280px), multi-column layout, bottom nav hidden | Content is constrained inside a narrow mobile column (`max-w-md` ~448px) with a mobile bottom tab bar floating at the bottom | `MobileShell` and page containers hardcoded with `max-w-md` and fixed `bottom-nav` without responsive media query breakpoints |
| **BUG-CITY-01** | High | `/city` | Navigate to `/city` on cold start or when API is delayed | Page should render immediately with interactive pickup/drop inputs, quick chips, and vehicle selector | Page displays raw `<p>Loading City Rides…</p>` fallback during suspense bailout, and fails if backend locations are delayed | `Page` wraps `CityBooking` in `<Suspense>` without pre-seeded fallback locations; blocking fetch delays rendering |
| **BUG-AUTH-02** | Medium | `/login` | Enter `user@gmail.com` or `user@yahoo.com` in corporate email input and click Continue | Should reject personal email domains and prompt for a corporate/work domain | Accepts personal domains (`@gmail.com`) as verified corporate emails | Missing client-side and server-side domain filter checking for free email providers |
| **BUG-AUTH-03** | Medium | `/rides`, `/profile` | Access `/rides` or `/profile` directly after clearing `localStorage` | Should display friendly guest or sign-in callout with 1-click demo profile switchers | Header shows no user and city rides silently provisions a temporary guest account without airport verification context | Inconsistent session synchronization between City Rides guest sessions and Airport Pool verified accounts |
| **BUG-AEROBOT-01** | High | Global (All routes) | Look for floating AI booking assistant on page | Floating chat launcher pill (desktop) or sheet (mobile) to book rides conversationally | No AI chatbot assistant present | AeroBot component and `/api/chat` endpoint have not yet been implemented |

---

## Next Steps
Proceed to **Phase 2 (Fix)** to resolve all core functional bugs (Clock, Auth validation, City Rides loader, Error boundaries), followed by **Phase 3 (Desktop Redesign)** and **Phase 4 (AeroBot Chatbot)**.
