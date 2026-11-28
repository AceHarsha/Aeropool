'use client';

import React from 'react';

interface StepProgressProps {
  currentStep: number;
}

const STEPS = [
  'Setup',
  'FlightSync',
  'PoolRadar',
  'Trust',
  'Fare',
  'Confirmed',
];

export function StepProgress({ currentStep }: StepProgressProps) {
  return (
    <div className="py-2.5 mb-2">
      <div className="flex items-center justify-between relative">
        <div className="absolute top-1/2 left-0 right-0 h-0.5 bg-gray-200 -translate-y-1/2 z-0" />
        <div
          className="absolute top-1/2 left-0 h-0.5 bg-electric-500 -translate-y-1/2 z-0 transition-all duration-300"
          style={{ width: `${((currentStep - 1) / (STEPS.length - 1)) * 100}%` }}
        />

        {STEPS.map((step, idx) => {
          const stepNum = idx + 1;
          const isDone = stepNum < currentStep;
          const isCurrent = stepNum === currentStep;

          return (
            <div key={step} className="flex flex-col items-center relative z-10">
              <div
                className={`w-6 h-6 rounded-full flex items-center justify-center text-[10px] font-bold transition-all ${
                  isCurrent
                    ? 'bg-electric-500 text-white ring-4 ring-electric-100 shadow'
                    : isDone
                    ? 'bg-emerald-600 text-white'
                    : 'bg-white text-gray-400 border-2 border-gray-200'
                }`}
              >
                {isDone ? '✓' : stepNum}
              </div>
              <span
                className={`text-[9px] mt-1 font-medium transition-colors hidden sm:block ${
                  isCurrent ? 'text-electric-600 font-bold' : isDone ? 'text-emerald-700' : 'text-gray-400'
                }`}
              >
                {step}
              </span>
            </div>
          );
        })}
      </div>
    </div>
  );
}
