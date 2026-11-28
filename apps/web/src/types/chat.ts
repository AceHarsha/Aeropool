export interface ChatMessage {
  id: string;
  sender: 'user' | 'bot' | 'system';
  text: string;
  timestamp: string;
  card?: ChatCard;
  quickReplies?: string[];
}

export type ChatCard =
  | {
      type: 'pool_match';
      data: {
        poolId: string;
        flightNumber: string;
        origin: string;
        destination: string;
        coTravellers: Array<{
          name: string;
          company?: string;
          avatar?: string;
          verified: boolean;
        }>;
        farePaise: number;
        soloFarePaise: number;
        savingsPercent: number;
        seatsAvailable: number;
        pickupReadyTime: string;
      };
    }
  | {
      type: 'fare_breakdown';
      data: {
        poolId?: string;
        route: string;
        soloFarePaise: number;
        poolFarePaise: number;
        savingsPaise: number;
        savingsPercent: number;
        membersCount: number;
        t45Protected: boolean;
      };
    }
  | {
      type: 't45_guarantee';
      data: {
        flightNumber: string;
        cutoffTime: string;
        status: 'PROTECTED' | 'FALLBACK_OFFERED' | 'CONFIRMED';
        soloCabOffer?: { price: number; eta: string };
        shuttleOffer?: { price: number; departure: string };
        description: string;
      };
    }
  | {
      type: 'city_ride';
      data: {
        quoteId: string;
        vehicleType: 'CAB_ECONOMY' | 'CAB_PREMIUM' | 'AUTO' | 'MOTO';
        pickup: string;
        dropoff: string;
        fare: number;
        etaMinutes: number;
        status?: string;
      };
    }
  | {
      type: 'rides_list';
      data: {
        rides: Array<{
          id: string;
          type: 'AIRPORT_POOL' | 'CITY_CAB' | 'FALLBACK';
          route: string;
          status: string;
          fare: number;
          time: string;
        }>;
      };
    };
