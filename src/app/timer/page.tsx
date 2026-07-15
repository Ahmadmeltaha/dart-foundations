import CountdownTimerWidget from '@/components/CountdownTimerWidget';

export default function TimerPage() {
  return (
    <div className="p-4 md:p-6 max-w-2xl mx-auto">
      <h1 className="text-3xl font-bold mb-6">Live Countdown Timer</h1>
      <CountdownTimerWidget />
    </div>
  );
}