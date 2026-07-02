import Link from 'next/link';

export default function Home() {
  return (
    <section className="hero">
      <div className="container hero-inner">
        <div className="hero-content">
          <p className="hero-eyebrow">Que bom te ver por aqui!</p>
          <h1 className="hero-title">Venha explorar nosso acervo vivo!</h1>
          <div className="hero-card">
            <p>FolcLib é um acervo vivo! Atualizado constantemente e colaborativo.</p>
            <p>
              Com o objetivo de disponibilizar a cultura, gastronomia, costumes e
              folclore dos diversos povos e grupos brasileiros para utilização
              como recurso educacional na educação básica.
            </p>
          </div>
          <Link href="/acervo" className="btn btn-primary">
            Explore nosso acervo
          </Link>
        </div>
        <div className="hero-illustration" aria-hidden>
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img src="/illustrations/about-us.svg" alt="" />
        </div>
      </div>
    </section>
  );
}
