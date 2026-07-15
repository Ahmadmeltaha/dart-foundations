'use client';

import { useCountdownTimer } from '@/lib/timer';

export function CountdownTimerWidget({ initialDuration = 300 }: { initialDuration?: number }) {
  const {
    timeLeft,
    isRunning,
    isCompleted,
    start,
    stop,
    reset
  } = useCountdownTimer(initialDuration);

  // Format timeLeft (in seconds) into HH:MM:SS
  const hours = Math.floor(timeLeft / 3600);
  const minutes = Math.floor((timeLeft % 3600) / 60);
  const seconds = timeLeft % 60;

  const formattedTime = `${hours.toString().padStart(2, '0')}:${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;

  return (
    <div className="flex flex-col items-center justify-center h-full p-4">
      <div className="text-center mb-8">
        <div className="text-6xl font-bold tracking-tight">
          {formattedTime}
        </div>
      </div>

      <div className="flex gap-4">
        <button
          type="button"
          onClick={start}
          disabled={isRunning || isCompleted}
          className={`px-6 py-3 rounded-lg font-medium transition-colors ${
            isRunning || isCompleted
              ? 'bg-gray-300 text-gray-500 cursor-not-allowed'
              : 'bg-blue-600 hover:bg-blue-700 text-white'
          }`}
        >
          Start
        </button>

        <button
          type="button"
          onClick={stop}
          disabled={!isRunning || isCompleted}
          className={`px-6 py-3 rounded-lg font-medium transition-colors ${
            !isRunning || isCompleted
              ? 'bg-gray-300 text-gray-500 cursor-not-allowed'
              : 'bg-red-600 hover:bg-red-700 text-white'
          }`}
        >
          Stop
        </button>

        <button
          type="button"
          onClick={reset}
          disabled={false} // Reset is always enabled per AC and notes
          className="px-6 py-3 bg-green-600 hover:bg-green-700 text-white rounded-lg font-medium transition-colors"
        >
          Reset
        </button>
      </div>
    </div>
  );
}

export default CountdownTimerWidget;