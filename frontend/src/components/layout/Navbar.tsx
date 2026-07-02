'use client';

import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { useEffect, useRef, useState } from 'react';
import { useAuth } from '@/features/auth';

export function Navbar() {
  const { user, logout, loading } = useAuth();
  const router = useRouter();
  const [open, setOpen] = useState(false);
  const ref = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const onClick = (e: MouseEvent) => {
      if (ref.current && !ref.current.contains(e.target as Node)) setOpen(false);
    };
    document.addEventListener('click', onClick);
    return () => document.removeEventListener('click', onClick);
  }, []);

  const handleLogout = async () => {
    await logout();
    setOpen(false);
    router.push('/');
  };

  return (
    <header className="navbar">
      <div className="container navbar-inner">
        <Link href="/" className="brand">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" aria-hidden>
            <path
              d="M12 3 1 8l11 5 9-4.1V17h2V8L12 3Z"
              fill="currentColor"
            />
            <path
              d="M5 10.6V15c0 1.9 3.1 4 7 4s7-2.1 7-4v-4.4l-7 3.2-7-3.2Z"
              fill="currentColor"
            />
          </svg>
          FolcLib
        </Link>
        <nav>
          <Link href="/acervo">Acervo</Link>
          <Link href="/turmas">Turma</Link>
          <Link href="/colaborar">Colaborar</Link>
          <Link href="/faq">F.A.Q</Link>
          <Link href="/sobre">Sobre Nós</Link>

          {user?.role === 'avaliador' && <Link href="/curadoria">Curadoria</Link>}

          {loading ? null : user ? (
            <div className="dropdown" ref={ref}>
              <button
                className="btn btn-secondary btn-pill"
                onClick={() => setOpen((o) => !o)}
                aria-haspopup="menu"
                aria-expanded={open}
              >
                {user.nome.split(' ')[0]} ▾
              </button>
              {open && (
                <div className="dropdown-menu" role="menu">
                  <Link href="/perfil" onClick={() => setOpen(false)}>
                    Meu perfil
                  </Link>
                  <Link href="/me/offline" onClick={() => setOpen(false)}>
                    Salvos offline
                  </Link>
                  <button onClick={handleLogout}>Sair</button>
                </div>
              )}
            </div>
          ) : (
            <>
              <Link href="/login" className="btn btn-secondary btn-pill">
                Entrar
              </Link>
              <Link href="/cadastro" className="btn btn-accent btn-pill">
                Criar conta
              </Link>
            </>
          )}
        </nav>
      </div>
    </header>
  );
}
