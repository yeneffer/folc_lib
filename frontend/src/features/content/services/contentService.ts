import { api } from '@/lib/apiClient';
import { getSupabase } from '@/lib/supabase';
import type { ContentDetail, ContentSummary, UpdateContentRequest } from '@/types';

const THUMB_BUCKET = 'contents';

export const contentService = {
  // envia o Bearer se houver (registra historico para usuarios logados)
  getById(id: string): Promise<ContentDetail> {
    return api.get<ContentDetail>(`/contents/${id}`);
  },
  // autor, professor ou avaliador (checado no backend)
  update(id: string, payload: UpdateContentRequest): Promise<ContentDetail> {
    return api.patch<ContentDetail>(`/contents/${id}`, payload);
  },
  /** Sobe a imagem de miniatura ao Storage e devolve a URL publica. */
  async uploadThumbnail(file: File): Promise<string> {
    const supabase = getSupabase();
    const path = `${Date.now()}-${file.name}`;
    const { error } = await supabase.storage.from(THUMB_BUCKET).upload(path, file);
    if (error) throw new Error(`Falha ao enviar ${file.name}: ${error.message}`);
    const { data } = supabase.storage.from(THUMB_BUCKET).getPublicUrl(path);
    return data.publicUrl;
  },
};

export const offlineService = {
  list(): Promise<ContentSummary[]> {
    return api.get<ContentSummary[]>('/me/offline');
  },
  mark(contentId: string): Promise<{ contentId: string; saved: boolean }> {
    return api.post(`/me/offline/${contentId}`);
  },
  unmark(contentId: string): Promise<{ contentId: string; saved: boolean }> {
    return api.delete(`/me/offline/${contentId}`);
  },
};
