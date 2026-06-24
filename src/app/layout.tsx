import type { Metadata } from 'next';
import type { ReactNode } from 'react';
import RootLayoutClient from './RootLayoutClient';

import './global.css';

export const metadata: Metadata = {
  title: 'FELLAH',
  description: 'AI Agronomic Decision Support System',
};

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html lang="fr">
      <body>
        <RootLayoutClient>{children}</RootLayoutClient>
      </body>
    </html>
  );
}
