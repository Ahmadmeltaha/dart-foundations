import React from 'react';
import VersionNumber from './VersionNumber/VersionNumber';

const HomePage = () => {
  return (
    <div style={{ display: 'flex', flexDirection: 'column', justifyContent: 'center', alignItems: 'center', height: '100vh' }}>
      <h1>Welcome to the Home Page</h1>
      <VersionNumber />
    </div>
  );
};

export default HomePage;
