-- Migración: RPC para listar personas en pantalla DATA.
create or replace function public.personas_data_listar(
  p_q text default null,
  p_limit int default 50,
  p_offset int default 0
)
returns table(
  id_persona uuid,
  id_persona_doc uuid,
  pais text,
  tipo_documento text,
  num_documento text,
  nombres text,
  apellido_paterno text,
  apellido_materno text,
  verificado boolean,
  fecha_verificacion timestamptz
)
language sql
security definer
set search_path = public
as $$
  select
    p.id_persona,
    pd.id_persona_doc,
    pa.nombre_pais as pais,
    di.codigo as tipo_documento,
    pd.num_documento as num_documento,
    p.nombres as nombres,
    p.apellido_paterno as apellido_paterno,
    p.apellido_materno as apellido_materno,
    pd.verificado as verificado,
    pd.fecha_verificacion as fecha_verificacion
  from personas p
  join paises pa on pa.id_pais = p.id_pais
  join persona_documentos pd on pd.id_persona = p.id_persona
  join documentos_identidad di on di.id_doc = pd.id_tipo_doc
  where (
    p_q is null or p_q = '' or
    pa.nombre_pais ilike ('%' || p_q || '%') or
    di.codigo ilike ('%' || p_q || '%') or
    pd.num_documento ilike ('%' || p_q || '%') or
    p.nombres ilike ('%' || p_q || '%') or
    p.apellido_paterno ilike ('%' || p_q || '%') or
    p.apellido_materno ilike ('%' || p_q || '%')
  )
  order by pd.fecha_verificacion desc nulls last, p.apellido_paterno asc
  limit p_limit offset p_offset;
$$;
