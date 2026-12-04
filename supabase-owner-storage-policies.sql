-- Replace OWNER_USER_UUID with the owner's Auth UID, then run in Supabase SQL Editor.
insert into storage.buckets (id, name, public)
values ('pet-media', 'pet-media', true)
on conflict (id) do update set public = true;

create policy "Public can view Furry Guy gallery"
on storage.objects for select to anon, authenticated
using (bucket_id = 'pet-media');

create policy "Only Furry Guy owner can upload"
on storage.objects for insert to authenticated
with check (bucket_id = 'pet-media' and auth.uid() = 'furryandguy@gmail.com'::uuid);

create policy "Only Furry Guy owner can update"
on storage.objects for update to authenticated
using (bucket_id = 'pet-media' and auth.uid() = 'furryandguy@gmail.com'::uuid)
with check (bucket_id = 'pet-media' and auth.uid() = 'furryandguy@gmail.com'::uuid);

create policy "Only Furry Guy owner can delete"
on storage.objects for delete to authenticated
using (bucket_id = 'pet-media' and auth.uid() = 'furryandguy@gmail.com'::uuid);
