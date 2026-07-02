import type { Metadata } from 'next';
import { Footer } from '@/components/layout/Footer';
import { Navbar } from '@/components/layout/Navbar';
import { Providers } from '@/components/layout/Providers';
import './globals.css';

export const metadata: Metadata = {
  title: 'FolcLib',
  description: 'Plataforma educacional sobre cultura e folclore brasileiro',
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="pt-BR">
      <body>
        <Providers>
          <div className="app-shell">
            <Navbar />
            <div className="app-content">{children}</div>
            <Footer />
          </div>
        </Providers>
      </body>
    </html>
  );
}
