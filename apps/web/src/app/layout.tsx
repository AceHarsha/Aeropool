import type { Metadata, Viewport } from 'next';
import './globals.css';
import { MobileShell } from '@/components/common/MobileShell';
import { AeroPoolProvider } from '@/lib/context';
import { DemoTopBar } from '@/components/common/DemoTopBar';
import { Header } from '@/components/common/Header';
import { AeroBot } from '@/components/chatbot/AeroBot';

export const viewport: Viewport = { width: 'device-width', initialScale: 1, viewportFit: 'cover', themeColor: '#2563EB' };

export const metadata: Metadata = {
  title: 'AeroPool | Your airport arrival, sorted before you land',
  description:
    'Flight-synced, identity-verified co-traveller pooling that guarantees a ride even if no match is found.',
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en">
      <body className="min-h-screen bg-bg text-gray-900 selection:bg-electric-500 selection:text-white">
        <AeroPoolProvider>
          <div className="flex flex-col min-h-screen">
            <DemoTopBar />
            <Header />
            <main className="flex-1 w-full max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pb-20 md:pb-12 pt-4">
              {children}
            </main>
          </div>
          <MobileShell />
          <AeroBot />
        </AeroPoolProvider>
      </body>
    </html>
  );
}
