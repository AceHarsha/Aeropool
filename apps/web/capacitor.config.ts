import type { CapacitorConfig } from '@capacitor/cli';
const config: CapacitorConfig = {
  appId: 'com.aeropool.app', appName: 'AeroPool', webDir: 'out',
  server: { androidScheme: 'http' },
  android: { adjustMarginsForEdgeToEdge: 'force' },
  plugins: {
    StatusBar: { style: 'LIGHT', backgroundColor: '#F7FAFC' },
    SplashScreen: { launchShowDuration: 1200, backgroundColor: '#2563EB', showSpinner: false },
  },
};
export default config;
