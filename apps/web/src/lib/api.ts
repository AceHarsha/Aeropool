import {
  ApiResponse,
  UserDTO,
  FlightDTO,
  PoolDTO,
  PoolMatchResult,
  FareSplitDetails,
  FallbackOfferDTO,
  VerificationMethod,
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

  async request<T>(path: string, options: RequestInit = {}): Promise<T> {
    const primaryBase = getApiBaseUrl();
    const primaryUrl = `${primaryBase}${path}`;

    let res: Response | null = null;
    try {
      res = await fetch(primaryUrl, {
        signal: AbortSignal.timeout(10000),
        ...options,
        headers: {
          ...this.getHeaders(),
          ...options.headers,
        },
      });
    } catch (primaryErr) {
      // If primary relative /api/v1 failed, attempt direct port 4000 or vice versa
      const fallbackUrl = primaryUrl.startsWith('/api/v1')
        ? `http://localhost:4000/api/v1${path}`
        : (primaryUrl.includes(':4000') ? `/api/v1${path}` : null);

      if (fallbackUrl) {
        try {
          res = await fetch(fallbackUrl, {
            signal: AbortSignal.timeout(10000),
            ...options,
            headers: {
              ...this.getHeaders(),
              ...options.headers,
            },
          });
        } catch {}
      }

      if (!res) {
        throw new Error('Cannot reach AeroPool. Check your connection and the backend address in Profile, then retry.');
      }
    }

    const data: ApiResponse<T> = await res.json().catch(() => ({
      success: false,
      error: { code: 'NETWORK_ERROR', message: 'Failed to parse response' },
    }));

    if (!res.ok || !data.success) {
      throw new Error(data.error?.message || `Request failed with status ${res.status}`);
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
