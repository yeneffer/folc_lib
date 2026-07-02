'use client';

import Link from 'next/link';
import { useEffect, useMemo, useState } from 'react';
import { Alert, Button, Card, EmptyState, Field, Spinner } from '@/components/ui';
import { useAuth } from '@/features/auth';
import type { ClassSummary } from '@/types';
import { classesService } from '../services/classesService';

export function ClassList() {
  const { user } = useAuth();
  const isProfessor = user?.role === 'professor';
  const [classes, setClasses] = useState<ClassSummary[]>([]);
  const [loading, setLoading] = useState(true);
  const [busca, setBusca] = useState('');
  const [showForm, setShowForm] = useState(false);
  const [nome, setNome] = useState('');
  const [error, setError] = useState<string | null>(null);
  const [creating, setCreating] = useState(false);

  const load = () => {
    setLoading(true);
    classesService
      .list()
      .then(setClasses)
      .catch(() => setClasses([]))
      .finally(() => setLoading(false));
  };
  useEffect(load, []);

  const create = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!nome.trim()) return;
    setCreating(true);
    setError(null);
    try {
      await classesService.create(nome);
      setNome('');
      setShowForm(false);
      load();
    } catch {
      setError('Falha ao criar turma.');
    } finally {
      setCreating(false);
    }
  };

  const filtradas = useMemo(
    () =>
      classes.filter((c) =>
        c.nome.toLowerCase().includes(busca.trim().toLowerCase()),
      ),
    [classes, busca],
  );

  return (
    <div className="stack">
      <div className="row" style={{ justifyContent: 'space-between' }}>
        {isProfessor ? (
          <Button variant="secondary" onClick={() => setShowForm((v) => !v)}>
            {showForm ? 'Cancelar' : '+ Adicionar nova turma'}
          </Button>
        ) : (
          <span />
        )}
        <Field
          placeholder="Buscar"
          value={busca}
          onChange={(e) => setBusca(e.target.value)}
          style={{ minWidth: 220 }}
        />
      </div>

      {isProfessor && showForm && (
        <Card>
          <form onSubmit={create} className="row" style={{ alignItems: 'flex-end' }}>
            <div style={{ flex: 1 }}>
              <Field
                label="Nova turma"
                placeholder="Nome da turma"
                value={nome}
                onChange={(e) => setNome(e.target.value)}
              />
            </div>
            <Button type="submit" loading={creating}>
              Criar
            </Button>
          </form>
          {error && <Alert>{error}</Alert>}
        </Card>
      )}

      {loading ? (
        <Spinner />
      ) : classes.length === 0 ? (
        <EmptyState>
          {isProfessor
            ? 'Você ainda não tem turmas.'
            : 'Você ainda não foi adicionado a nenhuma turma.'}
        </EmptyState>
      ) : filtradas.length === 0 ? (
        <EmptyState>Nenhuma turma encontrada para &quot;{busca}&quot;.</EmptyState>
      ) : (
        <table className="table">
          <thead>
            <tr>
              <th>Turma</th>
              <th>Alunos</th>
              <th>Código de convite</th>
              <th />
            </tr>
          </thead>
          <tbody>
            {filtradas.map((c) => (
              <tr key={c.id}>
                <td>{c.nome}</td>
                <td>{c.totalAlunos}</td>
                <td>{c.codigo}</td>
                <td style={{ textAlign: 'right' }}>
                  <Link href={`/turmas/${c.id}`}>Ver turma</Link>
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      )}
    </div>
  );
}
