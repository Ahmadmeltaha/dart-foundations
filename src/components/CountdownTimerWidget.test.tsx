import { describe, it, expect, vi, beforeEach, afterEach } from 'vitest';
import { render, screen, fireEvent, waitFor } from '@testing-library/react';
import { CountdownTimerWidget } from '@/components/CountdownTimerWidget';
import { TimerContext, TimerProvider } from '@/contexts/TimerContext';

// Helper to create a controlled TimerProvider for testing
const TestTimerProvider = ({ children }: { children: React.ReactNode }) => {
  const startTimer = vi.fn();
  const stopTimer = vi.fn();
  const resetTimer = vi.fn();
  const timeRemaining = vi.ref(0); // default initial time is 0 (00:00:00)
  const isRunning = vi.ref(false);

  const value = {
    timeRemaining: timeRemaining.value,
    isRunning: isRunning.value,
    startTimer: () => {
      if (!isRunning.value) {
        isRunning.value = true;
        startTimer();
      }
    },
    stopTimer: () => {
      if (isRunning.value) {
        isRunning.value = false;
        stopTimer();
      }
    },
    resetTimer: () => {
      isRunning.value = false;
      timeRemaining.value = 0;
      resetTimer();
    },
  };

  return (
    <TimerContext.Provider value={value}>
      {children}
    </TimerContext.Provider>
  );
};

describe('CountdownTimerWidget', () => {
  beforeEach(() => {
    vi.clearAllMocks();
  });

  afterEach(() => {
    vi.resetAllMocks();
  });

  it('should render the initial state with \'00:00:00\' and disabled Stop/Reset buttons', () => {
    render(
      <TimerProvider>
        <CountdownTimerWidget />
      </TimerProvider>
    );

    expect(screen.getByText('00:00:00')).toBeInTheDocument();
    expect(screen.getByRole('button', { name: /start/i })).toBeEnabled();
    expect(screen.getByRole('button', { name: /stop/i })).toBeDisabled();
    expect(screen.getByRole('button', { name: /reset/i })).toBeDisabled();
  });

  it('should call startTimer when Start button is clicked and enable Stop/Reset', async () => {
    const startTimer = vi.fn();
    const stopTimer = vi.fn();
    const resetTimer = vi.fn();

    const value = {
      timeRemaining: 10000, // 10 seconds
      isRunning: false,
      startTimer,
      stopTimer,
      resetTimer,
    };

    render(
      <TimerContext.Provider value={value}>
        <CountdownTimerWidget />
      </TimerContext.Provider>
    );

    fireEvent.click(screen.getByRole('button', { name: /start/i }));

    await waitFor(() => {
      expect(startTimer).toHaveBeenCalledTimes(1);
      expect(screen.getByRole('button', { name: /stop/i })).toBeEnabled();
      expect(screen.getByRole('button', { name: /reset/i })).toBeEnabled();
      // Time display remains '00:00:10' — actual formatting is handled by component; we trust context provides raw ms
      // But widget renders formatted string — verify display updated *if* context changed timeRemaining
      // Since we mocked context with fixed 10000, display should be '00:00:10'
      expect(screen.getByText('00:00:10')).toBeInTheDocument();
    });
  });

  it('should call stopTimer when Stop button is clicked and disable Stop/Reset', async () => {
    const startTimer = vi.fn();
    const stopTimer = vi.fn();
    const resetTimer = vi.fn();

    const value = {
      timeRemaining: 5000,
      isRunning: true,
      startTimer,
      stopTimer,
      resetTimer,
    };

    render(
      <TimerContext.Provider value={value}>
        <CountdownTimerWidget />
      </TimerContext.Provider>
    );

    fireEvent.click(screen.getByRole('button', { name: /stop/i }));

    await waitFor(() => {
      expect(stopTimer).toHaveBeenCalledTimes(1);
      expect(screen.getByRole('button', { name: /stop/i })).toBeDisabled();
      expect(screen.getByRole('button', { name: /reset/i })).toBeDisabled();
      expect(screen.getByText('00:00:05')).toBeInTheDocument();
    });
  });

  it('should call resetTimer when Reset button is clicked and return to initial state', async () => {
    const startTimer = vi.fn();
    const stopTimer = vi.fn();
    const resetTimer = vi.fn();

    const value = {
      timeRemaining: 3000,
      isRunning: false,
      startTimer,
      stopTimer,
      resetTimer,
    };

    render(
      <TimerContext.Provider value={value}>
        <CountdownTimerWidget />
      </TimerContext.Provider>
    );

    fireEvent.click(screen.getByRole('button', { name: /reset/i }));

    await waitFor(() => {
      expect(resetTimer).toHaveBeenCalledTimes(1);
      expect(screen.getByText('00:00:00')).toBeInTheDocument();
      expect(screen.getByRole('button', { name: /start/i })).toBeEnabled();
      expect(screen.getByRole('button', { name: /stop/i })).toBeDisabled();
      expect(screen.getByRole('button', { name: /reset/i })).toBeDisabled();
    });
  });

  it('should handle redundant Start clicks without re-initializing timer', () => {
    const startTimer = vi.fn();
    const stopTimer = vi.fn();
    const resetTimer = vi.fn();

    const value = {
      timeRemaining: 10000,
      isRunning: true,
      startTimer,
      stopTimer,
      resetTimer,
    };

    render(
      <TimerContext.Provider value={value}>
        <CountdownTimerWidget />
      </TimerContext.Provider>
    );

    // Click Start multiple times
    fireEvent.click(screen.getByRole('button', { name: /start/i }));
    fireEvent.click(screen.getByRole('button', { name: /start/i }));
    fireEvent.click(screen.getByRole('button', { name: /start/i }));

    expect(startTimer).toHaveBeenCalledTimes(1); // only first click triggers
    expect(screen.getByRole('button', { name: /stop/i })).toBeEnabled();
    expect(screen.getByRole('button', { name: /reset/i })).toBeEnabled();
  });

  it('should handle Stop when time is already zero (no-op, no error)', () => {
    const startTimer = vi.fn();
    const stopTimer = vi.fn();
    const resetTimer = vi.fn();

    const value = {
      timeRemaining: 0,
      isRunning: false,
      startTimer,
      stopTimer,
      resetTimer,
    };

    render(
      <TimerContext.Provider value={value}>
        <CountdownTimerWidget />
      </TimerContext.Provider>
    );

    fireEvent.click(screen.getByRole('button', { name: /stop/i }));

    expect(stopTimer).not.toHaveBeenCalled();
    expect(screen.getByText('00:00:00')).toBeInTheDocument();
    expect(screen.getByRole('button', { name: /stop/i })).toBeDisabled();
    expect(screen.getByRole('button', { name: /reset/i })).toBeDisabled();
  });

  it('should preserve zero-state display (\'00:00:00\') after Stop or Reset', async () => {
    const startTimer = vi.fn();
    const stopTimer = vi.fn();
    const resetTimer = vi.fn();

    // Simulate stopped at zero
    const value = {
      timeRemaining: 0,
      isRunning: false,
      startTimer,
      stopTimer,
      resetTimer,
    };

    render(
      <TimerContext.Provider value={value}>
        <CountdownTimerWidget />
      </TimerContext.Provider>
    );

    // Trigger Stop (should be no-op but confirm display)
    fireEvent.click(screen.getByRole('button', { name: /stop/i }));
    expect(screen.getByText('00:00:00')).toBeInTheDocument();

    // Trigger Reset
    fireEvent.click(screen.getByRole('button', { name: /reset/i }));
    await waitFor(() => {
      expect(screen.getByText('00:00:00')).toBeInTheDocument();
      expect(screen.getByRole('button', { name: /start/i })).toBeEnabled();
      expect(screen.getByRole('button', { name: /stop/i })).toBeDisabled();
      expect(screen.getByRole('button', { name: /reset/i })).toBeDisabled();
    });
  });

  it('should not trigger duplicate side effects on rapid consecutive button clicks', () => {
    const startTimer = vi.fn();
    const stopTimer = vi.fn();
    const resetTimer = vi.fn();

    const value = {
      timeRemaining: 2000,
      isRunning: false,
      startTimer,
      stopTimer,
      resetTimer,
    };

    render(
      <TimerContext.Provider value={value}>
        <CountdownTimerWidget />
      </TimerContext.Provider>
    );

    // Rapid sequence: Start → Stop → Reset → Start → Stop
    fireEvent.click(screen.getByRole('button', { name: /start/i }));
    fireEvent.click(screen.getByRole('button', { name: /stop/i }));
    fireEvent.click(screen.getByRole('button', { name: /reset/i }));
    fireEvent.click(screen.getByRole('button', { name: /start/i }));
    fireEvent.click(screen.getByRole('button', { name: /stop/i }));

    expect(startTimer).toHaveBeenCalledTimes(2);
    expect(stopTimer).toHaveBeenCalledTimes(2);
    expect(resetTimer).toHaveBeenCalledTimes(1);

    // Final state: stopped, zero time
    expect(screen.getByText('00:00:00')).toBeInTheDocument();
    expect(screen.getByRole('button', { name: /stop/i })).toBeDisabled();
    expect(screen.getByRole('button', { name: /reset/i })).toBeDisabled();
  });
});