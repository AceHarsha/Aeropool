'use client';
import { useEffect } from 'react';
import Link from 'next/link';
import { usePathname, useRouter } from 'next/navigation';
import { Home, Car, Activity, User } from 'lucide-react';
import { Capacitor } from '@capacitor/core';
import { App } from '@capacitor/app';

export function MobileShell() {
  const path = usePathname(), router = useRouter();
  useEffect(() => {
    if (!Capacitor.isNativePlatform()) return;
    const back = App.addListener('backButton', ({ canGoBack }) => {
      if (path === '/') App.minimizeApp();
      else if (canGoBack) router.back();
      else router.replace('/');
    });
    return () => { back.then(listener => listener.remove()); };
  }, [path, router]);
  return <nav className="bottom-nav md:hidden" aria-label="Main navigation">
    {[["/", "Home", Home], ["/rides", "My Rides", Car], ["/activity", "Activity", Activity], ["/profile", "Profile", User]].map(([href, label, Icon]: any) =>
      <Link href={href} key={href} aria-current={path === href ? 'page' : undefined}><Icon size={20} /><span>{label}</span></Link>)}
  </nav>;
}
