import { render, act, waitFor } from '@testing-library/react';
import { CountdownTimerWidget, CountdownTimerWidgetRef } from '@/components/CountdownTimerWidget.tsx';
import userEvent from '@testing-library/user-event';

describe('CountdownTimerWidget', () => {
  beforeEach(() => {
    jest.useFakeTimers({ advanceTimers: true });
  });

  afterEach(() => {
    jest.runOnlyPendingTimers();
    jest.useRealTimers();
  });

  it('should initialize with initialDuration prop value', () => {
    const initialDuration = 120;
    const ref = { current: null } as React.RefObject<CountdownTimerWidgetRef>;

    render(
      <CountdownTimerWidget
        initialDuration={initialDuration}
        onEnd={jest.fn()}
        ref={ref}
      />
    );

    // Wait for component to mount and ref to be assigned
    waitFor(() => {
      expect(ref.current).not.toBeNull();
    });

    // Check initial state via ref
    expect(ref.current?.time).toBe(initialDuration);
  });

  it('should call onEnd callback after countdown completes', async () => {
    const initialDuration = 5;
    const onEndMock = jest.fn();
    const ref = { current: null } as React.RefObject<CountdownTimerWidgetRef>;

    render(
      <CountdownTimerWidget
        initialDuration={initialDuration}
        onEnd={onEndMock}
        ref={ref}
      />
    );

    await waitFor(() => {
      expect(ref.current).not.toBeNull();
    });

    // Start the countdown
    act(() => {
      ref.current?.start();
    });

    // Fast-forward time to completion
    act(() => {
      jest.advanceTimersByTime(initialDuration * 1000);
    });

    // Verify onEnd was called
    expect(onEndMock).toHaveBeenCalledTimes(1);
    expect(ref.current?.time).toBe(0);
  });

  it('should reset internal time to initialDuration and stop timer when reset() is called', async () => {
    const initialDuration = 10;
    const onEndMock = jest.fn();
    const ref = { current: null } as React.RefObject<CountdownTimerWidgetRef>;

    render(
      <CountdownTimerWidget
        initialDuration={initialDuration}
        onEnd={onEndMock}
        ref={ref}
      />
    );

    await waitFor(() => {
      expect(ref.current).not.toBeNull();
    });

    // Start countdown
    act(() => {
      ref.current?.start();
    });

    // Advance partway
    act(() => {
      jest.advanceTimersByTime(3000);
    });

    // Assert time is now 7 seconds (10 - 3)
    expect(ref.current?.time).toBe(7);

    // Reset
    act(() => {
      ref.current?.reset();
    });

    // Ensure time is back to initialDuration
    expect(ref.current?.time).toBe(initialDuration);
    // Ensure no further tick occurred after reset
    act(() => {
      jest.advanceTimersByTime(1000);
    });
    expect(ref.current?.time).toBe(initialDuration); // still unchanged
  });

  it('should not fire onEnd if reset() is called before completion', async () => {
    const initialDuration = 10;
    const onEndMock = jest.fn();
    const ref = { current: null } as React.RefObject<CountdownTimerWidgetRef>;

    render(
      <CountdownTimerWidget
        initialDuration={initialDuration}
        onEnd={onEndMock}
        ref={ref}
      />
    );

    await waitFor(() => {
      expect(ref.current).not.toBeNull();
    });

    // Start countdown
    act(() => {
      ref.current?.start();
    });

    // Advance partway (e.g., 4 seconds in)
    act(() => {
      jest.advanceTimersByTime(4000);
    });

    // Reset before completion
    act(() => {
      ref.current?.reset();
    });

    // Advance enough to have completed original duration if not reset
    act(() => {
      jest.advanceTimersByTime(10000);
    });

    // onEnd should NOT have been called
    expect(onEndMock).not.toHaveBeenCalled();
    // And time should remain at initialDuration
    expect(ref.current?.time).toBe(initialDuration);
  });
});