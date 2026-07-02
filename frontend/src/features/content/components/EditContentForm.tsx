'use client';

import { useEffect, useState } from 'react';
import { useRouter } from 'next/navigation';
import {
  Alert,
  Button,
  Field,
  SelectField,
  Spinner,
  TextareaField,
} from '@/components/ui';
import { acervoService } from '@/features/acervo/services/acervoService';
import { ApiClientError } from '@/lib/apiClient';
import type { Category, ContentDetail, ContentType, UpdateContentRequest } from '@/types';
import { contentService } from '../services/contentService';

const TIPOS: ContentType[] = [
  'video',
  'poema',
  'lenda',
  'texto',
  'imagem',
  'receita',
  'musica',
];

export function EditContentForm({ id }: { id: string }) {
  const router = useRouter();
  const [content, setContent] = useState<ContentDetail | null>(null);
  const [categorias, setCategorias] = useState<Category[]>([]);
  const [loading, setLoading] = useState(true);
  const [loadError, setLoadError] = useState<string | null>(null);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const [titulo, setTitulo] = useState('');
  const [descricao, setDescricao] = useState('');
  const [tipo, setTipo] = useState<ContentType>('texto');
  const [origemCultural, setOrigemCultural] = useState('');
  const [estado, setEstado] = useState('');
  const [evento, setEvento] = useState('');
  const [comunidade, setComunidade] = useState('');
  const [ano, setAno] = useState('');
  const [mediaUrl, setMediaUrl] = useState('');
  const [thumbUrl, setThumbUrl] = useState('');
  const [thumbFile, setThumbFile] = useState<File | null>(null);
  const [thumbPreview, setThumbPreview] = useState<string | null>(null);
  const [pedagogico, setPedagogico] = useState(false);
  const [ingredientes, setIngredientes] = useState('');
  const [modoPreparo, setModoPreparo] = useState('');
  const [selectedSlugs, setSelectedSlugs] = useState<string[]>([]);

  useEffect(() => {
    let active = true;
    Promise.all([contentService.getById(id), acervoService.categories()])
      .then(([c, cats]) => {
        if (!active) return;
        setContent(c);
        setCategorias(cats);
        setTitulo(c.titulo);
        setDescricao(c.descricao ?? '');
        setTipo(c.tipo);
        setOrigemCultural(c.origemCultural ?? '');
        setEstado(c.estado ?? '');
        setEvento(c.evento ?? '');
        setComunidade(c.comunidade ?? '');
        setAno(c.ano ? String(c.ano) : '');
        setMediaUrl(c.mediaUrl ?? '');
        setThumbUrl(c.thumbUrl ?? '');
        setPedagogico(c.pedagogico);
        const ing = c.metadata?.ingredientes;
        setIngredientes(Array.isArray(ing) ? ing.join('\n') : '');
        setModoPreparo(
          typeof c.metadata?.modoPreparo === 'string' ? c.metadata.modoPreparo : '',
        );
        setSelectedSlugs(c.categorias.map((cat) => cat.slug));
      })
      .catch(() => active && setLoadError('Conteúdo não encontrado.'))
      .finally(() => active && setLoading(false));
    return () => {
      active = false;
    };
  }, [id]);

  // libera o object URL do preview ao trocar de arquivo ou desmontar
  useEffect(() => {
    return () => {
      if (thumbPreview) URL.revokeObjectURL(thumbPreview);
    };
  }, [thumbPreview]);

  const toggleCategoria = (slug: string) => {
    setSelectedSlugs((s) =>
      s.includes(slug) ? s.filter((x) => x !== slug) : [...s, slug],
    );
  };

  const onThumbFileChange = (file: File | null) => {
    setThumbFile(file);
    setThumbPreview(file ? URL.createObjectURL(file) : null);
  };

  const onSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setSaving(true);
    try {
      let finalThumbUrl = thumbUrl || undefined;
      if (thumbFile) {
        finalThumbUrl = await contentService.uploadThumbnail(thumbFile);
      }
      const payload: UpdateContentRequest = {
        titulo,
        descricao: descricao || undefined,
        tipo,
        origemCultural: origemCultural || undefined,
        estado: estado || undefined,
        evento: evento || undefined,
        comunidade: comunidade || undefined,
        ano: ano ? Number(ano) : undefined,
        mediaUrl: mediaUrl || undefined,
        thumbUrl: finalThumbUrl,
        pedagogico,
        categorias: selectedSlugs,
      };
      if (tipo === 'receita') {
        payload.metadata = {
          ingredientes: ingredientes
            .split('\n')
            .map((s) => s.trim())
            .filter(Boolean),
          modoPreparo,
        };
      }
      await contentService.update(id, payload);
      router.push(`/conteudo/${id}`);
    } catch (err) {
      setError(
        err instanceof ApiClientError
          ? err.message
          : 'Falha ao salvar as alterações.',
      );
    } finally {
      setSaving(false);
    }
  };

  if (loading) return <Spinner />;
  if (loadError || !content) return <Alert>{loadError ?? 'Erro'}</Alert>;

  return (
    <form onSubmit={onSubmit}>
      {error && <Alert>{error}</Alert>}

      <Field label="Título" value={titulo} onChange={(e) => setTitulo(e.target.value)} required />
      <TextareaField
        label="Descrição"
        value={descricao}
        onChange={(e) => setDescricao(e.target.value)}
        required
      />
      <SelectField
        label="Tipo"
        value={tipo}
        onChange={(e) => setTipo(e.target.value as ContentType)}
      >
        {TIPOS.map((t) => (
          <option key={t} value={t}>
            {t}
          </option>
        ))}
      </SelectField>

      <div className="row">
        <Field
          label="Origem cultural"
          value={origemCultural}
          onChange={(e) => setOrigemCultural(e.target.value)}
        />
        <Field label="Estado (UF)" value={estado} onChange={(e) => setEstado(e.target.value)} />
      </div>
      <div className="row">
        <Field label="Evento" value={evento} onChange={(e) => setEvento(e.target.value)} />
        <Field
          label="Comunidade"
          value={comunidade}
          onChange={(e) => setComunidade(e.target.value)}
        />
        <Field
          label="Ano"
          type="number"
          value={ano}
          onChange={(e) => setAno(e.target.value)}
        />
      </div>
      <Field
        label="URL da mídia"
        value={mediaUrl}
        onChange={(e) => setMediaUrl(e.target.value)}
      />

      <div className="field">
        <label>Imagem de miniatura</label>
        {(thumbPreview ?? thumbUrl) && (
          // eslint-disable-next-line @next/next/no-img-element
          <img
            src={thumbPreview ?? thumbUrl}
            alt=""
            style={{
              width: 160,
              height: 100,
              objectFit: 'cover',
              borderRadius: 8,
              marginBottom: '0.5rem',
            }}
          />
        )}
        <input
          type="file"
          accept="image/*"
          onChange={(e) => onThumbFileChange(e.target.files?.[0] ?? null)}
        />
      </div>

      {tipo === 'receita' && (
        <>
          <TextareaField
            label="Ingredientes (um por linha)"
            value={ingredientes}
            onChange={(e) => setIngredientes(e.target.value)}
          />
          <TextareaField
            label="Modo de preparo"
            value={modoPreparo}
            onChange={(e) => setModoPreparo(e.target.value)}
          />
        </>
      )}

      <div className="field">
        <label>Categorias</label>
        <div className="row" style={{ flexWrap: 'wrap' }}>
          {categorias.map((cat) => (
            <label key={cat.id} className="row" style={{ gap: '0.25rem' }}>
              <input
                type="checkbox"
                checked={selectedSlugs.includes(cat.slug)}
                onChange={() => toggleCategoria(cat.slug)}
              />
              {cat.nome}
            </label>
          ))}
        </div>
      </div>

      <label className="row" style={{ marginBottom: '1rem' }}>
        <input
          type="checkbox"
          checked={pedagogico}
          onChange={(e) => setPedagogico(e.target.checked)}
        />
        Conteúdo pedagógico
      </label>

      <Button type="submit" loading={saving}>
        Salvar alterações
      </Button>
    </form>
  );
}
