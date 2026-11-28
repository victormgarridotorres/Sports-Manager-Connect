-- =============================================================================
-- Datos de la web anterior (WordPress): clubes y ofertas
--
-- * club_directory: los 212 clubes de las ligas españolas que tenía la web
--   (nombre, liga, grupo y comunidad). Son entidades, no personas. Servirá
--   para la sección de Ligas; un club registrado podrá vincularse a su ficha.
-- * 4 ofertas antiguas, importadas CERRADAS y a nombre del primer admin, para
--   que el tablón no empiece vacío sin anunciar ofertas caducadas.
-- * Los perfiles de personas del directorio antiguo NO se importan (no dieron
--   su consentimiento). Ids fijos: se puede ejecutar más de una vez.
-- =============================================================================

create table if not exists public.club_directory (
  id          uuid primary key default gen_random_uuid(),
  name        text not null check (char_length(name) between 2 and 120),
  league      text check (league is null or char_length(league) <= 120),
  league_group text check (league_group is null or char_length(league_group) <= 60),
  region      text check (region is null or char_length(region) <= 80),
  country     text not null default 'ES' check (country ~ '^[A-Z]{2}$'),
  legacy_id   integer unique,
  claimed_by  uuid references public.profiles (id) on delete set null,
  created_at  timestamptz not null default now()
);
create index if not exists club_directory_league on public.club_directory (country, league, league_group);
alter table public.club_directory enable row level security;
revoke all on public.club_directory from anon, authenticated;
grant select on public.club_directory to anon, authenticated;
drop policy if exists "club_directory: public" on public.club_directory;
create policy "club_directory: public" on public.club_directory for select to anon, authenticated using (true);

insert into public.club_directory (id, name, league, league_group, region, country, legacy_id) values
  ('c66cd80c-a546-5e58-a610-0c4f595119e6', 'SILBON CORDOPLAS LA SALLE', 'Primera Nacional Masculina', 'Grupo E', 'Andalucía', 'ES', 322),
  ('91fb48b4-1f4c-51f1-b99f-668d3241e6e1', 'SEGURA E HIJOS BM SANSE', 'Primera Nacional Masculina', 'Grupo E', 'Comunidad de Madrid', 'ES', 321),
  ('de837f1b-66f0-5462-a103-de1a565a483a', 'SAFA – MADRID', 'Primera Nacional Masculina', 'Grupo E', 'Comunidad de Madrid', 'ES', 320),
  ('16ac02af-c015-5049-9e9c-2a120afa23d9', 'PAN MOGUER', 'Primera Nacional Masculina', 'Grupo E', 'Andalucía', 'ES', 319),
  ('d1904738-a8f5-5cde-906a-be410bb31f1d', 'ONE EDEN COLEGIO SAN FRANCISCO DE ASÍS MIJAS', 'Primera Nacional Masculina', 'Grupo E', 'Andalucía', 'ES', 318),
  ('108e7233-4b8b-5b5f-9d30-268f96f92cdd', 'MLG BALONMANO CIUDAD DE GRANADA', 'Primera Nacional Masculina', 'Grupo E', 'Andalucía', 'ES', 317),
  ('49586ee0-c6e0-54e0-bf73-fc2490005597', 'MELILLA CIUDAD DEL DEPORTE BALONMANO VIRGEN DE LA VICTORIA', 'Primera Nacional Masculina', 'Grupo E', 'Ciudad Autónoma de Melilla', 'ES', 316),
  ('a410b58f-1836-539b-9444-5545f21dace2', 'MADRID BASE VILLAVERDE', 'Primera Nacional Masculina', 'Grupo E', 'Comunidad de Madrid', 'ES', 315),
  ('282a621f-b512-5cdc-bbc9-9d6f034e876b', 'HELVETIA MONTEQUINTO', 'Primera Nacional Masculina', 'Grupo E', 'Andalucía', 'ES', 314),
  ('8b0dc41e-d78c-5729-a1ca-ccfd21729179', 'GRUPO EGIDO BM PINTO', 'Primera Nacional Masculina', 'Grupo E', 'Comunidad de Madrid', 'ES', 313),
  ('abdd162d-0c5f-5784-baf3-6620b2c4b614', 'CLUB BALONMANO CANTERA SUR', 'Primera Nacional Masculina', 'Grupo E', 'Andalucía', 'ES', 312),
  ('ed002b28-fee6-5660-99ee-e9dca30fd6cf', 'CLINISORD MARAVILLAS', 'Primera Nacional Masculina', 'Grupo E', 'Andalucía', 'ES', 311),
  ('b79f897e-cbdc-5b6a-80eb-7edcda2b5120', 'CAJASUR CBM', 'Primera Nacional Masculina', 'Grupo E', 'Andalucía', 'ES', 310),
  ('66819a92-c7f8-5f34-941b-c7aa6f52bfb1', 'BM CIUDAD DE ALGECIRAS', 'Primera Nacional Masculina', 'Grupo E', 'Andalucía', 'ES', 309),
  ('158bcbcd-32c8-50bc-916a-7c43c68dd8e4', 'AURAL CENTROS AUDITIVOS BM. MALAGA', 'Primera Nacional Masculina', 'Grupo E', 'Andalucía', 'ES', 308),
  ('d61be4e6-d792-5cf8-ac3b-d7cffc24c578', 'ARS NARANJAS DE PALMA DEL RÍO', 'Primera Nacional Masculina', 'Grupo E', 'Andalucía', 'ES', 307),
  ('b7de9dad-c3c1-5534-924a-ff9b4fd3160e', 'UCAM BALONMANO MURCIA', 'Primera Nacional Masculina', 'Grupo E', 'Región de Murcia', 'ES', 306),
  ('58c1906d-d47d-5269-8c67-76775eb79a79', 'RITEC BM ÁGUILAS', 'Primera Nacional Masculina', 'Grupo E', 'Región de Murcia', 'ES', 305),
  ('9448de7e-3cd1-53ad-9ccc-0d51bcbbfb90', 'LIMOBEL BM POZUELO DE CVA', 'Primera Nacional Masculina', 'Grupo E', 'Castilla-La Mancha', 'ES', 304),
  ('36cca171-9711-5a30-814a-e5f8ecd841d5', 'LEVANTE UDBM MARNI', 'Primera Nacional Masculina', 'Grupo E', 'Comunidad Valenciana', 'ES', 303),
  ('9bbdab11-c9f3-500f-832c-37ba831b5186', 'L’ARANCINA HANDBOL MALLORCA', 'Primera Nacional Masculina', 'Grupo E', 'Islas Baleares', 'ES', 302),
  ('1776e787-fc25-59a0-a342-d2cec68f23ac', 'HISPANITAS BM PETRER', 'Primera Nacional Masculina', 'Grupo E', 'Comunidad Valenciana', 'ES', 301),
  ('ac5b836b-afd7-58e1-99c1-ea68939e8fce', 'HANDBOL SANT JOAN', 'Primera Nacional Masculina', 'Grupo E', 'Comunidad Valenciana', 'ES', 300),
  ('9e8a92d9-2837-511f-abb2-8bf23cbce40d', 'FUNDACION AGUSTINOS ALICANTE', 'Primera Nacional Masculina', 'Grupo E', 'Comunidad Valenciana', 'ES', 299),
  ('34536b2c-ceab-5906-b027-abb7d44c0d22', 'CB. MARISTAS ALGEMESI', 'Primera Nacional Masculina', 'Grupo E', 'Comunidad Valenciana', 'ES', 298),
  ('c78525c0-6fcb-5a65-a262-cbbd53dbc1c4', 'C.BM. MISLATA', 'Primera Nacional Masculina', 'Grupo E', 'Comunidad Valenciana', 'ES', 297),
  ('6e5a1865-f39d-5bed-9a52-2b3df4affc97', 'C.BM. MARE NOSTRUM TORREVIEJA', 'Primera Nacional Masculina', 'Grupo E', 'Comunidad Valenciana', 'ES', 296),
  ('ff540aab-ef75-560c-87ba-8e8ff7e38d4d', 'BM ELDA CEE', 'Primera Nacional Masculina', 'Grupo E', 'Comunidad Valenciana', 'ES', 295),
  ('d80f2b25-7fd2-54f1-aa9a-c053e411ed87', 'BM BOLAÑOS', 'Primera Nacional Masculina', 'Grupo E', 'Castilla-La Mancha', 'ES', 294),
  ('cfc49ce7-261b-58ee-8125-fd4b07da32c8', 'BM ALARCOS CIUDAD REAL', 'Primera Nacional Masculina', 'Grupo E', 'Castilla-La Mancha', 'ES', 293),
  ('b783b398-4600-5cda-924c-57f441da359b', 'ATTICGO BM ELCHE', 'Primera Nacional Masculina', 'Grupo E', 'Comunidad Valenciana', 'ES', 292),
  ('385dc9fb-d91a-5a68-b47a-726a009cea51', 'AGRINGENIA ASOCIACION ABARANERA', 'Primera Nacional Masculina', 'Grupo E', 'Región de Murcia', 'ES', 291),
  ('414b4272-56cf-55fd-b6ee-fc550e399407', 'UNIÓ ESPORTIVA SARRIÀ', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 290),
  ('ccaef123-03f9-53d1-9543-f2ddabeca646', 'SANT MARTI ADRIANENC', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 289),
  ('c734b359-4019-5144-9501-e8205cea9e55', 'OAR GRACIA SABADELL', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 288),
  ('b61e827f-8f63-5714-b1c8-7d7bd2201470', 'MUBAK BM LA ROCA', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 287),
  ('da801b6f-6c83-5901-a0fe-cb2c2545d10e', 'MOLINS DE Q-HANDBOL MOLINS', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 286),
  ('dd991fca-e2a2-5cc0-b246-24b9b6424a69', 'KH-7 BM. GRANOLLERS', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 285),
  ('6bd640b8-5fd0-562b-a618-d4ca87b2fa2d', 'HANDBOL SANT QUIRZE', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 284),
  ('0e96153f-8a35-52f6-81f3-55423a451f39', 'HANDBOL SANT JOAN DESPÍ A', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 283),
  ('c7c534f8-2fcf-539f-b4f7-93a016ac1329', 'HANDBOL SANT CUGAT', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 282),
  ('cded1be9-5b11-51a5-889f-5c8b916f29a6', 'FUNDACIO HANDBOL SANT VICENÇ', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 281),
  ('b6a4a608-091c-5d40-adee-2f4cd7c214b2', 'C.H. LA SALLE MONTCADA A', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 280),
  ('a363e587-aeca-56e5-baef-dc2bfa86cec4', 'CLUB HANDBOL PALAUTORDERA – SALICRÚ', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 279),
  ('cadbe923-e34d-510b-a76a-8fe67a674e75', 'CLUB HANDBOL ESPLUGUES A', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 278),
  ('3be2ee9c-c4cd-5d5e-a152-d9f422bf4ecb', 'CLUB HANDBOL BORDILS', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 277),
  ('8402e95a-0050-5de8-ad07-3fc69a4c5fc9', 'CH. SANT ESTEVE SESROVIRES', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 276),
  ('edd90435-583f-57c3-8977-78dd4d7650b8', 'CH SANT ESTEVE DE PALAUTORDERA', 'Primera Nacional Masculina', 'Grupo D', 'Cataluña', 'ES', 275),
  ('a79f3fb2-47b6-50a6-abcf-0189fb999792', 'UHARTE', 'Primera Nacional Masculina', 'Grupo C', 'Navarra', 'ES', 274),
  ('a2b83138-8791-5313-9884-34292637ffaa', 'TRAPAGARAN ESKUBALOIA', 'Primera Nacional Masculina', 'Grupo C', 'País Vasco', 'ES', 273),
  ('cccea312-22e7-5730-8523-b605139e3448', 'TOLOSA C.F. ESKUBALOIA', 'Primera Nacional Masculina', 'Grupo C', 'País Vasco', 'ES', 272),
  ('9e450d54-5ad2-55b2-aac9-73652696055d', 'MEK EIBAR ESKUBALOIA', 'Primera Nacional Masculina', 'Grupo C', 'País Vasco', 'ES', 271),
  ('f50e4d87-9acd-59d4-b4c2-a1a7dde82aad', 'LABARRA NIKOL PULPO EK', 'Primera Nacional Masculina', 'Grupo C', 'País Vasco', 'ES', 270),
  ('82150863-2b4c-515a-b768-5128ede740e5', 'IL CAPO HONDARRIBIA – BIDASOA', 'Primera Nacional Masculina', 'Grupo C', 'País Vasco', 'ES', 269),
  ('a30c8798-69d2-50eb-afd7-7b0f7b838289', 'EREINTZA AGUAPLAST', 'Primera Nacional Masculina', 'Grupo C', 'País Vasco', 'ES', 268),
  ('1e8a02db-dbf7-5721-8382-32db67abe864', 'EGIA TEILA FABRIKA', 'Primera Nacional Masculina', 'Grupo C', 'País Vasco', 'ES', 267),
  ('5297b407-500e-51cd-b578-c2196744bdb9', 'CLUB BALONMANO ROMO BROKER KIROL', 'Primera Nacional Masculina', 'Grupo C', 'País Vasco', 'ES', 266),
  ('2ae6ac88-fd48-57cf-927e-9286ba47542c', 'BM. UTEBO VG', 'Primera Nacional Masculina', 'Grupo C', 'Aragón', 'ES', 265),
  ('052e1594-6551-50a0-99bc-c069d1c90a7f', 'BM. LOYOLA', 'Primera Nacional Masculina', 'Grupo C', 'Navarra', 'ES', 264),
  ('59cdf1b8-cc72-531f-bfd5-34c1abc512bd', 'BM. CONTAZARA ZARAGOZA', 'Primera Nacional Masculina', 'Grupo C', 'Aragón', 'ES', 263),
  ('4b34ec7e-35a8-5255-8c0b-64dc46f827ea', 'BETI-ONAK', 'Primera Nacional Masculina', 'Grupo C', 'Navarra', 'ES', 262),
  ('b6827edb-96c6-58f9-b5ae-574ae86b4e59', 'BALONMANO TARAZONA', 'Primera Nacional Masculina', 'Grupo C', 'Aragón', 'ES', 261),
  ('b4ded115-dd1f-5322-8f2b-a1ff1c3c0bdf', 'BALONMANO BARAKALDO', 'Primera Nacional Masculina', 'Grupo C', 'País Vasco', 'ES', 260),
  ('02da564c-3762-5386-8a89-07cc85db56fd', 'ANAITASUNA', 'Primera Nacional Masculina', 'Grupo C', 'Navarra', 'ES', 259),
  ('0eab736f-6598-503b-a5a4-e470d11d2f89', 'UNIVERSIDAD DE LEÓN ADEMAR', 'Primera Nacional Masculina', 'Grupo B', 'Castilla y León', 'ES', 258),
  ('e60a7d2f-f45c-5109-acfc-cbb7104a020c', 'UNIÓN FINANCIERA', 'Primera Nacional Masculina', 'Grupo B', 'Asturias', 'ES', 257),
  ('0b278ad9-3a26-579c-b2f9-d32ec0c995d4', 'SDC ASTANDER ASTILLERO', 'Primera Nacional Masculina', 'Grupo B', 'Cantabria', 'ES', 256),
  ('e7f30eaa-3eed-54c4-aa59-fdc2e40da81f', 'ROYAL PREMIUM GIJON', 'Primera Nacional Masculina', 'Grupo B', 'Asturias', 'ES', 255),
  ('07138ede-9edb-56d8-86f8-5610196a2515', 'RECOLETAS ARROYO CABERO EDIFICACIONES', 'Primera Nacional Masculina', 'Grupo B', 'Castilla y León', 'ES', 254),
  ('2a9abb45-9f5e-5f7f-b5d6-94bce658d4e1', 'REAL GRUPO DE CULTURA COVADONGA', 'Primera Nacional Masculina', 'Grupo B', 'Asturias', 'ES', 253),
  ('f08670f3-4d78-535b-b869-5565503d67b2', 'LAFUENTE PEREDA CIUDAD DE SANTANDER', 'Primera Nacional Masculina', 'Grupo B', 'Cantabria', 'ES', 252),
  ('cf8844bc-fbad-55fd-ab72-7ed6b146787f', 'HORIZONTE ATLETICA', 'Primera Nacional Masculina', 'Grupo B', 'Castilla-La Mancha', 'ES', 251),
  ('6e80a5c4-5730-574e-8c99-428d9fd9e6ab', 'EZEQUIEL 4VALLES LA ROBLA', 'Primera Nacional Masculina', 'Grupo B', 'Castilla y León', 'ES', 250),
  ('978a07c3-043d-59df-8403-613c34be6b51', 'CONGESA XXI BALONMANO CIUDAD DE SALAMANCA', 'Primera Nacional Masculina', 'Grupo B', 'Castilla y León', 'ES', 249),
  ('1294ecb4-c3da-53fb-b3f7-5e3bf2db03b0', 'CLUB BALONMANO SORIA', 'Primera Nacional Masculina', 'Grupo B', 'Castilla y León', 'ES', 248),
  ('529dada5-54ed-55b7-9081-a86f82163fc0', 'CLUB BALONMANO CAMARGO', 'Primera Nacional Masculina', 'Grupo B', 'Cantabria', 'ES', 247),
  ('1eb0bdcb-2f97-53e8-813a-5ca3c3c1df5c', 'BM. SANTOÑA', 'Primera Nacional Masculina', 'Grupo B', 'Cantabria', 'ES', 246),
  ('82446c95-82a4-5b1b-b1eb-f6d404a5946d', 'BATHCO BM. TORRELAVEGA', 'Primera Nacional Masculina', 'Grupo B', 'Cantabria', 'ES', 245),
  ('12ba6f72-58e6-5ac0-affe-400e839ad4a6', 'BALONMANO CAJA RURAL ZAMORA', 'Primera Nacional Masculina', 'Grupo B', 'Castilla y León', 'ES', 244),
  ('d8d012ed-9c49-5ec4-8cd9-02597cc52c52', 'AUTO-CENTER PRINCIPADO', 'Primera Nacional Masculina', 'Grupo B', 'Asturias', 'ES', 243),
  ('b5a6a911-6dc8-592b-97cb-05f96a6d9fa2', '“SERMARTHER” CIUDAD DE TACORONTE', 'Primera Nacional Masculina', 'Grupo A', 'Islas Canarias', 'ES', 240),
  ('aa0b1f84-61c4-53a6-aff7-db273fda0e17', 'LIRON TEUCRO 80 ANIVERSARIO', 'Primera Nacional Masculina', 'Grupo A', 'Galicia', 'ES', 239),
  ('9459d0cc-d323-5e37-a0a9-433b85d41a6e', 'JUVENTUD LAS PALMAS', 'Primera Nacional Masculina', 'Grupo A', 'Islas Canarias', 'ES', 238),
  ('3868cf51-acd7-57ad-a130-c955f43003a3', 'GRANITOS IBERICOS CARBALLAL', 'Primera Nacional Masculina', 'Grupo A', 'Galicia', 'ES', 237),
  ('46715df6-16b9-5949-8dc3-e4b849f62600', 'DISICLÍN BALONMÁN LALÍN', 'Primera Nacional Masculina', 'Grupo A', 'Galicia', 'ES', 236),
  ('5e88e93e-54db-5ba1-944b-401968c9837b', 'DESATASCOS JUMBO GÁLDAR', 'Primera Nacional Masculina', 'Grupo A', 'Islas Canarias', 'ES', 235),
  ('5763a9d4-3c27-5139-b59f-c8633bfdc972', 'CAMPICARN-MARTINPEX BM. PORRIÑO', 'Primera Nacional Masculina', 'Grupo A', 'Galicia', 'ES', 234),
  ('fe0acac6-17ad-50a7-89fc-8080c97b4492', 'CALVO XIRIA', 'Primera Nacional Masculina', 'Grupo A', 'Galicia', 'ES', 233),
  ('50f6737a-764a-5919-bff7-51f2d8487f99', 'BUEU ATLETICO BALONMAN', 'Primera Nacional Masculina', 'Grupo A', 'Galicia', 'ES', 232),
  ('669bfc77-0d15-5d68-aa03-35a1933e38a2', 'BM RIBEIRO RODOSA OURENSE PROVINCIA TERMAL', 'Primera Nacional Masculina', 'Grupo A', 'Galicia', 'ES', 231),
  ('283de182-ad72-5eda-be55-864767f7852d', 'BM INGENIO', 'Primera Nacional Masculina', 'Grupo A', 'Islas Canarias', 'ES', 230),
  ('7a548d45-02c0-5d30-840c-f755864d1c41', 'BALONMANO RECONQUISTA DE VIGO', 'Primera Nacional Masculina', 'Grupo A', 'Galicia', 'ES', 229),
  ('db48b48c-1c8c-5a4b-b597-4c9f0db65048', 'BALONMAN SAEPLAST CAÑIZA', 'Primera Nacional Masculina', 'Grupo A', 'Galicia', 'ES', 228),
  ('5fcd9a0c-43c4-5d54-b8dd-6eae8fbb8a1a', 'BALONMAN CULLEREDO', 'Primera Nacional Masculina', 'Grupo A', 'Galicia', 'ES', 227),
  ('86af37be-9c02-547c-baa7-bf3c66667b63', 'AUTOMANIA LUCEROS', 'Primera Nacional Masculina', 'Grupo A', 'Galicia', 'ES', 226),
  ('c48634ad-1e20-5df3-ab78-5287bed57d86', 'ATTICA 21 HOTELS OAR CORUÑA', 'Primera Nacional Masculina', 'Grupo A', 'Galicia', 'ES', 225),
  ('016e2cd1-2577-5b2b-a9b1-f20279bfdb7e', 'VALINOX NOVÁS', 'División de Honor Plata Masculina', null, 'Galicia', 'ES', 224),
  ('0ef2561a-5f2e-54eb-b3ad-8d86991507ef', 'UBU SAN PABLO BURGOS', 'División de Honor Plata Masculina', null, 'Castilla y León', 'ES', 223),
  ('fbe321d2-4666-58a9-adfb-a0dc644e2c32', 'TRASMAPI GOBYCAR UD IBIZA H. C. EIVISSA', 'División de Honor Plata Masculina', null, 'Islas Baleares', 'ES', 222),
  ('9f59d30b-d35a-5bdb-a2b7-7d8ba7ad2297', 'TROPS MÁLAGA', 'División de Honor Plata Masculina', null, 'Andalucía', 'ES', 221),
  ('e847ae95-a28c-5f07-8598-1c6c14ce6538', 'ID ENERGY CASERIO', 'División de Honor Plata Masculina', null, 'Castilla-La Mancha', 'ES', 220),
  ('43513544-dc12-55cf-8310-78e0dceba191', 'HORNEO EON ALICANTE', 'División de Honor Plata Masculina', null, 'Comunidad Valenciana', 'ES', 219),
  ('b52c6c97-a3d5-57fa-9a23-880ae04afbd2', 'FUNDACIÓN AGUSTINOS ALICANTE', 'División de Honor Plata Masculina', null, 'Comunidad Valenciana', 'ES', 218),
  ('20275911-044b-5827-b44b-194929754f63', 'FERTIBERIA PUERTO SAGUNTO', 'División de Honor Plata Masculina', null, 'Comunidad Valenciana', 'ES', 217),
  ('df1d8fa1-0dc0-59ed-9102-3f5da2b7365b', 'DOLMENES ANTEQUERA', 'División de Honor Plata Masculina', null, 'Andalucía', 'ES', 216),
  ('c7112b4d-7df5-597c-9340-7bd490f2d7a0', 'CLUB CISNE COLEGIO LOS SAUCES', 'División de Honor Plata Masculina', null, 'Galicia', 'ES', 215),
  ('a8fd64f5-2485-5072-93f5-58f54534ea29', 'CLUB BALONMANO ALCOBENDAS', 'División de Honor Plata Masculina', null, 'Comunidad de Madrid', 'ES', 214),
  ('8bb118ec-8d6a-59b4-a17a-07095f178979', 'BM. LANZAROTE CIUDAD DE ARRECIFE', 'División de Honor Plata Masculina', null, 'Islas Canarias', 'ES', 213),
  ('4f341d53-6c86-5e1e-9e8d-3676ac2dc0d7', 'BLENDIO SINFIN SANTANDER', 'División de Honor Plata Masculina', null, 'Cantabria', 'ES', 212),
  ('2cced6df-bbdb-535a-b1e0-b6ca20d852c4', 'BARÇA ATLÈTIC', 'División de Honor Plata Masculina', null, 'Cataluña', 'ES', 211),
  ('781a814d-64f5-5e8d-86b9-70ec3a7d78c3', 'BALONMANO PROIN SEVILLA', 'División de Honor Plata Masculina', null, 'Andalucía', 'ES', 210),
  ('69ed5449-2da2-5267-8a5d-166adde28abb', 'AMENABAR ZARAUTZ Z.K.E.', 'División de Honor Plata Masculina', null, 'País Vasco', 'ES', 209),
  ('38378af0-4645-5cca-b924-3b12b7120a9b', 'VIVEROS HEROL BM NAVA', 'Liga Plenitude (División de Honor Masculina)', null, 'Castilla y León', 'ES', 208),
  ('814fef01-1436-59fd-9345-2075578086a8', 'TUBOS ARANDA VILLA DE ARANDA', 'Liga Plenitude (División de Honor Masculina)', null, 'Castilla y León', 'ES', 207),
  ('2cfa46f4-da96-5dd2-8716-36f5e608542d', 'SERVIGROUP HOTELES BENIDORM', 'Liga Plenitude (División de Honor Masculina)', null, 'Comunidad Valenciana', 'ES', 206),
  ('0bd5aa3d-4caa-5504-a47d-8ee3935190f0', 'REBI BALONMANO CUENCA', 'Liga Plenitude (División de Honor Masculina)', null, 'Castilla-La Mancha', 'ES', 205),
  ('740c3f93-7d92-50a3-a233-04ec55bacb45', 'RECOLETAS ATLÉTICO VALLADOLID', 'Liga Plenitude (División de Honor Masculina)', null, 'Castilla y León', 'ES', 204),
  ('8bcd2f5a-6ba6-5182-82d2-6be993b34fed', 'IMPULSE BM. GUADALAJARA', 'Liga Plenitude (División de Honor Masculina)', null, 'Castilla-La Mancha', 'ES', 203),
  ('1e185de3-7e5b-5292-827d-01991344e3e7', 'HELVETIA ANAITASUNA', 'Liga Plenitude (División de Honor Masculina)', null, 'Navarra', 'ES', 202),
  ('1f0b395c-1a8a-58a4-a335-cce6ed7f2a29', 'FRIGORÍFICOS DEL MORRAZO', 'Liga Plenitude (División de Honor Masculina)', null, 'Galicia', 'ES', 201),
  ('5e22343c-73ec-5193-b174-df847399714b', 'FRAIKIN BM. GRANOLLERS', 'Liga Plenitude (División de Honor Masculina)', null, 'Cataluña', 'ES', 200),
  ('94e51e85-3ebc-5a20-b8ac-089ace9fc8ad', 'BM LOGROÑO LA RIOJA', 'Liga Plenitude (División de Honor Masculina)', null, 'La Rioja', 'ES', 199),
  ('0f284365-9801-5127-9d88-46883eb2e03a', 'BIDASOA IRUN', 'Liga Plenitude (División de Honor Masculina)', null, 'País Vasco', 'ES', 198),
  ('f578be66-5703-5c3a-9495-08b2a109072c', 'BATHCO BM. TORRELAVEGA', 'Liga Plenitude (División de Honor Masculina)', null, 'Cantabria', 'ES', 197),
  ('bc1953dc-1823-5512-a840-9eb32eb22aa2', 'BARÇA', 'Liga Plenitude (División de Honor Masculina)', null, 'Cataluña', 'ES', 196),
  ('b8065a6e-e711-59d8-b410-538c94015453', 'BADA HUESCA', 'Liga Plenitude (División de Honor Masculina)', null, 'Aragón', 'ES', 195),
  ('14c8e4ac-5d81-578e-8766-3ff7b3f0fed6', 'ABANCA ADEMAR LEÓN', 'Liga Plenitude (División de Honor Masculina)', null, 'Castilla y León', 'ES', 194),
  ('c80a7b9e-ae4f-58a9-8010-e0fbf2cb8369', 'ÁNGEL XIMÉNEZ-PUENTE GENIL', 'Liga Plenitude (División de Honor Masculina)', null, 'Andalucía', 'ES', 193),
  ('dabc5843-0c4f-5453-a96a-00ccb0d64e63', 'UCAM BALONMANO MURCIA', 'División de Honor Plata Femenina', 'Grupo D', 'Región de Murcia', 'ES', 406),
  ('60819fe5-0c92-5213-9e75-76770f5d7814', 'SERVIGROUP HOTELES BENIDORM', 'División de Honor Plata Femenina', 'Grupo D', 'Comunidad Valenciana', 'ES', 405),
  ('873273ab-1288-54b9-a192-a5d3e2f5f71a', 'MELILLA CIUDAD DEL DEPORTE BM T- MARAVILLA', 'División de Honor Plata Femenina', 'Grupo D', 'Ciudad Autónoma de Melilla', 'ES', 404),
  ('b7c19f2f-6e85-5ca8-a31b-bf153cfa3379', 'MADRID BASE VILLAVERDE', 'División de Honor Plata Femenina', 'Grupo D', 'Comunidad de Madrid', 'ES', 403),
  ('34298811-c657-52d0-96d5-02b377ce5d90', 'IKERSA ALMERIA', 'División de Honor Plata Femenina', 'Grupo D', 'Andalucía', 'ES', 402),
  ('df36e254-50cb-5a0c-a7e3-0c8d94eba8c9', 'ID ENERGY CASERIO', 'División de Honor Plata Femenina', 'Grupo D', 'Castilla-La Mancha', 'ES', 401),
  ('82e48eb3-2f17-5e4c-b6b2-022edc2684c3', 'HELVETIA MONTEQUINTO', 'División de Honor Plata Femenina', 'Grupo D', 'Andalucía', 'ES', 400),
  ('5a789089-f321-5b07-be38-dce1f07a4e01', 'GESTORIA BRAVO C. BM. COLEGIO SAN FCO. DE ASIS MIJAS', 'División de Honor Plata Femenina', 'Grupo D', 'Andalucía', 'ES', 399),
  ('1a203503-4a71-5ac6-8f10-1d844d610207', 'DEZA CBM', 'División de Honor Plata Femenina', 'Grupo D', 'Andalucía', 'ES', 398),
  ('87affc81-5e6b-51e5-a046-ff4e84b96d56', 'CLUB BM ESTUDIANTES', 'División de Honor Plata Femenina', 'Grupo D', 'Andalucía', 'ES', 397),
  ('8296263f-a771-5d3a-87a6-a6a562757bdd', 'CLUB BALONMANO ALCOBENDAS', 'División de Honor Plata Femenina', 'Grupo D', 'Comunidad de Madrid', 'ES', 396),
  ('8c36bc43-fb3e-54ef-be8a-96de49f2a6ae', 'BM. SOLUCAR', 'División de Honor Plata Femenina', 'Grupo D', 'Andalucía', 'ES', 395),
  ('4aae488d-5111-5fdf-8182-09de4c6af5de', 'BALONMANO CASA ALVAREZ IMPERIAL', 'División de Honor Plata Femenina', 'Grupo D', 'Castilla-La Mancha', 'ES', 394),
  ('7ab4dd64-5474-5219-8ce0-197475837d1b', 'ATTICGO BM ELCHE', 'División de Honor Plata Femenina', 'Grupo D', 'Comunidad Valenciana', 'ES', 393),
  ('4af78b4e-4d6d-588b-8359-b236f9cd4f35', 'REDI-HANDBOL ONDA', 'División de Honor Plata Femenina', 'Grupo C', 'Comunidad Valenciana', 'ES', 392),
  ('78a9b45c-9e67-5da7-b61f-385ffcfa3ce9', 'OAR GRACIA SABADELL', 'División de Honor Plata Femenina', 'Grupo C', 'Cataluña', 'ES', 391),
  ('6c1edeb1-0761-511e-920b-408e682899d5', 'MUBAK BM LA ROCA', 'División de Honor Plata Femenina', 'Grupo C', 'Cataluña', 'ES', 390),
  ('12a60a56-4c27-54eb-92ec-c32133a72b5c', 'MGC MUTUA HANDBOL RIBES', 'División de Honor Plata Femenina', 'Grupo C', 'Cataluña', 'ES', 389),
  ('a83af23e-b198-58d5-a31e-dd474bab76a0', 'LEVANTE UDBM MARNI', 'División de Honor Plata Femenina', 'Grupo C', 'Comunidad Valenciana', 'ES', 388),
  ('2e4ee267-b872-5d91-a7af-ec3f9b690c5a', 'LLEIDA HANDBOL CLUB', 'División de Honor Plata Femenina', 'Grupo C', 'Cataluña', 'ES', 387),
  ('9b9c158d-9a71-5ae2-80cd-90e9049d8ee7', 'HANDBOL SANT QUIRZE', 'División de Honor Plata Femenina', 'Grupo C', 'Cataluña', 'ES', 386),
  ('8ada91c8-af18-5c3a-ae83-660f0e1252e7', 'HANDBOL SANT JOAN DESPÍ A', 'División de Honor Plata Femenina', 'Grupo C', 'Cataluña', 'ES', 385),
  ('9bdff9ae-301f-58b9-89de-d493fdca853b', 'HANDBOL GAVÀ', 'División de Honor Plata Femenina', 'Grupo C', 'Cataluña', 'ES', 384),
  ('bc710834-9610-5a5e-aea9-204523828f09', 'FUNDACIO HANDBOL SANT VICENÇ', 'División de Honor Plata Femenina', 'Grupo C', 'Cataluña', 'ES', 383),
  ('ca5a188f-6b18-5dbf-9162-5a9f12126de4', 'CLUB HANDBOL PALAUTORDERA – SALICRÚ', 'División de Honor Plata Femenina', 'Grupo C', 'Cataluña', 'ES', 382),
  ('8b7ae2c4-344a-5cca-a534-5ad5a501a5b8', 'CLUB HANDBOL AMPOSTA', 'División de Honor Plata Femenina', 'Grupo C', 'Cataluña', 'ES', 381),
  ('d7404b3d-5661-5d4a-9b8d-e2a78bbb0d5c', 'CLUB ALMASSORA BALONMANO', 'División de Honor Plata Femenina', 'Grupo C', 'Comunidad Valenciana', 'ES', 380),
  ('c6ed92b3-2eeb-5838-9853-78cd96a9c8da', 'AB INVESTMENTS JOVENTUT MATARO', 'División de Honor Plata Femenina', 'Grupo C', 'Cataluña', 'ES', 379),
  ('1d4a607f-4fb1-52d2-b28d-2d09ccf8be10', 'SCHÄR COLORES ZARAGOZA', 'División de Honor Plata Femenina', 'Grupo B', 'Aragón', 'ES', 378),
  ('6c66f85c-a43a-547f-891c-2ac8d3f6fc95', 'REPLASA BETI-ONAK', 'División de Honor Plata Femenina', 'Grupo B', 'Navarra', 'ES', 377),
  ('15766039-9993-55f9-bbfc-327343db714e', 'MEK EIBAR ESKUBALOIA', 'División de Honor Plata Femenina', 'Grupo B', 'País Vasco', 'ES', 376),
  ('65515023-84a1-55f0-9667-4634f2883c04', 'LOIZAGA', 'División de Honor Plata Femenina', 'Grupo B', 'País Vasco', 'ES', 375),
  ('b6eb798a-bf01-53f9-bdc4-5ec931c9191e', 'LAUKO ERMUKO ERROTABARRI', 'División de Honor Plata Femenina', 'Grupo B', 'País Vasco', 'ES', 374),
  ('d28d0aca-49bb-5669-9fe7-ab03ca548012', 'KUKULLAGA ETXEBARRI', 'División de Honor Plata Femenina', 'Grupo B', 'País Vasco', 'ES', 373),
  ('592520c5-0b73-51ad-b3ae-1d205b397179', 'GRUPO KURSAAL BASAURI', 'División de Honor Plata Femenina', 'Grupo B', 'País Vasco', 'ES', 372),
  ('82486643-8d05-594c-acac-108c18d2a261', 'GALA GAR TOPER ZARAGOZA BM LA JOTA', 'División de Honor Plata Femenina', 'Grupo B', 'Aragón', 'ES', 371),
  ('551db537-3bad-5a45-abd8-a013e38226a0', 'CAJAVIVA BLENDIO SINFIN SANTANDER', 'División de Honor Plata Femenina', 'Grupo B', 'Cantabria', 'ES', 370),
  ('a323ad0c-1a6b-5042-88e6-2390817d20d7', 'BM. LOYOLA', 'División de Honor Plata Femenina', 'Grupo B', 'Navarra', 'ES', 369),
  ('76036d29-39de-58f3-81d1-05ec8d53b351', 'BERANGO URDULIZ ESKUBALOIA', 'División de Honor Plata Femenina', 'Grupo B', 'País Vasco', 'ES', 368),
  ('0cd5fa1a-555c-58e8-a44f-57518c32edd6', 'BERA BERA', 'División de Honor Plata Femenina', 'Grupo B', 'País Vasco', 'ES', 367),
  ('ff88233e-0051-525a-9980-e97a16d50302', 'ANABEL LEE CAMARGO 74', 'División de Honor Plata Femenina', 'Grupo B', 'Cantabria', 'ES', 366),
  ('77abecdd-be2e-5bbe-9ab0-586ae152a0dc', 'AIALA ZARAUTZ Z.K.E.', 'División de Honor Plata Femenina', 'Grupo B', 'País Vasco', 'ES', 365),
  ('f225715d-75d8-5ee4-aae3-e43c526962e0', 'SAR RODAVIGO', 'División de Honor Plata Femenina', 'Grupo A', 'Galicia', 'ES', 364),
  ('02315de6-ab12-52e1-8bd9-653ad8aff52b', 'RUBENSA INDUPOR BM PORRIÑO', 'División de Honor Plata Femenina', 'Grupo A', 'Galicia', 'ES', 363),
  ('5c2128ba-1119-5937-84fa-adb6824a56f2', 'ROCASA GRAN CANARIA', 'División de Honor Plata Femenina', 'Grupo A', 'Canarias', 'ES', 362),
  ('973f4000-30dc-556b-9e5a-852613f0904b', 'OLIVEIRA & FARO SAEPLAST CAÑIZA', 'División de Honor Plata Femenina', 'Grupo A', 'Galicia', 'ES', 361),
  ('aac86030-1139-59fd-887a-6a5418a8e290', 'JUVENTUD LAS PALMAS', 'División de Honor Plata Femenina', 'Grupo A', 'Islas Canarias', 'ES', 360),
  ('f7e349a6-de37-55bd-861f-4996c1bbf41a', 'INELSA SOLAR ASMUBAL MEAÑO', 'División de Honor Plata Femenina', 'Grupo A', 'Galicia', 'ES', 359),
  ('36315801-395d-56f3-b79f-b23a43cec62c', 'HAND VALL VALLADOLID', 'División de Honor Plata Femenina', 'Grupo A', 'Castilla y León', 'ES', 358),
  ('930829f7-b6b8-5adb-811b-28fdfb97c92a', 'CLUB DEPORTIVO BALONMANO FUENTES CARRIONAS', 'División de Honor Plata Femenina', 'Grupo A', 'Castilla y León', 'ES', 357),
  ('0c5e1146-441f-5cf3-84c0-38e6804a39fa', 'CLUB BALONMANO GETASUR', 'División de Honor Plata Femenina', 'Grupo A', 'Comunidad de Madrid', 'ES', 356),
  ('33ffb7c5-c2a0-5893-af5a-01567a00893b', 'C. B ROMADE', 'División de Honor Plata Femenina', 'Grupo A', 'Canarias', 'ES', 355),
  ('bf020ff3-ac1b-571e-965c-77895329168e', 'BALONMANO SANTA CRUZ DE TENERIFE', 'División de Honor Plata Femenina', 'Grupo A', 'Canarias', 'ES', 354),
  ('901116c3-30bf-54d4-a217-730e56ccd41e', 'BALONMANO LEGANÉS', 'División de Honor Plata Femenina', 'Grupo A', 'Comunidad de Madrid', 'ES', 353),
  ('74c83bb4-cf74-5279-98bc-8bd51d9e0b36', 'BALONMANO GIJON', 'División de Honor Plata Femenina', 'Grupo A', 'Asturias', 'ES', 352),
  ('2e7d9109-871b-56d3-a747-8773428f4f75', 'ALEGRA BM SANSE', 'División de Honor Plata Femenina', 'Grupo A', 'Comunidad de Madrid', 'ES', 351),
  ('3a291a1e-f523-5f8b-a5b1-a78b89c2a468', 'ZONZAMAS PLUS CAR LANZAROTE', 'División de Honor Oro Femenina', null, 'Canarias', 'ES', 350),
  ('9870689e-937b-55b9-af21-aace1d9111ed', 'WISE ANAITASUNA', 'División de Honor Oro Femenina', null, 'Navarra', 'ES', 349),
  ('bb8d473f-7e49-5b63-ac28-663680c2d203', 'VINO DOÑA BERENGUELA BM. BOLAÑOS', 'División de Honor Oro Femenina', null, 'Castilla-La Mancha', 'ES', 348),
  ('7ebf9910-66b8-5ccf-bbf7-1b9a743f70ff', 'UNEATLANTICO PEREDA', 'División de Honor Oro Femenina', null, 'Cantabria', 'ES', 347),
  ('60f669fd-142f-5a5c-9abb-644d04c323e2', 'SOLISS BM POZUELO DE CVA', 'División de Honor Oro Femenina', null, 'Castilla-La Mancha', 'ES', 346),
  ('52ceb7dc-0b64-510a-a5d7-3ddecc3662c0', 'SOLIMUSIC EVENTS CARBALLAL', 'División de Honor Oro Femenina', null, 'Galicia', 'ES', 345),
  ('14d1c190-2fbc-5a46-a8f0-87582735e111', 'SALMA ADESAL', 'División de Honor Oro Femenina', null, 'Andalucía', 'ES', 344),
  ('15c1ee14-87ac-58ea-a0dc-97f54177d60f', 'LOBAS GLOBAL ATAC OVIEDO', 'División de Honor Oro Femenina', null, 'Asturias', 'ES', 343),
  ('f00b5f5f-66c2-56c4-ac60-5bb369d1779a', 'LANZAROTE – PUERTO DEL CARMEN', 'División de Honor Oro Femenina', null, 'Canarias', 'ES', 342),
  ('4e444ade-89a0-5591-9146-5055a1bbe301', 'GRUPO USA H. MISLATA', 'División de Honor Oro Femenina', null, 'Comunidad Valenciana', 'ES', 341),
  ('dda1aceb-34ff-5664-a482-ec13dade80a6', 'CICAR LANZAROTE CIUDAD DE ARRECIFE', 'División de Honor Oro Femenina', null, 'Canarias', 'ES', 340),
  ('936e7c02-8ffa-5464-81b1-7819f6898aa2', 'CAJA RURAL CLEBA', 'División de Honor Oro Femenina', null, 'Castilla y León', 'ES', 339),
  ('5310e500-701c-53ac-a230-472084683028', 'BM IKASA BOADILLA', 'División de Honor Oro Femenina', null, 'Comunidad de Madrid', 'ES', 338),
  ('6a8b1295-57c7-5a6b-9402-637887b91a1d', 'AGRINOVA COSTA DE ALMERIA ROQUETAS', 'División de Honor Oro Femenina', null, 'Andalucía', 'ES', 337),
  ('df5f97f3-a367-56d8-9385-fe4f0754c713', 'SUPER AMARA BERA BERA', 'Liga Guerreras Iberdrola (División de Honor Femenina)', null, 'País Vasco', 'ES', 336),
  ('cf686f80-fcba-54e7-ae5a-d619c599fcc4', 'ROCASA GRAN CANARIA', 'Liga Guerreras Iberdrola (División de Honor Femenina)', null, 'Canarias', 'ES', 335),
  ('0db65aea-1f29-5b0a-81b3-71ad23daac02', 'REPLASA BETI-ONAK', 'Liga Guerreras Iberdrola (División de Honor Femenina)', null, 'Navarra', 'ES', 334),
  ('7d058d2d-2af0-504f-8c87-180e1da33fe9', 'MOTIVEMARKET.COM GIJÓN', 'Liga Guerreras Iberdrola (División de Honor Femenina)', null, 'Asturias', 'ES', 333),
  ('25e41a38-d1be-54df-a006-4a38f7f9833b', 'MECALIA ATLETICO GUARDES', 'Liga Guerreras Iberdrola (División de Honor Femenina)', null, 'Galicia', 'ES', 332),
  ('f81160ae-2a3b-5605-8621-14259488b3d4', 'KH-7 BM. GRANOLLERS', 'Liga Guerreras Iberdrola (División de Honor Femenina)', null, 'Cataluña', 'ES', 331),
  ('c83c8bce-8f19-586c-a1fa-d8bcc92fc1a4', 'GRAFOMETAL LA RIOJA', 'Liga Guerreras Iberdrola (División de Honor Femenina)', null, 'La Rioja', 'ES', 330),
  ('24b18102-64c7-5306-bce9-937ef55955e2', 'ELDA PRESTIGIO', 'Liga Guerreras Iberdrola (División de Honor Femenina)', null, 'Comunidad Valenciana', 'ES', 329),
  ('a9363b60-d89a-54b9-a29e-648e1bcf9f16', 'COSTA DEL SOL MALAGA', 'Liga Guerreras Iberdrola (División de Honor Femenina)', null, 'Andalucía', 'ES', 328),
  ('1838d4c2-f926-528b-a021-47eba6419d59', 'CONSERVAS ORBE ZENDAL BM PORRIÑO', 'Liga Guerreras Iberdrola (División de Honor Femenina)', null, 'Galicia', 'ES', 327),
  ('82b1a461-31cf-5674-bfe8-d8ec7d8a4907', 'C.BM. MORVEDRE', 'Liga Guerreras Iberdrola (División de Honor Femenina)', null, 'Comunidad Valenciana', 'ES', 326),
  ('8e8ce7ee-e474-524b-880e-a031981cfec3', 'CAJA RURAL AULA VALLADOLID', 'Liga Guerreras Iberdrola (División de Honor Femenina)', null, 'Castilla y León', 'ES', 325),
  ('4c5c6907-9cba-5c0c-84cd-0456634f0abf', 'BALONMANO ZUAZO FEMENINO', 'Liga Guerreras Iberdrola (División de Honor Femenina)', null, 'País Vasco', 'ES', 324),
  ('a9bb6388-74c1-5e34-8c51-22f6fd0284e8', 'ATTICGO BM ELCHE', 'Liga Guerreras Iberdrola (División de Honor Femenina)', null, 'Comunidad Valenciana', 'ES', 323)
on conflict (id) do nothing;


-- Ofertas anteriores: visibles para los miembros como histórico (no admiten candidaturas).
alter table public.listings add column if not exists is_archive boolean not null default false;
drop policy if exists "listings: archive readable" on public.listings;
create policy "listings: archive readable" on public.listings
  for select to authenticated using (is_archive and status = 'closed');

create or replace function public.search_listings(
  p_query          text default null,
  p_country        text default null,          -- 'INT' = internacional
  p_types          public.listing_type[] default null,
  p_position       public.player_position default null,
  p_scope          text default 'board',       -- board | mine | saved | applied | archive
  p_sort           text default 'recent',
  p_exclude        uuid default null,
  p_limit          int default 20,
  p_offset         int default 0
)
returns table (
  id               uuid,
  owner_id         uuid,
  type             public.listing_type,
  org_name         text,
  title            text,
  highlight        text,
  subtitle         text,
  league           text,
  country          text,
  "position"       public.player_position,
  salary           text,
  status           public.listing_status,
  created_at       timestamptz,
  expires_at       timestamptz,
  owner_name       text,
  owner_avatar     text,
  owner_verified   boolean,
  interest         int,
  applications     int,
  is_saved         boolean,
  my_application   public.application_status,
  total_count      bigint
)
language plpgsql
stable
security invoker
set search_path = ''
as $$
declare
  v_like text;
begin
  if auth.uid() is null then
    raise exception 'not_authenticated' using errcode = 'insufficient_privilege';
  end if;
  v_like := case when nullif(btrim(p_query), '') is null then null
    else '%' || replace(replace(replace(btrim(p_query), '\', '\\'), '%', '\%'), '_', '\_') || '%' end;

  return query
  select
    l.id, l.owner_id, l.type, l.org_name, l.title, l.highlight, l.subtitle, l.league, l.country::text,
    l.position, l.salary, l.status, l.created_at, l.expires_at,
    p.display_name, p.avatar_path, p.verification_status = 'verified',
    public.listing_interest(l.id),
    case when l.owner_id = auth.uid()
      then (select count(*)::int from public.listing_applications a where a.listing_id = l.id) end,
    exists (select 1 from public.listing_saves s where s.listing_id = l.id and s.user_id = auth.uid()),
    (select a.status from public.listing_applications a where a.listing_id = l.id and a.applicant_id = auth.uid()),
    count(*) over ()
  from public.listings l
  join public.profiles p on p.id = l.owner_id
  where
    (case p_scope
       when 'mine' then l.owner_id = auth.uid()
       when 'saved' then exists (select 1 from public.listing_saves s where s.listing_id = l.id and s.user_id = auth.uid())
       when 'applied' then exists (select 1 from public.listing_applications a where a.listing_id = l.id and a.applicant_id = auth.uid())
       when 'archive' then l.is_archive and l.status = 'closed'
       else l.status = 'active' and l.expires_at > now()
     end)
    and (p_exclude is null or l.id <> p_exclude)
    and (p_types is null or l.type = any (p_types))
    and (p_position is null or l.position = p_position)
    and (p_country is null or (p_country = 'INT' and l.country is null) or l.country = p_country)
    and (v_like is null or l.title ilike v_like or l.highlight ilike v_like or l.org_name ilike v_like
         or l.subtitle ilike v_like or l.league ilike v_like)
  order by
    case when p_sort = 'interest' then public.listing_interest(l.id) end desc nulls last,
    l.created_at desc
  limit least(greatest(p_limit, 1), 50)
  offset greatest(p_offset, 0);
end;
$$;
grant execute on function public.search_listings to authenticated;

do $$
declare
  v_owner uuid := (select profile_id from public.admins order by created_at limit 1);
begin
  if v_owner is null then
    raise notice 'Sin administrador: las ofertas antiguas no se importan (vuelve a ejecutar tras darte de alta como admin).';
    return;
  end if;
  insert into public.listings
    (id, owner_id, type, org_name, title, highlight, league, country, position, description, status, created_at, updated_at, expires_at, is_archive)
  values
      ('a6be19d2-5583-5145-a3ce-7dd48b827d13', v_owner, 'club_seeks', 'Club de la provincia de Pontevedra', 'Club gallego busca', 'entrenador/a senior femenino', null, 'ES', null, 'Buscamos una persona comprometida, con capacidad de liderazgo y ganas de formar parte de un proyecto deportivo serio y en crecimiento.
Requisitos
Titulación mínima Nivel 2 de Entrenador/a.
Experiencia previa en balonmano base, senior o femenino (valorable).
Capacidad de gestión de grupo y trabajo en equipo.
Disponibilidad para entrenamientos y competición.
Funciones
Planificación y dirección de entrenamientos.
Gestión técnica y táctica del equipo.
Dirección de partidos oficiales.
Coordinación con la estructura deportiva del club.
Se ofrece
Incorporación a un proyecto estable y ambicioso.
Buen ambiente de trabajo y entorno deportivo.
Posibilidad de crecimiento dentro del club.
Condiciones según perfil y experiencia.
📩 Las personas interesadas pueden enviar CV deportivo y titulaciones por mensaje privado o al canal de contacto oficial del club.', 'closed', '2026-05-08T10:11:09+00', '2026-05-08T10:11:09+00', '2026-05-08T10:11:09+00'::timestamptz + interval '90 days', true),
      ('06c0b081-c84c-571a-847b-14ad8635f51e', v_owner, 'club_seeks', 'Club en fase de ascenso a DH Plata', 'Club en fase de ascenso busca', 'jugador de primera línea', 'División de Honor Plata Masculina (fase de ascenso)', 'ES', null, 'Club clasificado a fase de ascenso a División de Honor Plata masculina busca incorporar un jugador de primera línea polivalente para reforzar su plantilla en un momento clave de la temporada. Se trata de un proyecto ambicioso, con aspiraciones reales de ascenso y una estructura competitiva consolidada.
Requisitos del perfil• Experiencia previa en competiciones nacionales.• Capacidad para adaptarse a diferentes posiciones de la primera línea.• Buen nivel de lanzamiento y lectura táctica en situaciones ofensivas.• Capacidad para asumir responsabilidades en momentos de presión.• Aportación defensiva relevante, preferiblemente en un tres o un dos defensivo.• Profesionalidad, compromiso y disponibilidad inmediata.
Qué ofrecemos• Incorporación inmediata para disputar la fase de ascenso.• Proyecto competitivo con objetivos claros de promoción.• Condiciones económicas a valorar según perfil y experiencia.• Entorno exigente y enfocado al rendimiento.
Cómo aplicarInteresados/as pueden enviar su CV deportivo y material reciente (vídeos) a:info@sportsmanagerconnect.es
También puedes presentar tu candidatura a través de la plataforma Sports Manager Connect.', 'closed', '2026-03-18T14:51:35+00', '2026-03-18T14:51:35+00', '2026-03-18T14:51:35+00'::timestamptz + interval '90 days', true),
      ('f20436ab-567c-57a2-9a4d-f37d15638cba', v_owner, 'club_seeks', 'Club de Primera Nacional (Grupo F)', 'Club de zona alta busca', 'central', 'Primera Nacional · Grupo F', 'ES', 'centre_back'::public.player_position, 'Buscamos un central con experiencia en categorías nacionales para reforzar la primera línea de un club consolidado en la zona alta de la clasificación y con un proyecto deportivo estable y de largo recorrido. El rol implica liderazgo ofensivo, capacidad organizativa y un elevado nivel de lectura táctica, siendo parte activa en la dirección del juego y en el equilibrio del equipo.
Requisitos del perfil• Experiencia previa en competiciones nacionales.• Visión de juego, capacidad para organizar el ataque y dar continuidad al ritmo ofensivo.• Buen nivel defensivo y toma de decisiones en situaciones de presión.• Profesionalidad, compromiso y disponibilidad inmediata.
Qué ofrecemos• Alojamiento incluido.• Gastos cubiertos.• Alta en la Seguridad Social.• Minutos, responsabilidad y participación directa en un proyecto competitivo.• Entorno profesional, estabilidad y estructura deportiva consolidada.
Cómo aplicarInteresados/as pueden enviar su CV y material deportivo (vídeos recientes) a:info@sportsmanagerconnect.es
También puedes presentar tu candidatura a través de la plataforma Sports Manager Connect.', 'closed', '2025-12-10T12:02:40+00', '2025-12-10T12:02:40+00', '2025-12-10T12:02:40+00'::timestamptz + interval '90 days', true),
      ('b6e1fcbf-e0e9-5887-bc72-7d0a6eea00c8', v_owner, 'club_seeks', 'Reconquista de Vigo', 'Reconquista de Vigo busca', 'jugador de primera línea', 'Primera Nacional · Grupo A', 'ES', null, 'Condiciones de la oferta:
Alojamiento en Vigo con gastos cubiertos.
Cantidad económica a convenir con el club.
Incorporación inmediata.
Requisitos del perfil:
Jugador con residencia en España.
Capacidad ofensiva: atacante en primera línea.
Capacidad defensiva: especialista en el puesto de 3 defensivo.
Los interesados podrán postularse a través de Sports Manager Connect, plataforma oficial de gestión y oportunidades en el balonmano.', 'closed', '2025-09-09T08:44:07+00', '2025-09-09T08:44:07+00', '2025-09-09T08:44:07+00'::timestamptz + interval '90 days', true)
  on conflict (id) do nothing;
end;
$$;
