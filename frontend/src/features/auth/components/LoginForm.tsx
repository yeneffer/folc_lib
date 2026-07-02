'use client';

import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { useState } from 'react';
import { Alert, Button, Field } from '@/components/ui';
import { ApiClientError } from '@/lib/apiClient';
import { useAuth } from '../AuthProvider';

const SOCIAL_ICONS = [
  {
    name: 'Google',
    path: 'M21.6 12.2c0-.7-.06-1.4-.18-2H12v3.8h5.4a4.6 4.6 0 0 1-2 3v2.5h3.2c1.9-1.75 3-4.3 3-7.3Z M12 22c2.7 0 5-.9 6.6-2.4l-3.2-2.5c-.9.6-2 1-3.4 1a5.9 5.9 0 0 1-5.6-4.1H3.1v2.6A10 10 0 0 0 12 22Z M6.4 14a5.9 5.9 0 0 1 0-4v-2.6H3.1a10 10 0 0 0 0 9.2L6.4 14Z M12 5.9c1.5 0 2.8.5 3.8 1.5l2.8-2.8A9.8 9.8 0 0 0 12 2 10 10 0 0 0 3.1 7.4L6.4 10A5.9 5.9 0 0 1 12 5.9Z',
  },
  {
    name: 'Apple',
    path: 'M16.4 1c.1 1.1-.3 2.2-1 3-.7.8-1.9 1.5-3 1.4-.1-1.1.4-2.2 1-3C14.1 1.5 15.3 1 16.4 1ZM19.8 17.4c-.5 1.1-1 2.1-1.8 3.1-1 1.3-2.1 2.9-3.6 2.9-1.3 0-1.7-.9-3.3-.9-1.6 0-2 .8-3.3.9-1.5.1-2.7-1.5-3.7-2.8-2-2.7-3.5-7.6-1.5-11 1-1.7 2.7-2.7 4.6-2.8 1.4 0 2.7 1 3.5 1 .8 0 2.4-1.2 4-1 .7 0 2.6.3 3.8 2-.1.1-2.3 1.3-2.3 4 0 3.2 2.8 4.3 2.9 4.3-.1.2-.5 1.4-1.3 2.3Z',
  },
  {
    name: 'Facebook',
    path: 'M22 12a10 10 0 1 0-11.6 9.9v-7H7.9V12h2.5V9.8c0-2.5 1.5-3.9 3.8-3.9 1.1 0 2.2.2 2.2.2v2.5h-1.3c-1.2 0-1.6.8-1.6 1.6V12h2.8l-.4 2.9h-2.4v7A10 10 0 0 0 22 12Z',
  },
];

export function LoginForm() {
  const { login } = useAuth();
  const router = useRouter();
  const [email, setEmail] = useState('');
  const [senha, setSenha] = useState('');
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);

  const onSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setLoading(true);
    try {
      await login({ email, senha });
      router.push('/acervo');
    } catch (err) {
      setError(err instanceof ApiClientError ? err.message : 'Falha ao entrar');
    } finally {
      setLoading(false);
    }
  };

  return (
    <>
      <h1>Entrar</h1>
      <p className="muted">Preencha suas credenciais:</p>

      <form onSubmit={onSubmit}>
        {error && <Alert>{error}</Alert>}
        <Field
          label="E-mail ou número de telefone"
          placeholder="Digite seu e-mail ou número de telefone"
          type="text"
          value={email}
          onChange={(e) => setEmail(e.target.value)}
          required
        />
        <Field
          label="Senha"
          placeholder="Digite sua senha"
          type="password"
          value={senha}
          onChange={(e) => setSenha(e.target.value)}
          required
        />
        <Link href="/esqueci-senha" className="auth-forgot">
          Esqueceu sua senha?
        </Link>
        <Button type="submit" loading={loading} style={{ width: '100%' }}>
          Entrar
        </Button>
      </form>

      <div className="auth-divider">Ou utilize outra forma de login</div>
      <div className="auth-social">
        {SOCIAL_ICONS.map((s) => (
          <button
            key={s.name}
            type="button"
            disabled
            title={`Login com ${s.name} em breve`}
            aria-label={`Login com ${s.name} (em breve)`}
          >
            <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor" aria-hidden>
              <path d={s.path} />
            </svg>
          </button>
        ))}
      </div>

      <p className="auth-footer-link">
        Não tem uma conta? <Link href="/cadastro">Crie uma conta agora!</Link>
      </p>
    </>
  );
}
