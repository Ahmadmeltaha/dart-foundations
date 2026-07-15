'use client';

import { CountdownTimerWidget } from '@/components/CountdownTimerWidget.tsx';
import { useSearchParams } from 'next/navigation';

export default function TimerPage() {
  const searchParams = useSearchParams();
  const initialDuration = parseInt(searchParams.get('duration') || '60', 10);

  const handleEnd = () => {
    window.location.reload();
  };

  return (
    <div className="p-4 md:p-6 max-w-2xl mx-auto flex flex-col items-center justify-center min-h-screen">
      <h1 className="text-3xl font-bold mb-6">Live Countdown Timer</h1>
      <CountdownTimerWidget initialDuration={initialDuration} onEnd={handleEnd} />
    </div>
  );
}