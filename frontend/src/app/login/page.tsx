import Link from 'next/link';
import { LoginForm } from '@/features/auth/components/LoginForm';

export default function LoginPage() {
  return (
    <div className="auth-split">
      <div className="auth-panel-left">
        <Link href="/" className="auth-back-btn">
          ‹ Voltar
        </Link>
        <div className="auth-panel-left-body">
          <h1>Bem vindo (a) a FolcLib</h1>
          <p>Acervo vivo! Atualizado constantemente e colaborativo</p>
        </div>
      </div>
      <div className="auth-panel-right">
        <div className="auth-form-wrap">
          <LoginForm />
        </div>
      </div>
    </div>
  );
}
