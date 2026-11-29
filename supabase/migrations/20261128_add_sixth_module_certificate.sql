-- Academia Sem Limite R3
-- Execute UMA vez no SQL Editor do projeto Supabase já utilizado pela Academia.
-- Esta migração amplia o limite de módulos de 5 para 6; não recria tabelas nem apaga resultados.

alter table public.results
  drop constraint if exists results_module_index_check;
alter table public.results
  add constraint results_module_index_check check (module_index between 0 and 5);

alter table private.quiz_keys
  drop constraint if exists quiz_keys_module_index_check;
alter table private.quiz_keys
  add constraint quiz_keys_module_index_check check (module_index between 0 and 5);

insert into private.quiz_keys(module_index, answer_key)
values (5, array[0,1,0])
on conflict (module_index) do update
set answer_key = excluded.answer_key;

create or replace function public.grade_quiz(p_module_index integer, p_answers integer[])
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  k integer[];
  correct_count integer := 0;
  total integer;
  i integer;
  next_attempt integer;
  final_score integer;
  is_passed boolean;
begin
  if auth.uid() is null then
    raise exception 'Faça login para enviar a prova.';
  end if;

  if not exists (
    select 1 from public.profiles p
    where p.id = auth.uid() and p.role = 'student' and p.active = true
  ) then
    raise exception 'Somente vendedores ativos podem enviar provas.';
  end if;

  if p_module_index not between 0 and 5 then
    raise exception 'Módulo inválido.';
  end if;

  select answer_key into k
  from private.quiz_keys
  where module_index = p_module_index;

  total := array_length(k, 1);
  if k is null or p_answers is null
     or coalesce(array_length(p_answers, 1), 0) <> total then
    raise exception 'Respostas incompletas.';
  end if;

  for i in 1..total loop
    if p_answers[i] is null or p_answers[i] not between 0 and 2 then
      raise exception 'Resposta inválida.';
    end if;
    if p_answers[i] = k[i] then
      correct_count := correct_count + 1;
    end if;
  end loop;

  perform pg_advisory_xact_lock(hashtext(auth.uid()::text || ':' || p_module_index::text));

  select coalesce(max(attempt), 0) + 1 into next_attempt
  from public.results
  where user_id = auth.uid() and module_index = p_module_index;

  final_score := round((correct_count::numeric / total) * 100)::integer;
  is_passed := final_score >= 80;

  insert into public.results(user_id, module_index, score, passed, attempt)
  values (auth.uid(), p_module_index, final_score, is_passed, next_attempt);

  return jsonb_build_object(
    'score', final_score,
    'passed', is_passed,
    'attempt', next_attempt,
    'correct', correct_count,
    'total', total
  );
end;
$$;

revoke all on function public.grade_quiz(integer, integer[]) from public, anon;
grant execute on function public.grade_quiz(integer, integer[]) to authenticated;
