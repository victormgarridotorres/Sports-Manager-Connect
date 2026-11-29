-- =============================================================================
-- Noticias: se retiran las 72 de la web anterior y quedan solo las propias.
--
-- Las direcciones antiguas de esas noticias siguen funcionando: llevan a la
-- sección Noticias (src/proxy.ts). Las nuevas pasan a llevar una etiqueta que
-- las distingue (la «competición» se muestra como antetítulo).
-- =============================================================================

delete from public.news_articles
where image_url like '/news/legacy/%'
   or id in (
  '9c43ad75-cd24-5eff-92ee-6b390315505b',
  '684fd0e0-1648-541e-a023-9457cb3d4716',
  '8b2d4dc0-7512-5e10-b27b-0bfc34f02e47',
  '951daf12-efac-5694-8441-1538ba4bf6d2',
  '2d507f4a-19a0-543a-9de4-1efd3d0f6759',
  '26228b17-ec32-5462-aa63-c160c8e2053f',
  'a09c375a-753c-5f31-905f-cfc3af18d7cc',
  '66e54d3f-2bbc-5d97-8940-113866dd2c50',
  'f5834ca1-1e7a-5392-8676-a2b17603b6a9',
  '580da63d-2935-58f8-9002-e6934c0931e5',
  '03adacfe-8c5a-5965-b6ee-fc6b5a7a2b71',
  '3c16c4cd-fa39-5f8a-adeb-574525c73e06',
  'd2ec93f1-20de-55a1-8b32-77b4a524949c',
  'f90e9090-fc4c-5ec7-a3c3-8ee59dea5d25',
  '2cd716be-c725-51c1-8c78-71d67d974c47',
  '786e6c91-cde8-5c22-9147-104229b039f0',
  '3aaa370c-da47-511d-8d26-989c55cad110',
  '5d5759fa-0c19-5fbb-8a4a-f2eb353dfc30',
  'cfbaa19d-fe9c-5cd6-8cda-8e676d4ea4a5',
  '5066a845-fad3-5fdc-8513-7d593461ac2d',
  '3bf9f0d9-fe53-53a9-a968-2d8483f37d54',
  '9df7d8e2-9ec6-58b2-bc3e-54006b55cc7f',
  '64a64eb5-ca01-5b83-8b18-0d383e1b9242',
  'f7980c3c-f619-564a-9220-ed27f45718ab',
  '68d713b1-f611-5028-b7e8-57db56f766c7',
  'decbf502-662d-59e5-8542-83111d4db48d',
  '6900af7b-f107-5af1-8eea-cee5f50e10b1',
  '5aa78e74-2a0a-5011-ae7b-610d05c89a9b',
  '38118af6-12d2-5d87-901f-df7e1871598b',
  'd92ae2ea-403a-5e1e-ae6c-a44ced070182',
  '91622cd0-bc76-5ec7-8356-640c0a074f6b',
  'b60a5d0e-4c9e-571d-bfb0-24a01768b16b',
  '5dcee0de-3531-5e87-b1a8-dd52b64e726e',
  '08204e50-0b8f-536d-a5c8-9b263b6263b3',
  'bc301c2b-a161-5f2c-9d8b-855a7d514895',
  '53d41f49-c4fc-5da8-87cb-4a87938a10af',
  '31a124fa-8f1e-580d-9bfa-53fd39648002',
  '29610c26-ad05-53a3-b969-27cf5d088e67',
  '0395fad2-5b45-53bb-969f-8be7ad40b708',
  '3c5e21bd-e155-5ffa-bd1f-fd7f427511da',
  '760ba23e-dab0-5710-a594-89c709850558',
  '67aff1c9-123b-5983-9ff7-c11a51e3b476',
  '059520ba-4900-5fae-b658-8c4072c678c5',
  '67f8b8ee-1826-5780-8aa9-a05551f77db4',
  'abc4463e-2964-553d-b285-fc5e1a1bf9ad',
  'a50f325b-f23f-5dcd-867a-c480b69364f9',
  '8338c7a6-9861-5ebd-9281-bc060dbaa7d4',
  '22c128b9-a86c-54ee-91a3-78c661dd2f2b',
  '8a90e586-d4c9-518b-ab67-6ecc03db14aa',
  'e461ebce-4dd4-559b-bb12-c824f6d22fc7',
  '1a26df4a-44c9-537a-bad7-22253af5dce6',
  'a9d7170a-860b-5e92-aeb5-71325b0cee15',
  '7474df82-f879-566b-a8f6-6af7c52d2313',
  'f15d17b5-1f1e-58d4-8cc6-418e0e07e11a',
  '479bf04a-7e76-51ff-a8a7-3e9cc1e40e7c',
  'ae2d6148-4c2e-5320-9520-108615cbc9c3',
  '1571f200-63b9-56ed-af71-02f1f02830ab',
  'fcb192f5-4094-5362-9c24-39a7dfce953d',
  'b4975294-f766-570a-b9b1-93c554efec00',
  'f8b182f0-b196-523d-9490-e2a32379c653',
  '2e50e01b-308f-5efe-a6d0-d36ffcb39d9b',
  '564035fa-25fe-58fe-ba1e-2089e73bed80',
  'ba4f87d1-90a8-5386-bdd5-e99127ebad74',
  'a347656c-9513-5b20-b745-6ee43e5137dc',
  '06c7af95-a845-5bd2-aaa6-6948555a4b32',
  '70c97f01-77bc-50d6-9026-8c0554c3977d',
  'b0df4330-c6dd-57bf-81f4-f1fb46a4845d',
  '1fc162b6-facc-504a-b747-43b6a5d32515',
  'f36df11d-1444-56a0-a2df-d1282cabc5f0',
  'fe21cb50-6886-5c41-9df9-5b9eb09b80e2',
  'a2c6b19a-9013-58db-84fe-6a0c5877172c',
  '76f623ea-cd22-553f-a3e8-a3819d0f1001'
);

update public.news_articles set competition = null where id = '5d977672-74e5-53bb-88a5-d8198e2e2db8';
update public.news_articles set competition = 'Guía · Perfil' where id = '46c4325a-0919-50aa-8797-22df581881c2';
update public.news_articles set competition = 'Guía · Vídeo' where id = 'ea7d2c35-a3da-5e9b-be03-18e7846c9f9a';
update public.news_articles set competition = 'Guía · Fichar fuera' where id = '99ddb2f6-6220-59d9-baca-12c09d2c7c24';
update public.news_articles set competition = 'Guía · Agentes' where id = '472cea35-f252-5d6d-a71e-e7a8f8ad0b56';
update public.news_articles set competition = null where id = '7dc459b4-eb26-5e4a-b47c-584da5de0e4e';

-- El anuncio de la web nueva estaba fechado a las 9:00 de hoy y aparecía «dentro de unas horas».
update public.news_articles set published_at = '2026-11-28 20:00:00+01', created_at = '2026-11-28 20:00:00+01'
where id = '5d977672-74e5-53bb-88a5-d8198e2e2db8' and published_at > '2026-11-28 20:00:00+01';
