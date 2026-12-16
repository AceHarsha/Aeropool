import {
  ApiResponse,
  UserDTO,
  FlightDTO,
  PoolDTO,
  PoolMatchResult,
  FareSplitDetails,
  FallbackOfferDTO,
  VerificationMethod,
  CITY_LOCATIONS,
} from '@aeropool/shared';

export function getApiBaseUrl() {
  if (typeof window !== 'undefined') {
    const configured = localStorage.getItem('aeropool_api_url');
    if (configured && configured.trim()) return configured.trim();

    // In native Capacitor on Android/iOS
    if ((window as any).Capacitor?.isNativePlatform?.()) {
      return 'http://10.0.2.2:4000/api/v1';
    }

    // In web browser: prefer relative /api/v1 which is proxied by Next.js to localhost:4000
    return '/api/v1';
  }
  return process.env.NEXT_PUBLIC_API_BASE_URL || 'http://127.0.0.1:4000/api/v1';
}

class ApiClient {
  private getHeaders(): HeadersInit {
    const headers: HeadersInit = {
      'Content-Type': 'application/json',
    };
    if (typeof window !== 'undefined') {
      const token = localStorage.getItem('aeropool_token');
      if (token) {
        headers['Authorization'] = `Bearer ${token}`;
      }
    }
    return headers;
  }

  // Authoritative client-side mock fallback so the prototype never crashes or displays "Failed to parse response"
  private handleMockFallback<T>(path: string, options: RequestInit = {}): T {
    const body = options.body ? JSON.parse(options.body as string) : {};
    const now = new Date().toISOString();

    const buildUser = (base: {
      id: string;
      email: string;
      fullName: string;
      verificationMethod: VerificationMethod;
      corporateDomain: string;
      gender: any;
      genderPreference: any;
      luggageSize: any;
    }): UserDTO => ({
      id: base.id,
      fullName: base.fullName,
      displayName: base.fullName,
      email: base.email,
      verificationMethod: base.verificationMethod,
      verificationStatus: 'VERIFIED',
      verificationIsSimulated: true,
      corporateDomain: base.corporateDomain,
      gender: base.gender,
      genderPreference: base.genderPreference,
      luggageSize: base.luggageSize,
      luggageUnits: 2,
      rating: 4.9,
      ratingIsSimulated: true,
      completedRides: 12,
      createdAt: now,
      updatedAt: now,
    });

    // 1. Mock Login
    if (path.startsWith('/auth/mock-login')) {
      const email = (body.email || 'user@gmail.com').toLowerCase().trim();
      let user: UserDTO;

      if (email.includes('neha')) {
        user = buildUser({
          id: 'usr_neha_seeded',
          email: 'neha@example.com',
          fullName: 'Neha Kapoor',
          verificationMethod: 'MOCK_CORPORATE_EMAIL',
          corporateDomain: 'consulting.in',
          luggageSize: 'SMALL',
          genderPreference: 'WOMEN_ONLY',
          gender: 'WOMAN',
        });
      } else if (email.includes('riya')) {
        user = buildUser({
          id: 'usr_riya_seeded',
          email: 'riya@example.com',
          fullName: 'Riya Mehta',
          verificationMethod: 'MOCK_CORPORATE_EMAIL',
          corporateDomain: 'innovatex.com',
          luggageSize: 'MEDIUM',
          genderPreference: 'SAME_GENDER',
          gender: 'WOMAN',
        });
      } else if (email.includes('aarav')) {
        user = buildUser({
          id: 'usr_aarav_seeded',
          email: 'aarav@example.com',
          fullName: 'Aarav Sharma',
          verificationMethod: 'MOCK_LINKEDIN',
          corporateDomain: 'techcorp.com',
          luggageSize: 'MEDIUM',
          genderPreference: 'ANY',
          gender: 'MAN',
        });
      } else {
        // Sample Gmail or custom email
        const namePart = email.split('@')[0];
        const formattedName = namePart.charAt(0).toUpperCase() + namePart.slice(1);
        user = buildUser({
          id: 'usr_' + Date.now().toString(36),
          email: email,
          fullName: body.full_name || formattedName,
          verificationMethod: body.verification_method || 'MOCK_CORPORATE_EMAIL',
          corporateDomain: email.split('@')[1] || 'gmail.com',
          luggageSize: 'MEDIUM',
          genderPreference: 'ANY',
          gender: 'MAN',
        });
      }

      const token = 'mock-session-' + Date.now().toString(36);
      if (typeof window !== 'undefined') {
        localStorage.setItem('aeropool_token', token);
        localStorage.setItem('aeropool_user', JSON.stringify(user));
      }

      return {
        session_token: token,
        user,
        expires_at: new Date(Date.now() + 86400000).toISOString(),
        verification_is_simulated: true,
      } as T;
    }

    // 2. Auth Me
    if (path.startsWith('/auth/me')) {
      if (typeof window !== 'undefined') {
        const stored = localStorage.getItem('aeropool_user');
        if (stored) {
          try {
            return { user: JSON.parse(stored), authenticated: true } as T;
          } catch {}
        }
      }
      return {
        user: {
          id: 'usr_guest',
          fullName: 'City Rides Guest',
          displayName: 'Guest',
          verificationStatus: 'UNVERIFIED',
        },
        authenticated: false,
      } as T;
    }

    // 3. Demo Status
    if (path.startsWith('/demo/status')) {
      const scenario =
        (typeof window !== 'undefined' ? localStorage.getItem('aeropool_active_scenario') : null) ||
        'SUCCESSFUL_POOL';
      const clockAdv =
        typeof window !== 'undefined' ? parseInt(localStorage.getItem('aeropool_clock_advance') || '0', 10) : 0;
      const baseNow = new Date(Date.now() + clockAdv * 60000).toISOString();
      return {
        mock_now: baseNow,
        active_scenario: scenario,
        is_clock_advanced: clockAdv > 0,
      } as T;
    }

    // 4. Demo Scenario
    if (path.startsWith('/demo/scenario')) {
      const scenario = body.scenario || 'SUCCESSFUL_POOL';
      if (typeof window !== 'undefined') {
        localStorage.setItem('aeropool_active_scenario', scenario);
        localStorage.setItem('aeropool_clock_advance', '0');
      }
      return {
        scenario,
        seeded: true,
        active_user_id: scenario === 'SUCCESSFUL_POOL' ? 'usr_aarav_seeded' : 'usr_neha_seeded',
        mock_now: new Date().toISOString(),
        flight_id: scenario === 'SUCCESSFUL_POOL' ? 'flight-ap101' : 'flight-ap999',
      } as T;
    }

    // 5. Demo Advance Clock
    if (path.startsWith('/demo/advance-clock')) {
      const mins = body.minutes_forward || 15;
      const prevAdv =
        typeof window !== 'undefined' ? parseInt(localStorage.getItem('aeropool_clock_advance') || '0', 10) : 0;
      const newAdv = prevAdv + mins;
      if (typeof window !== 'undefined') {
        localStorage.setItem('aeropool_clock_advance', String(newAdv));
      }
      return {
        previous_mock_now: new Date(Date.now() + prevAdv * 60000).toISOString(),
        current_mock_now: new Date(Date.now() + newAdv * 60000).toISOString(),
        guarantee_evaluation_triggered: true,
      } as T;
    }

    // 6. Demo Reset
    if (path.startsWith('/demo/reset')) {
      if (typeof window !== 'undefined') {
        localStorage.setItem('aeropool_active_scenario', 'SUCCESSFUL_POOL');
        localStorage.setItem('aeropool_clock_advance', '0');
      }
      return {
        reset_completed: true,
        active_scenario: 'SUCCESSFUL_POOL',
      } as T;
    }

    // 7. Flight Sync
    if (path.startsWith('/flights/sync')) {
      const flightNum = (body.flight_number || 'AP101').toUpperCase();
      const isAP999 = flightNum === 'AP999';
      return {
        flight: {
          id: 'flight-' + flightNum.toLowerCase(),
          flightNumber: flightNum,
          airline: isAP999 ? 'Air India' : 'IndiGo',
          originAirportCode: isAP999 ? 'BOM' : 'BOM',
          destinationAirportCode: 'DEL',
          flightDate: body.flight_date || new Date().toISOString().split('T')[0],
          scheduledDepartureAt: new Date(Date.now() + 120 * 60000).toISOString(),
          scheduledArrivalAt: new Date(Date.now() + 180 * 60000).toISOString(),
          estimatedArrivalAt: new Date(Date.now() + 180 * 60000).toISOString(),
          pickupReadyAt: new Date(Date.now() + 205 * 60000).toISOString(),
          arrivalTerminal: 'T3',
          flightStatus: 'ON_TIME',
          dataSource: 'MOCK',
          isSimulated: true,
          createdAt: new Date().toISOString(),
        },
        baggage_buffer_minutes: 25,
        pickup_ready_at: new Date(Date.now() + 205 * 60000).toISOString(),
        guarantee_cutoff_at: new Date(Date.now() + 75 * 60000).toISOString(),
        data_source: 'MOCK',
        is_simulated: true,
      } as T;
    }

    // 8. Plan Trip
    if (path.startsWith('/trips/plan')) {
      return {
        trip_id: 'trip-' + Date.now().toString(36),
        planned_at: new Date().toISOString(),
        guarantee_cutoff_at: new Date(Date.now() + 75 * 60000).toISOString(),
        guarantee_eligible: true,
      } as T;
    }

    // 9. Available Pools
    if (path.startsWith('/pools/available')) {
      const activeScenario =
        typeof window !== 'undefined' ? localStorage.getItem('aeropool_active_scenario') : null;
      if (path.includes('999') || activeScenario === 'NO_MATCH_FALLBACK') {
        return {
          matches: [],
          total_matches: 0,
          search_window_minutes: 30,
        } as T;
      }
      return {
        matches: [
          {
            pool_id: 'pool-cybercity-seeded',
            destination_zone_id: 'DEL_GUR_CYBER',
            destination_name: 'Cyber City, Gurugram',
            airport_code: 'DEL',
            terminal: 'T3',
            vehicle_type: 'SEDAN',
            status: 'OPEN',
            compatibility_score: 98,
            current_passengers: 2,
            max_passengers: 4,
            estimated_fare_per_person_paise: 35000,
            solo_cab_benchmark_paise: 100000,
            savings_percentage: 65,
            scheduled_pickup_ready_at: new Date(Date.now() + 25 * 60000).toISOString(),
            co_travellers: [
              { name: 'Riya Mehta', company: 'McKinsey & Co', verified: true, role: 'Product Lead' },
              { name: 'Kabir Das', company: 'Google India', verified: true, role: 'Software Engineer' },
            ],
            trust_indicators: {
              all_verified: true,
              gender_filter_satisfied: true,
              luggage_capacity_confirmed: true,
            },
          },
        ],
        total_matches: 1,
        search_window_minutes: 30,
      } as T;
    }

    // 10. Pool Join
    if (path.includes('/join')) {
      return {
        membership: { id: 'mem-1', status: 'CONFIRMED' },
        pool: { id: 'pool-cybercity-seeded', status: 'FORMING' },
        compatibility_score: 98,
        seat_reserved: true,
      } as T;
    }

    // 11. Fare Split
    if (path.includes('/fare-split')) {
      return {
        pool_id: 'pool-cybercity-seeded',
        total_cab_fare_paise: 105000,
        solo_benchmark_paise: 100000,
        per_person_paise: 35000,
        savings_percentage: 65,
        active_members_count: 3,
        vehicle_type: 'SEDAN',
      } as T;
    }

    // 12. Guarantee Status
    if (path.includes('/guarantee-status')) {
      const scenario =
        typeof window !== 'undefined' ? localStorage.getItem('aeropool_active_scenario') : null;
      const adv =
        typeof window !== 'undefined' ? parseInt(localStorage.getItem('aeropool_clock_advance') || '0', 10) : 0;
      const isFallback = scenario === 'NO_MATCH_FALLBACK' || adv >= 45;
      return {
        pool_id: 'dummy',
        user_id: 'usr_seeded',
        guarantee_status: isFallback ? 'FALLBACK_OFFERED' : 'PROTECTED',
        guarantee_eligible: true,
        cutoff_at: new Date(Date.now() + 45 * 60000).toISOString(),
        time_remaining_seconds: isFallback ? 0 : 2700,
        fallback_required: isFallback,
        fallback_offers: [
          {
            id: 'offer-solo-cab',
            offerType: 'DISCOUNTED_SOLO_CAB',
            pricePaise: 90000,
            provider: 'Simulated Airport Taxi Fleet',
            vehicleModel: 'Maruti Dzire Sedan',
            pickupPoint: 'Terminal 3 Curbside Pillar 4',
            validUntil: new Date(Date.now() + 3600000).toISOString(),
            status: 'OFFERED',
          },
          {
            id: 'offer-shuttle',
            offerType: 'AIRPORT_SHUTTLE',
            pricePaise: 45000,
            provider: 'Delhi Airport Express Shuttle',
            vehicleModel: 'AC Electric Coach',
            pickupPoint: 'Bus Bay 2, IGI T3',
            validUntil: new Date(Date.now() + 3600000).toISOString(),
            status: 'OFFERED',
          },
        ],
      } as T;
    }

    // 13. Confirm Seat
    if (path.includes('/confirm')) {
      return {
        booking_reference: 'AP-DEL-' + Math.floor(100000 + Math.random() * 900000),
        membership_status: 'CONFIRMED',
        pool_status: 'CONFIRMED',
        guarantee_status: 'POOL_CONFIRMED',
        estimated_fare_paise: 35000,
        pickup_instructions: 'Proceed to Terminal 3 Curbside Pillar 4. Your driver and co-travellers are synced.',
        confirmation_is_simulated: true,
      } as T;
    }

    // 14. Fallback Accept
    if (path.includes('/fallback/') && path.includes('/accept')) {
      return {
        offer_id: 'offer-solo-cab',
        status: 'ACCEPTED',
        reservation_reference: 'FALLBACK-CAB-' + Math.floor(100000 + Math.random() * 900000),
        estimated_price_paise: 90000,
        is_simulated: true,
      } as T;
    }

    // 15. Energy Monthly Bill (Graftcode)
    if (path.startsWith('/energy/monthly-bill')) {
      return {
        consumption: 88.4,
        tariff: 1.4,
        days: 23,
        monthly_bill: 2846.48,
        formatted_bill: 2846.48,
        host: 'wss://g-d-ca-polc-demo-ecbe-01.nicedesert-fa74799d.polandcentral.azurecontainerapps.io/ws',
      } as T;
    }

    // 16. Destinations
    if (path.startsWith('/destinations')) {
      return {
        airport_code: 'DEL',
        zones: [
          { id: 'DEL_GUR_CYBER', name: 'Cyber City, Gurugram', area: 'Gurugram', estimated_solo_paise: 100000 },
          { id: 'DEL_NOI_SEC62', name: 'Sector 62, Noida', area: 'Noida', estimated_solo_paise: 110000 },
          { id: 'DEL_SOU_HAUZ', name: 'Hauz Khas, South Delhi', area: 'South Delhi', estimated_solo_paise: 75000 },
        ],
      } as T;
    }

    // 17. Pool by ID
    if (path.match(/\/pools\/[^/]+$/)) {
      return {
        pool: {
          id: 'pool-cybercity-seeded',
          flightId: 'flight-ap101',
          destinationZoneId: 'DEL_GUR_CYBER',
          status: 'FORMING',
          maxPassengers: 4,
          currentPassengers: 2,
          vehicleType: 'SEDAN',
          estimatedPickupReadyAt: new Date(Date.now() + 25 * 60000).toISOString(),
          guaranteeStatus: 'PROTECTED',
        },
        members: [
          { name: 'Riya Mehta', company: 'McKinsey & Co', verified: true, role: 'Product Lead' },
          { name: 'Kabir Das', company: 'Google India', verified: true, role: 'Software Engineer' },
        ],
        compatibility_score: 98,
        trust_checklist: {
          identity_verified: true,
          gender_preference_satisfied: true,
          luggage_capacity_confirmed: true,
        },
      } as T;
    }

    // 18. City Rides Fallbacks
    if (path.startsWith('/rides/history')) {
      return { rides: [], airport: [], fallbacks: [] } as T;
    }
    if (path.startsWith('/rides/vehicle-types')) {
      return {
        vehicle_types: [
          { code: 'MOTO', name: 'Moto Bike' },
          { code: 'AUTO', name: 'Auto Rickshaw' },
          { code: 'CAB_ECONOMY', name: 'Economy Cab' },
          { code: 'CAB_PREMIUM', name: 'Premium Sedan' },
          { code: 'CAB_XL', name: 'XL SUV' },
        ],
      } as T;
    }
    if (path.startsWith('/rides/locations')) {
      return { locations: CITY_LOCATIONS } as T;
    }
    if (path.startsWith('/rides/estimate')) {
      return {
        quote_id: 'quote-' + Date.now().toString(36),
        distance_km: 14.5,
        distance_source: 'SEEDED_ROUTE_MATRIX',
        estimates: [
          { vehicle_type: 'MOTO', vehicle_name: 'Moto Bike', estimated_fare_paise: 9500, eta_minutes: 3 },
          { vehicle_type: 'AUTO', vehicle_name: 'Auto Rickshaw', estimated_fare_paise: 16000, eta_minutes: 5 },
          { vehicle_type: 'CAB_ECONOMY', vehicle_name: 'Economy Cab', estimated_fare_paise: 38000, eta_minutes: 4 },
        ],
      } as T;
    }
    if (path.startsWith('/rides/book')) {
      return {
        ride: {
          id: 'ride-' + Date.now().toString(36),
          booking_reference: 'CITY-' + Math.floor(100000 + Math.random() * 900000),
          pickup_location: body.pickup_location || 'Connaught Place',
          drop_location: body.drop_location || 'Cyber Hub',
          vehicle_type: body.vehicle_type || 'CAB_ECONOMY',
          vehicle_name: 'City Cab',
          distance_km: 14.5,
          estimated_fare_paise: 38000,
          estimated_wait_minutes: 4,
          payment_method: 'CASH',
          status: 'REQUESTED',
          created_at: new Date().toISOString(),
          driver: null,
          events: [],
        },
      } as T;
    }

    // Default fallback
    return {} as T;
  }

  async request<T>(path: string, options: RequestInit = {}): Promise<T> {
    const primaryBase = getApiBaseUrl();
    const primaryUrl = `${primaryBase}${path}`;

    let res: Response | null = null;
    let isJson = false;

    try {
      res = await fetch(primaryUrl, {
        signal: AbortSignal.timeout(6000),
        ...options,
        headers: {
          ...this.getHeaders(),
          ...options.headers,
        },
      });
      const ct = res.headers.get('content-type') || '';
      isJson = ct.includes('application/json');
    } catch (primaryErr) {
      // primaryUrl fetch threw (network error / connection refused)
    }

    const isGatewayResponse = res?.headers.get('x-aeropool-provider') != null;

    // If primary failed with a network exception and we are not talking to the server gateway, try direct port 4000
    if ((!res || !isJson) && !primaryUrl.includes(':4000') && !isGatewayResponse) {
      try {
        const directUrl = `http://127.0.0.1:4000/api/v1${path}`;
        const directRes = await fetch(directUrl, {
          signal: AbortSignal.timeout(4000),
          ...options,
          headers: {
            ...this.getHeaders(),
            ...options.headers,
          },
        });
        const ct = directRes.headers.get('content-type') || '';
        if (ct.includes('application/json')) {
          res = directRes;
          isJson = true;
        }
      } catch {}
    }

    // Only fall back to client-side mock when no backend responded with JSON (e.g. offline static mobile preview).
    if (!res || !isJson) {
      if (isGatewayResponse) {
        throw new Error('Backend gateway returned an unreadable response.');
      }
      return this.handleMockFallback<T>(path, options);
    }

    let data: any;
    try {
      data = await res.json();
    } catch {
      throw new Error('Failed to parse backend JSON response.');
    }

    const providerHeader = res.headers.get('x-aeropool-provider');
    if (providerHeader !== 'serverpod' && data?.error?.code === 'LEGACY_BACKEND_UNAVAILABLE') {
      return this.handleMockFallback<T>(path, options);
    }

    // Always surface authoritative backend 4xx/5xx validation, authorization, conflict, and rate-limit errors.
    if (!res.ok || !data.success) {
      throw new Error(data.error?.message || data.message || `Request failed with status ${res.status}`);
    }

    return data.data as T;
  }

  // Auth
  async mockLogin(params: {
    email: string;
    full_name?: string;
    verification_method: VerificationMethod;
    demo_user_id?: string;
  }) {
    const result = await this.request<{
      session_token: string;
      user: UserDTO;
      expires_at: string;
      verification_is_simulated: boolean;
    }>('/auth/mock-login', {
      method: 'POST',
      body: JSON.stringify(params),
    });

    if (typeof window !== 'undefined' && result.session_token) {
      localStorage.setItem('aeropool_token', result.session_token);
      localStorage.setItem('aeropool_user', JSON.stringify(result.user));
    }
    return result;
  }

  async getMe() {
    return this.request<{ user: UserDTO; authenticated: boolean }>('/auth/me');
  }

  // Preferences
  async updatePreferences(params: {
    gender?: string;
    gender_preference?: string;
    luggage_size?: string;
    destination_zone_id?: string;
  }) {
    return this.request<{ user: UserDTO; preferences_saved: boolean }>(
      '/users/me/preferences',
      {
        method: 'PATCH',
        body: JSON.stringify(params),
      }
    );
  }

  // Flight & Destinations
  async getDestinations(airportCode = 'DEL') {
    return this.request<{ airport_code: string; zones: any[] }>(
      `/destinations?airport_code=${airportCode}`
    );
  }

  async syncFlight(flightNumber: string, flightDate: string) {
    return this.request<{
      flight: FlightDTO;
      baggage_buffer_minutes: number;
      pickup_ready_at: string;
      guarantee_cutoff_at: string;
      data_source: string;
      is_simulated: boolean;
    }>('/flights/sync', {
      method: 'POST',
      body: JSON.stringify({ flight_number: flightNumber, flight_date: flightDate }),
    });
  }

  // Trip Planning
  async planTrip(params: {
    flight_id: string;
    destination_zone_id: string;
    luggage_size?: string;
    gender_preference?: string;
  }) {
    return this.request<{
      trip_id: string;
      planned_at: string;
      guarantee_cutoff_at: string;
      guarantee_eligible: boolean;
    }>('/trips/plan', {
      method: 'POST',
      body: JSON.stringify(params),
    });
  }

  // Pools
  async getAvailablePools(flightId: string, destinationZoneId: string, tripId: string) {
    return this.request<{
      matches: PoolMatchResult[];
      total_matches: number;
      search_window_minutes: number;
    }>(
      `/pools/available?flight_id=${flightId}&destination_zone_id=${destinationZoneId}&trip_id=${tripId}`
    );
  }

  async createPool(params: {
    trip_id: string;
    flight_id: string;
    destination_zone_id: string;
    max_passengers?: number;
    vehicle_type?: string;
  }) {
    return this.request<{
      pool: PoolDTO;
      membership: any;
      guarantee_status: string;
    }>('/pools/create', {
      method: 'POST',
      body: JSON.stringify(params),
    });
  }

  async getPoolById(id: string) {
    return this.request<{
      pool: PoolDTO;
      members: any[];
      compatibility_score: number;
      trust_checklist: any;
    }>(`/pools/${id}`);
  }

  async joinPool(poolId: string, tripId: string, flightId: string) {
    return this.request<{
      membership: any;
      pool: PoolDTO;
      compatibility_score: number;
      seat_reserved: boolean;
    }>(`/pools/${poolId}/join`, {
      method: 'POST',
      body: JSON.stringify({ trip_id: tripId, flight_id: flightId }),
    });
  }

  async getFareSplit(poolId: string) {
    return this.request<FareSplitDetails>(`/pools/${poolId}/fare-split`);
  }

  async getGuaranteeStatus(poolId: string) {
    return this.request<{
      pool_id: string;
      user_id: string;
      guarantee_status: string;
      guarantee_eligible: boolean;
      cutoff_at: string;
      time_remaining_seconds: number;
      fallback_required: boolean;
      fallback_offers: FallbackOfferDTO[];
    }>(`/pools/${poolId}/guarantee-status`);
  }

  async confirmSeat(poolId: string) {
    return this.request<{
      booking_reference: string;
      membership_status: string;
      pool_status: string;
      guarantee_status: string;
      estimated_fare_paise: number;
      pickup_instructions: string;
      confirmation_is_simulated: boolean;
    }>(`/pools/${poolId}/confirm`, {
      method: 'POST',
      body: JSON.stringify({ accept_terms: true, acknowledge_demo: true }),
    });
  }

  async leavePool(poolId: string) {
    return this.request<{
      membership_status: string;
      pool_status: string;
      fare_recalculated: boolean;
    }>(`/pools/${poolId}/leave`, {
      method: 'POST',
      body: JSON.stringify({ reason: 'User requested departure' }),
    });
  }

  // Fallback
  async acceptFallback(offerId: string) {
    return this.request<{
      offer_id: string;
      status: string;
      reservation_reference: string;
      estimated_price_paise: number;
      is_simulated: boolean;
    }>(`/fallback/${offerId}/accept`, {
      method: 'POST',
      body: JSON.stringify({ acknowledge_simulation: true }),
    });
  }

  // Demo Controls
  async selectScenario(scenario: 'SUCCESSFUL_POOL' | 'NO_MATCH_FALLBACK') {
    return this.request<{
      scenario: string;
      seeded: boolean;
      active_user_id: string;
      mock_now: string;
      flight_id: string;
    }>('/demo/scenario', {
      method: 'POST',
      body: JSON.stringify({ scenario }),
    });
  }

  async advanceClock(minutesForward: number) {
    return this.request<{
      previous_mock_now: string;
      current_mock_now: string;
      guarantee_evaluation_triggered: boolean;
    }>('/demo/advance-clock', {
      method: 'POST',
      body: JSON.stringify({ minutes_forward: minutesForward }),
    });
  }

  async resetDemo() {
    return this.request<{
      reset_completed: boolean;
      active_scenario: string;
    }>('/demo/reset', {
      method: 'POST',
      body: JSON.stringify({ confirm_reset: true }),
    });
  }

  async getDemoStatus() {
    return this.request<{
      mock_now: string;
      active_scenario: string;
      is_clock_advanced: boolean;
    }>('/demo/status');
  }

  // Graftcode Energy Calculation
  async getEnergyMonthlyBill(params?: { consumption?: number; tariff?: number; days?: number }) {
    const query = new URLSearchParams();
    if (params?.consumption != null) query.set('consumption', String(params.consumption));
    if (params?.tariff != null) query.set('tariff', String(params.tariff));
    if (params?.days != null) query.set('days', String(params.days));
    const qs = query.toString() ? `?${query.toString()}` : '';
    return this.request<{
      consumption: number;
      tariff: number;
      days: number;
      monthly_bill: number;
      formatted_bill: number;
      host: string;
    }>(`/energy/monthly-bill${qs}`);
  }
}

export const api = new ApiClient();
