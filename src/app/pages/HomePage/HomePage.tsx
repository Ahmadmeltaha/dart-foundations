import WelcomeMessage from 'WelcomeMessage/WelcomeMessage.tsx';

const HomePage = () => {
  return (
    <div style={{ display: 'flex', justifyContent: 'center', alignItems: 'center', height: '100vh' }}>
      <WelcomeMessage />
    </div>
  );
};

export default HomePage;