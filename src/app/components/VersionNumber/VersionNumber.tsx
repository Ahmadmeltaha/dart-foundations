import React from 'react';
import { Text, View, StyleSheet } from 'react-native';
import { Logger } from 'tslog';

const logger = new Logger();

interface VersionNumberProps {
  version?: string;
}

const VersionNumber: React.FC<VersionNumberProps> = ({ version }) => {
  const displayVersion = version || 'Version Unknown';
  if (!version) {
    logger.error('Version number is not available.');
  }

  return (
    <View style={styles.container}>
      <Text style={styles.versionText}>{`Version ${displayVersion}`}</Text>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    position: 'absolute',
    bottom: 0,
    left: 0,
    right: 0,
    alignItems: 'center',
    justifyContent: 'center',
    padding: 10,
  },
  versionText: {
    fontSize: 12,
    color: '#666666',
  },
});

export default VersionNumber;