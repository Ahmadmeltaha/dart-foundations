import { forwardRef, useImperativeHandle, useState, useEffect, useRef } from 'react';

export interface CountdownTimerWidgetRef {
  start: (durationSeconds?: number) => void;
  pause: () => void;
  reset: () => void;
}

export const CountdownTimerWidget = forwardRef<CountdownTimerWidgetRef, {
  initialDuration: number;
  onEnd: () => void;
}>(({ initialDuration, onEnd }, ref) => {
  // Validate initialDuration
  if (initialDuration < 0) {
    throw new Error('initialDuration must be >= 0');
  }

  const [time, setTime] = useState<number>(initialDuration);
  const [isRunning, setIsRunning] = useState<boolean>(false);
  const [isPaused, setIsPaused] = useState<boolean>(false);
  
  const intervalRef = useRef<NodeJS.Timeout | null>(null);
  const timeRef = useRef<number>(initialDuration);
  const isRunningRef = useRef<boolean>(false);
  const isPausedRef = useRef<boolean>(false);

  // Sync refs with state changes
  useEffect(() => {
    timeRef.current = time;
  }, [time]);

  useEffect(() => {
    isRunningRef.current = isRunning;
  }, [isRunning]);

  useEffect(() => {
    isPausedRef.current = isPaused;
  }, [isPaused]);

  // Cleanup on unmount
  useEffect(() => {
    return () => {
      if (intervalRef.current) {
        clearInterval(intervalRef.current);
      }
    };
  }, []);

  // Timer effect
  useEffect(() => {
    if (!isRunning || isPaused) return;

    intervalRef.current = setInterval(() => {
      setTime(prev => {
        if (prev <= 1) {
          // Clear interval before updating state to avoid race
          if (intervalRef.current) {
            clearInterval(intervalRef.current);
            intervalRef.current = null;
          }
          // Only trigger onEnd if still running at the moment of reaching zero
          if (isRunningRef.current && !isPausedRef.current) {
            onEnd();
          }
          return 0;
        }
        return prev - 1;
      });
    }, 1000);

    return () => {
      if (intervalRef.current) {
        clearInterval(intervalRef.current);
      }
    };
  }, [isRunning, isPaused, onEnd]);

  // Expose imperative methods
  useImperativeHandle(ref, () => ({
    start: (durationSeconds?: number) => {
      const duration = durationSeconds !== undefined ? durationSeconds : initialDuration;
      if (duration < 0) {
        throw new Error('start duration must be >= 0');
      }
      setTime(duration);
      timeRef.current = duration;
      setIsRunning(true);
      setIsPaused(false);
    },
    pause: () => {
      if (isRunning && !isPaused) {
        setIsPaused(true);
        if (intervalRef.current) {
          clearInterval(intervalRef.current);
          intervalRef.current = null;
        }
      }
    },
    reset: () => {
      if (intervalRef.current) {
        clearInterval(intervalRef.current);
        intervalRef.current = null;
      }
      setTime(initialDuration);
      timeRef.current = initialDuration;
      setIsRunning(false);
      setIsPaused(false);
    }
  }));

  // Format time into HH:MM:SS
  const hours = Math.floor(time / 3600);
  const minutes = Math.floor((time % 3600) / 60);
  const seconds = time % 60;
  const formattedTime = `${hours.toString().padStart(2, '0')}:${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;

  // Calculate circular progress ring properties
  const radius = 40;
  const circumference = 2 * Math.PI * radius;
  const progress = time > 0 ? (time / initialDuration) : 0;
  const strokeDasharray = `${circumference} ${circumference}`;
  const strokeDashoffset = circumference - (progress * circumference);

  return (
    <div className="flex flex-col items-center justify-center h-full p-4">
      <div className="text-center mb-8 relative">
        <svg className="w-32 h-32 mx-auto" viewBox="0 0 100 100">
          <circle
            cx="50"
            cy="50"
            r={radius}
            stroke="currentColor"
            strokeWidth="8"
            fill="transparent"
            className="text-gray-200"
          />
          <circle
            cx="50"
            cy="50"
            r={radius}
            stroke="currentColor"
            strokeWidth="8"
            fill="transparent"
            strokeDasharray={strokeDasharray}
            strokeDashoffset={strokeDashoffset}
            className={`transition-all duration-1000 ease-linear ${
              time === 0 ? 'text-red-500' : 'text-blue-600'
            }`}
            transform="rotate(-90 50 50)"
          />
        </svg>
        <div className="absolute inset-0 flex items-center justify-center">
          <span className="text-4xl md:text-5xl font-bold tracking-tight">
            {formattedTime}
          </span>
        </div>
      </div>

      <div className="flex gap-4">
        <button
          type="button"
          onClick={() => {
            if (isRunning && !isPaused) {
              // already running and not paused → pause
              if (ref && typeof ref === 'object' && 'current' in ref && ref.current?.pause) {
                ref.current.pause();
              }
            } else if (isPaused) {
              // was paused → resume
              if (ref && typeof ref === 'object' && 'current' in ref && ref.current?.start) {
                ref.current.start();
              }
            } else {
              // stopped → start
              if (ref && typeof ref === 'object' && 'current' in ref && ref.current?.start) {
                ref.current.start();
              }
            }
          }}
          disabled={time === 0 && !isRunning}
          className={`px-6 py-3 rounded-lg font-medium transition-colors ${
            time === 0 && !isRunning
              ? 'bg-gray-300 text-gray-500 cursor-not-allowed'
              : isRunning && !isPaused
              ? 'bg-yellow-600 hover:bg-yellow-700 text-white'
              : 'bg-blue-600 hover:bg-blue-700 text-white'
          }`}
        >
          {isRunning && !isPaused ? 'Pause' : isPaused ? 'Resume' : 'Start'}
        </button>

        <button
          type="button"
          onClick={() => {
            if (ref && typeof ref === 'object' && 'current' in ref && ref.current?.reset) {
              ref.current.reset();
            }
          }}
          className="px-6 py-3 bg-green-600 hover:bg-green-700 text-white rounded-lg font-medium transition-colors"
        >
          Reset
        </button>
      </div>
    </div>
  );
});

CountdownTimerWidget.displayName = 'CountdownTimerWidget';