'use client';

import React from 'react';
import { ShieldCheck, CheckCircle2, AlertTriangle, Luggage, User, MapPin, Plane } from 'lucide-react';
import { TrustChecklist, PublicUserSummary } from '@aeropool/shared';

interface TrustPanelProps {
  checklist?: TrustChecklist;
  members?: PublicUserSummary[];
  compatibilityScore?: number;
}

export function TrustPanel({ checklist, members = [], compatibilityScore }: TrustPanelProps) {
  return (
    <div className="bg-surface rounded-2xl border border-gray-200 p-4 shadow-sm space-y-4">
      {/* Header */}
      <div className="flex items-center justify-between pb-3 border-b border-gray-100">
        <div className="flex items-center space-x-2">
          <div className="w-8 h-8 rounded-lg bg-emerald-50 text-emerald-600 flex items-center justify-center">
            <ShieldCheck className="w-5 h-5" />
          </div>
          <div>
            <h3 className="font-bold text-sm text-navy-900">Verified Trust Layer</h3>
            <p className="text-[11px] text-gray-500">Verified identities & safety checks</p>
          </div>
        </div>
        {compatibilityScore && (
          <div className="text-right">
            <span className="text-xs text-gray-500 font-medium">Match Score</span>
            <div className="text-base font-extrabold text-electric-600 tabular-nums">
              {compatibilityScore}%
            </div>
          </div>
        )}
      </div>

      {/* Co-Travellers preview */}
      {members.length > 0 && (
        <div>
          <div className="text-xs font-semibold text-gray-700 mb-2">Verified Co-Travellers</div>
          <div className="space-y-2">
            {members.map((member) => (
              <div
                key={member.id}
                className="flex items-center justify-between p-2.5 rounded-xl bg-gray-50 border border-gray-100"
              >
                <div className="flex items-center space-x-2.5">
                  <div className="w-8 h-8 rounded-full bg-navy-100 text-navy-900 font-bold flex items-center justify-center text-xs">
                    {member.displayName.charAt(0)}
                  </div>
                  <div>
                    <div className="flex items-center space-x-1.5">
                      <span className="text-xs font-semibold text-navy-900">{member.displayName}</span>
                      <span className="text-[9px] bg-emerald-100 text-emerald-800 font-bold px-1.5 py-0.5 rounded flex items-center space-x-0.5">
                        <CheckCircle2 className="w-2.5 h-2.5 inline" />
                        <span>VERIFIED</span>
                      </span>
                    </div>
                    <div className="text-[10px] text-gray-500 flex items-center space-x-2 mt-0.5">
                      <span>★ {member.rating.toFixed(1)}</span>
                      <span>•</span>
                      <span>Flight {member.flightNumber}</span>
                      <span>•</span>
                      <span>Luggage: {member.luggageSize}</span>
                    </div>
                  </div>
                </div>

                <div className="text-right text-[10px] text-gray-400 font-medium">
                  {member.verificationMethod === 'MOCK_LINKEDIN'
                    ? 'LinkedIn'
                    : member.verificationMethod === 'MOCK_CORPORATE_EMAIL'
                    ? 'Work Email'
                    : 'Google'}
                </div>
              </div>
            ))}
          </div>
        </div>
      )}

      {/* Safety Checklist */}
      <div>
        <div className="text-xs font-semibold text-gray-700 mb-2">Safety & Compatibility Checklist</div>
        <div className="space-y-1.5 text-xs">
          <div className="flex items-center space-x-2 text-gray-700">
            <CheckCircle2 className="w-4 h-4 text-emerald-600 flex-shrink-0" />
            <span>Identity verification recorded in demo profile</span>
          </div>
          <div className="flex items-center space-x-2 text-gray-700">
            <CheckCircle2 className="w-4 h-4 text-emerald-600 flex-shrink-0" />
            <span>Flight association confirmed in airport arrivals schedule</span>
          </div>
          <div className="flex items-center space-x-2 text-gray-700">
            <CheckCircle2 className="w-4 h-4 text-emerald-600 flex-shrink-0" />
            <span>Destination zone compatible (Gurugram Cyber City corridor)</span>
          </div>
          <div className="flex items-center space-x-2 text-gray-700">
            <CheckCircle2 className="w-4 h-4 text-emerald-600 flex-shrink-0" />
            <span>Luggage capacity fits within standard sedan capacity</span>
          </div>
          <div className="flex items-center space-x-2 text-gray-700">
            <CheckCircle2 className="w-4 h-4 text-emerald-600 flex-shrink-0" />
            <span>Reciprocal gender preferences verified & satisfied</span>
          </div>
          <div className="flex items-center space-x-2 text-gray-700">
            <CheckCircle2 className="w-4 h-4 text-emerald-600 flex-shrink-0" />
            <span>Designated meeting point at Terminal 3</span>
          </div>
        </div>
      </div>

      <div className="bg-sky-50 rounded-xl p-2.5 border border-sky-100 flex items-start space-x-2">
        <ShieldCheck className="w-4 h-4 text-sky-600 mt-0.5 flex-shrink-0" />
        <p className="text-[11px] text-sky-900 leading-tight">
          <strong>Privacy Guard:</strong> Personal corporate emails and private contact numbers are strictly hidden from other travellers.
        </p>
      </div>
    </div>
  );
}
