'use client';

import { RouteGuard } from '@/components/layout/RouteGuard';
import { EditContentForm } from '@/features/content';

export default function EditarConteudoPage({ params }: { params: { id: string } }) {
  return (
    <main className="container page" style={{ maxWidth: 760 }}>
      <h1>Editar conteúdo</h1>
      <RouteGuard roles={['professor', 'avaliador']}>
        <EditContentForm id={params.id} />
      </RouteGuard>
    </main>
  );
}
