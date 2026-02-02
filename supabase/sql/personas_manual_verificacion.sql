-- Idempotente: soporte para verificación manual en documentos de identidad.
alter table if exists persona_documentos
  add column if not exists verificado boolean not null default false;

alter table if exists persona_documentos
  add column if not exists fuente_verificacion text null;

alter table if exists persona_documentos
  add column if not exists fecha_verificacion timestamptz null;

create unique index if not exists persona_documentos_emisor_tipo_numero_uidx
  on persona_documentos (id_pais_emisor, id_tipo_doc, num_documento);
