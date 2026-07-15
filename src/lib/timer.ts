import { useState, useEffect, useRef, useCallback } from 'react';

interface CountdownTimerState {
  elapsed: number;
  duration: number;
  isRunning: boolean;
  onEndCallback: (() => void) | null;
}

interface CountdownTimerAPI {
  time: string;
  isRunning: boolean;
  start: (durationSeconds?: number) => void;
  stop: () => void;
  reset: () => void;
  onEnd: (callback: () => void) => void;
}

/**
 * React hook that manages a countdown timer with external control and lifecycle callbacks.
 * Returns time in MM:SS format, running state, and imperative controls.
 *
 * @param initialDurationSeconds - Initial duration in seconds. Must be non-negative and finite.
 * @returns Timer API object with time string, state, and control methods.
 */
export function useCountdownTimer(initialDurationSeconds: number): CountdownTimerAPI {
  // Validate input
  if (
    typeof initialDurationSeconds !== 'number' ||
    !isFinite(initialDurationSeconds) ||
    initialDurationSeconds < 0
  ) {
    throw new TypeError('initialDurationSeconds must be a non-negative finite number');
  }

  const [state, setState] = useState<CountdownTimerState>({
    elapsed: 0,
    duration: initialDurationSeconds,
    isRunning: false,
    onEndCallback: null,
  });

  const timeoutIdRef = useRef<NodeJS.Timeout | null>(null);
  const startTimeRef = useRef<number | null>(null);

  // Format time as MM:SS
  const formatTime = useCallback((seconds: number): string => {
    const mins = Math.floor(seconds / 60);
    const secs = Math.floor(seconds % 60);
    return `${mins.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}`;
  }, []);

  // Get current remaining time
  const getRemainingTime = useCallback((): number => {
    if (!state.isRunning) {
      return Math.max(0, state.duration - state.elapsed);
    }
    const now = Date.now();
    const elapsedSinceStart = startTimeRef.current ? now - startTimeRef.current : 0;
    const totalElapsed = state.elapsed + elapsedSinceStart;
    return Math.max(0, state.duration - totalElapsed);
  }, [state]);

  // Update state and trigger onEnd if needed
  const updateState = useCallback(() => {
    const remaining = getRemainingTime();
    if (remaining <= 0 && state.isRunning) {
      // Timer completed
      setState(prev => ({
        ...prev,
        isRunning: false,
        elapsed: prev.duration,
      }));
      if (state.onEndCallback) {
        state.onEndCallback();
        // Clear callback after invocation to ensure it's called only once
        setState(prev => ({ ...prev, onEndCallback: null }));
      }
    }
  }, [getRemainingTime, state]);

  // Effect for timer tick
  useEffect(() => {
    if (!state.isRunning) return;

    const tick = () => {
      updateState();
    };

    // Schedule next tick
    timeoutIdRef.current = setTimeout(tick, 100);

    return () => {
      if (timeoutIdRef.current) {
        clearTimeout(timeoutIdRef.current);
        timeoutIdRef.current = null;
      }
    };
  }, [state.isRunning, updateState]);

  // Start timer
  const start = useCallback((durationSeconds?: number) => {
    let newDuration = state.duration;
    if (typeof durationSeconds === 'number') {
      if (
        typeof durationSeconds !== 'number' ||
        !isFinite(durationSeconds) ||
        durationSeconds < 0
      ) {
        throw new TypeError('durationSeconds must be a non-negative finite number');
      }
      newDuration = durationSeconds;
    }

    // Reset elapsed and start fresh
    setState(prev => ({
      ...prev,
      elapsed: 0,
      duration: newDuration,
      isRunning: true,
      onEndCallback: prev.onEndCallback,
    }));
    startTimeRef.current = Date.now();
  }, [state.duration]);

  // Stop timer
  const stop = useCallback(() => {
    if (!state.isRunning) return;

    // Capture elapsed time up to now
    const now = Date.now();
    const elapsedSinceStart = startTimeRef.current ? now - startTimeRef.current : 0;
    const totalElapsed = state.elapsed + elapsedSinceStart;

    setState(prev => ({
      ...prev,
      isRunning: false,
      elapsed: totalElapsed,
    }));
    startTimeRef.current = null;
  }, [state.isRunning, state.elapsed]);

  // Reset timer completely
  const reset = useCallback(() => {
    // Clear any pending timeout
    if (timeoutIdRef.current) {
      clearTimeout(timeoutIdRef.current);
      timeoutIdRef.current = null;
    }

    // Reset internal state
    setState({
      elapsed: 0,
      duration: state.duration,
      isRunning: false,
      onEndCallback: state.onEndCallback,
    });
    startTimeRef.current = null;
  }, [state.duration, state.onEndCallback]);

  // Register onEnd callback
  const onEnd = useCallback((callback: () => void) => {
    setState(prev => ({ ...prev, onEndCallback: callback }));
  }, []);

  // Compute current formatted time
  const currentTime = formatTime(getRemainingTime());

  return {
    time: currentTime,
    isRunning: state.isRunning,
    start,
    stop,
    reset,
    onEnd,
  };
}