import { useState, useEffect, useRef } from 'react';

/**
 * Custom React hook for a client-side countdown timer.
 * Manages state and side effects for a single-instance countdown.
 *
 * @returns An object containing:
 *   - `time`: formatted remaining time as 'HH:MM:SS', or empty string if idle/completed
 *   - `isRunning`: true only while actively counting down (interval active & time > 0)
 *   - `isCompleted`: true when timer has reached 00:00:00 and auto-stopped
 *   - `start`: initialize or resume countdown from given total seconds
 *   - `stop`: pause the timer
 *   - `reset`: stop and reset internal state to initial values
 */
export function useCountdownTimer() {
  const [time, setTime] = useState<string>('');
  const [isRunning, setIsRunning] = useState<boolean>(false);
  const [isCompleted, setIsCompleted] = useState<boolean>(false);

  const intervalRef = useRef<NodeJS.Timeout | null>(null);
  const timeRemainingRef = useRef<number | null>(null);
  const durationRef = useRef<number>(0);

  // Helper to format seconds into HH:MM:SS
  const formatTime = (seconds: number): string => {
    const h = Math.floor(seconds / 3600);
    const m = Math.floor((seconds % 3600) / 60);
    const s = seconds % 60;
    return `${h.toString().padStart(2, '0')}:${m.toString().padStart(2, '0')}:${s.toString().padStart(2, '0')}`;
  };

  // Cleanup on unmount
  useEffect(() => {
    return () => {
      if (intervalRef.current) {
        clearInterval(intervalRef.current);
      }
    };
  }, []);

  const start = (durationSeconds: number): void => {
    // Validate: must be positive integer
    if (!Number.isInteger(durationSeconds) || durationSeconds < 1) {
      throw new Error('durationSeconds must be a positive integer');
    }

    // If already running, no-op
    if (isRunning) return;

    // Reset completion state
    setIsCompleted(false);

    // Initialize refs
    const totalSeconds = Math.floor(durationSeconds);
    durationRef.current = totalSeconds;
    timeRemainingRef.current = totalSeconds;
    setTime(formatTime(totalSeconds));
    setIsRunning(true);

    // Clear any existing interval
    if (intervalRef.current) {
      clearInterval(intervalRef.current);
    }

    // Start new interval
    intervalRef.current = setInterval(() => {
      if (timeRemainingRef.current === null) return;

      timeRemainingRef.current -= 1;

      if (timeRemainingRef.current <= 0) {
        timeRemainingRef.current = 0;
        setTime('00:00:00');
        setIsRunning(false);
        setIsCompleted(true);
        if (intervalRef.current) {
          clearInterval(intervalRef.current);
          intervalRef.current = null;
        }
      } else {
        setTime(formatTime(timeRemainingRef.current));
      }
    }, 1000);
  };

  const stop = (): void => {
    if (!isRunning || isCompleted) return;

    if (intervalRef.current) {
      clearInterval(intervalRef.current);
      intervalRef.current = null;
    }
    setIsRunning(false);
  };

  const reset = (): void => {
    if (intervalRef.current) {
      clearInterval(intervalRef.current);
      intervalRef.current = null;
    }
    timeRemainingRef.current = null;
    durationRef.current = 0;
    setTime('');
    setIsRunning(false);
    setIsCompleted(false);
  };

  return {
    time,
    isRunning,
    isCompleted,
    start,
    stop,
    reset,
  };
}