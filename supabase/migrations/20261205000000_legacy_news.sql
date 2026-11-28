-- =============================================================================
-- Noticias de la web anterior (WordPress, junio 2025 – mayo 2026)
--
-- 72 noticias propias de Sports Manager Connect, con su fecha original y su
-- foto (public/news/legacy/). Ids fijos: se puede ejecutar más de una vez.
-- Las direcciones antiguas redirigen aquí (src/content/legacy-news.ts).
-- =============================================================================

alter table public.news_articles
  add column if not exists image_url text
    check (image_url is null or image_url ~ '^(/news/|https://)' and char_length(image_url) <= 500);
grant select (image_url) on public.news_articles to anon, authenticated;
grant insert (image_url), update (image_url) on public.news_articles to authenticated;

-- El disparador de publicación pondría la fecha de hoy y a quien ejecuta la
-- migración como revisor: aquí se conservan las fechas originales.
alter table public.news_articles disable trigger news_articles_before_write;

insert into public.news_articles
  (id, status, section, country, competition, language, title, summary, body, author_name, image_url, published_at, created_at)
values
  ('9c43ad75-cd24-5eff-92ee-6b390315505b', 'published', 'results', 'ES', 'División de Honor Plata', 'es', 'Amenabar Zarautz, Dólmenes Antequera y Caja Rural Zamora culminan un fin de semana histórico con el ascenso a División de Honor Plata', 'El balonmano español vivió un fin de semana histórico con los ascensos de Amenabar Zarautz, Dólmenes Antequera y Caja Rural Zamora a la División de Honor Plata Masculina. Los tres conjuntos se proclamaron vencedores de sus respectivas fases de ascenso y culminaron una temporada brillante devolviendo a sus ciudades la ilusión de competir en la segunda categoría nacional.', 'El balonmano nacional ya tiene nuevos protagonistas para la próxima temporada en la División de Honor Plata Masculina. Amenabar Zarautz, Dólmenes Antequera y Caja Rural Zamora certificaron este fin de semana su ascenso tras imponerse en sus respectivas fases finales de Primera Nacional, culminando así tres proyectos deportivos sólidos y ambiciosos.

Los tres conjuntos demostraron personalidad, regularidad y capacidad competitiva en unos play-offs de máxima exigencia, logrando el billete a la segunda categoría del balonmano español y desatando la celebración entre sus aficionados.

El conjunto vasco firmó una fase impecable en Canarias, donde cerró el ascenso con pleno de victorias. El equipo zarauztarra confirmó la gran temporada realizada y selló su regreso a Plata tras superar al Handbol Sant Joan en el partido decisivo.

Por su parte, el equipo andaluz protagonizó uno de los regresos más celebrados del fin de semana. Dólmenes Antequeralogró el ascenso en la fase disputada en Elda, imponiéndose en los encuentros clave y recuperando su plaza en División de Honor Plata apenas una temporada después de perderla. El conjunto dirigido por Agustín Vidal mostró experiencia, carácter y competitividad en los momentos decisivos.

También volvió a sonreír el balonmano zamorano. Caja Rural Zamora completó una brillante fase de ascenso en O Rosal y certificó su regreso a Plata tras una contundente victoria final ante el anfitrión Valinox Novás. El conjunto castellanoleonés terminó líder de grupo después de sumar dos victorias y un empate, demostrando una gran solidez defensiva y madurez competitiva.

El ascenso de estos tres equipos supone además el premio al trabajo continuado de clubes históricos y proyectos deportivos que han sabido reconstruirse para volver a competir entre los mejores del panorama nacional. Con aficiones entregadas, estructuras consolidadas y una enorme ilusión, Zarautz, Antequera y Zamora ya preparan su regreso a una División de Honor Plata que la próxima temporada contará con tres nuevos aspirantes dispuestos a seguir creciendo.

El balonmano español celebra así un fin de semana marcado por la emoción, los pabellones llenos y el éxito de tres entidades que vuelven a situarse en el escaparate nacional tras completar un ascenso merecido e inolvidable.', 'Redacción SMC', '/news/legacy/16465.webp', '2026-05-11T12:50:12+00', '2026-05-11T12:50:12+00'),
  ('684fd0e0-1648-541e-a023-9457cb3d4716', 'published', 'results', 'ES', null, 'es', 'André de Moura hace historia: máximo goleador nacional con 321 tantos', 'El jugador gallego André de Moura se ha proclamado máximo goleador nacional de la Primera Nacional masculina tras firmar una temporada descomunal con 321 goles, liderando con autoridad el ranking anotador.', 'La temporada 2025/26 de la Primera Nacional masculina ya tiene a su gran artillero. André de Moura ha cerrado el curso con unos números extraordinarios que le convierten en el máximo goleador nacional de la categoría.

El jugador gallego ha alcanzado la impresionante cifra de 321 goles, lo que supone una media de 10,7 tantos por partido, un registro al alcance de muy pocos y que refleja su impacto constante jornada tras jornada.

Su dominio en la clasificación de goleadores ha sido absoluto, aventajando en 60 goles al segundo clasificado, Pau Galisteo, del Club Handbol Palautordera – Salicru, que ha finalizado con 261 tantos en el Grupo D.

Además, De Moura no solo lidera la tabla esta temporada, sino que también ha inscrito su nombre en la historia reciente de la competición. Con sus 321 goles, supera el anterior registro de 310 tantos establecido por Adrián Menduíña, quien firmó esa marca en la temporada 2015/16.

Un hito que confirma a André de Moura como uno de los grandes referentes ofensivos de la categoría y cuya capacidad anotadora ha sido determinante a lo largo de toda la temporada.

📸 Nexus_7s', 'Redacción SMC', '/news/legacy/16456.webp', '2026-05-05T12:00:57+00', '2026-05-05T12:00:57+00'),
  ('8b2d4dc0-7512-5e10-b27b-0bfc34f02e47', 'published', 'results', 'ES', 'Liga ASOBAL', 'es', 'El BM Proin Sevilla hace historia y asciende por primera vez a la Liga Asobal', 'El conjunto sevillano se proclama campeón de la División de Honor Plata y logra un ascenso histórico a la máxima categoría del balonmano español, convirtiéndose en el primer equipo de la ciudad en alcanzar la élite nacional.', 'El balonmano sevillano vive un momento histórico. El BM Proin Sevilla ha conseguido el ascenso a la Liga Asobal tras proclamarse campeón de la División de Honor Plata Masculina a falta de una jornada para el final del campeonato. Un logro sin precedentes que sitúa al club como el primer representante de Sevilla en la máxima categoría del balonmano español.

El ascenso se certificó con una sólida victoria por 29-21 frente al BM Alcobendas, colista y ya descendido, en un encuentro disputado en el pabellón de Amate. El recinto registró un lleno absoluto con cerca de 2.000 aficionados que acompañaron al equipo en una jornada marcada por la emoción, la celebración y el orgullo colectivo.

El equipo dirigido por el técnico cordobés Víctor Montesinos afrontaba la penúltima jornada con una ventaja de cuatro puntos sobre sus inmediatos perseguidores, Fertiberia Puerto Sagunto y San Pablo Burgos. Aunque un empate era suficiente para asegurar el ascenso, el conjunto sevillano no especuló y firmó una victoria contundente que confirmó su dominio en la categoría.

Este éxito culmina una trayectoria ascendente ejemplar. Hace tan solo seis temporadas, el BM Proin Sevilla competía en Segunda Nacional, la cuarta categoría del balonmano español. Desde entonces, el crecimiento del club ha sido constante, tanto en lo deportivo como en lo estructural, hasta alcanzar ahora la cima del balonmano nacional.

Con este ascenso, el BM Proin Sevilla no solo entra en la historia del deporte sevillano, sino que abre una nueva etapa para el balonmano en la ciudad, que por primera vez contará con un equipo en la élite.', 'Redacción SMC', '/news/legacy/16453.webp', '2026-05-04T19:31:16+00', '2026-05-04T19:31:16+00'),
  ('951daf12-efac-5694-8441-1538ba4bf6d2', 'published', 'results', 'ES', 'División de Honor Plata Femenina', 'es', 'Los cruces de la fase final de la División de Honor Plata Femenina ya están definidos', 'De las cuatro eliminatorias saldrán los dos equipos que lograrán el ascenso a la División de Honor Oro femenina', 'Este lunes 27 de abril de 2026 se ha celebrado en la sede de la Real Federación Española de Balonmano el sorteo correspondiente a la fase final de la División de Honor Plata Femenina, una cita decisiva en la que ocho equipos pelearán por dar el salto de categoría.

El sorteo ha emparejado a los primeros y segundos clasificados de los cuatro grupos de la liga regular, configurando dos grupos de ascenso que se disputarán en formato de liguilla. Los equipos participantes son Healthy Poke BM. Leganés, Lauko Ermuko Errotabarri, BM Marni Rosval, UCAM BM Murcia, Helvetia Seaplast Cañiza, Replasa Beti-Onak, H. Onda y Helvetia Montequinto.

Los grupos de ascenso han quedado conformados de la siguiente forma:

Grupo I

• BM Marni Rosval

• Lauko Ermuko Errotabarri

• Helvetia Seaplast Cañiza

• Helvetia Montequinto

Grupo II

• Healthy Poke BM. Leganés

• Replasa Beti-Onak

• Handbol Onda

• UCAM BM Murcia

El sistema de competición será claro: el primer clasificado de cada grupo conseguirá el ascenso directo a la División de Honor Oro Femenina.

La fase final se disputará del 8 al 10 de mayo, con el Grupo I en A Cañiza (Pontevedra) y el Grupo II en Leganés (Madrid), en tres jornadas que decidirán los dos ascensos de la categoría.', 'Redacción SMC', '/news/legacy/16447.webp', '2026-04-28T11:30:29+00', '2026-04-28T11:30:29+00'),
  ('2d507f4a-19a0-543a-9de4-1efd3d0f6759', 'published', 'results', 'ES', 'División de Honor Plata', 'es', 'Definidos los grupos de la Fase de Ascenso a División de Honor Plata Masculina', 'La Real Federación Española de Balonmano ha celebrado este lunes el sorteo de la fase final de Primera Nacional masculina, configurando los tres grupos en los que 12 equipos lucharán por el ascenso a División de Honor Plata del 8 al 10 de mayo.', 'La cuenta atrás para la Fase de Ascenso a División de Honor Plata Masculina ya está en marcha. Este lunes 27 de abril de 2026, la Real Federación Española de Balonmano ha acogido el sorteo que ha definido los enfrentamientos de la fase final de la Primera Nacional masculina.

Un total de 12 equipos, correspondientes a los primeros y segundos clasificados de los seis grupos de la liga regular, buscarán el salto de categoría en un intenso fin de semana de competición. Los conjuntos clasificados han sido Valinox Novás, BM Caja Rural de Zamora, Amenabar Zarautz ZKE, KH-7 BM Granollers, Handbol Sant Joan, BM Dólmenes Antequera, BM Ingenio, Bathco BM Torrelavega, BM Romo Broker Kirol, Mubak BM La Roca, BM Elda CEE y BM Cantera Sur.

Tras el sorteo, los grupos de la fase de ascenso han quedado configurados de la siguiente manera:

Grupo I (O Rosal – Pontevedra)

• BM Romo Broker Kirol

• BM Caja Rural de Zamora

• Valinox Novás

• BM Cantera Sur

Grupo II (Elda)

• KH-7 BM Granollers

• BM Dólmenes Antequera

• Bathco BM Torrelavega

• BM Elda CEE

Grupo III (Las Palmas)

• Amenabar Zarautz ZKE

• BM Ingenio

• Mubak BM La Roca

• Handbol Sant Joan

El formato de competición establece que los tres campeones de grupo lograrán el ascenso directo a División de Honor Plata. Además, el mejor segundo clasificado disputará un play-off adicional por el ascenso, cuyo vencedor también podría lograr plaza en la categoría superior.

La fase final se disputará íntegramente del 8 al 10 de mayo, en tres sedes: O Rosal (Pontevedra) acogerá el Grupo I, Elda será escenario del Grupo II y Las Palmas albergará el Grupo III.

Tres billetes directos y una última oportunidad en juego para culminar una temporada de máxima exigencia en la Primera Nacional masculina.', 'Redacción SMC', '/news/legacy/16444.webp', '2026-04-28T11:19:23+00', '2026-04-28T11:19:23+00'),
  ('26228b17-ec32-5462-aa63-c160c8e2053f', 'published', 'results', 'ES', 'División de Honor Plata', 'es', 'Definidos los 12 equipos que lucharán por el ascenso a División de Honor Plata', 'La Primera Nacional masculina ya conoce a los 12 equipos clasificados para disputar la Fase de Ascenso a División de Honor Plata. Este lunes, a las 17:00 horas, se celebrará el sorteo que determinará las sedes y los grupos de la fase final, que se jugará del 8 al 10 de mayo.', 'Finalizada la liga regular en la Primera Nacional masculina, ya han quedado definidos los doce equipos que pelearán por dar el salto a División de Honor Plata en una de las citas más esperadas de la temporada.

Los seis campeones de grupo que acceden a esta fase son Valinox Novás, Balonmano Zamora, Amenabar Zarautz, BM Granollers B, Handbol Sant Joan y BM Dólmenes Antequera. Junto a ellos, también estarán presentes los seis segundos clasificados: Balonmano Ingenio, BM Torrelavega B, Romo Broker Kirol, BM La Roca, CBM Elda CEE y Balonmano Cantera Sur.

El siguiente paso será el sorteo que tendrá lugar hoy lunes a las 17:00 horas en la sede de la Real Federación Española de Balonmano. En él se definirán las tres sedes que albergarán la fase final, así como la composición de los grupos.

La Fase de Ascenso se disputará en formato de concentración durante el fin de semana del 8, 9 y 10 de mayo. Tres grupos de cuatro equipos competirán por las plazas que dan acceso a División de Honor Plata, en un desenlace que promete máxima igualdad y emoción hasta el último partido.

📸 Javier Bárcena', 'Redacción SMC', '/news/legacy/16440.webp', '2026-04-27T11:01:39+00', '2026-04-27T11:01:39+00'),
  ('a09c375a-753c-5f31-905f-cfc3af18d7cc', 'published', 'results', 'ES', 'Copa del Rey', 'es', 'Última eliminatoria de la Copa del Rey: todo en juego por un billete a la fase final', 'La tercera y definitiva eliminatoria de la Copa del Rey de balonmano se disputa este 22 de abril con seis duelos a partido único que decidirán los equipos clasificados para la fase final. Entre ellos, dos conjuntos de categoría inferior, Anaitasuna y Barça Atlètic, buscarán dar la sorpresa ante rivales de ASOBAL.', 'La Copa del Rey afronta su momento decisivo con la disputa de la tercera eliminatoria, una ronda única que definirá a los equipos que estarán presentes en la fase final del torneo. Seis enfrentamientos directos, todos ellos programados para este miércoles 22 de abril, marcarán el destino de clubes que llegan con la ilusión intacta y sin margen de error.

Los partidos de esta eliminatoria son los siguientes:

• 20:00 | Barça Atlètic – Recoletas Atlético Valladolid

• 20:30 | REBI Balonmano Cuenca – DICORPBAL Logroño La Rioja

• 20:00 | Viveros Herol BM Nava – ABANCA Ademar León

• 20:00 | Anaitasuna – Bathco BM Torrelavega

• 20:00 | Bada Huesca – Fraikin BM Granollers

• 20:30 | Ángel Ximénez Puente Genil – Irunek Bidasoa Irún

Uno de los focos de atención estará en el duelo entre Barça Atlètic y Recoletas Atlético Valladolid. El filial azulgrana, uno de los dos equipos de categoría inferior aún en liza, intentará aprovechar el factor cancha para sorprender a un conjunto vallisoletano con experiencia en la élite.

El otro representante fuera de ASOBAL, Anaitasuna, también tendrá un reto mayúsculo frente a Bathco BM Torrelavega. El conjunto navarro buscará hacerse fuerte en su pabellón y continuar con su meritoria trayectoria en la competición.

Además, la jornada presenta enfrentamientos de alto nivel entre equipos consolidados de la máxima categoría. REBI Balonmano Cuenca se medirá a DICORPBAL Logroño La Rioja en un duelo siempre competido, mientras que Viveros Herol BM Nava recibirá a ABANCA Ademar León en otro cruce de gran exigencia.

Completan la eliminatoria el choque entre Bada Huesca y Fraikin BM Granollers, así como el enfrentamiento entre Ángel Ximénez Puente Genil e Irunek Bidasoa Irún, dos partidos que prometen igualdad y emoción hasta el final.

Con todos los encuentros a partido único, cualquier detalle puede resultar decisivo. La Copa del Rey vuelve a demostrar su carácter imprevisible, donde los favoritos deberán confirmar su condición y los aspirantes, como Anaitasuna y Barça Atlètic, tratarán de escribir una página memorable en su historia.', 'Redacción SMC', '/news/legacy/16435.webp', '2026-04-22T08:20:08+00', '2026-04-22T08:20:08+00'),
  ('66e54d3f-2bbc-5d97-8940-113866dd2c50', 'published', 'results', 'ES', 'División de Honor Plata', 'es', 'La División de Honor Plata Masculina entra en máxima tensión: empate en Sevilla y victoria de Puerto Sagunto igualan la lucha por el liderato', 'La División de Honor Plata Masculina vive su momento más crítico de la temporada tras una jornada que ha igualado por completo la lucha por el liderato. El empate en Sevilla y la victoria de Puerto Sagunto dejan a los aspirantes separados por mínimos detalles a falta de solo cuatro jornadas.', 'La recta final de la temporada en la División de Honor Plata Masculina no puede estar más igualada. La última jornada ha comprimido al máximo la parte alta de la clasificación tras el empate entre Cajasol Sevilla Balonmano Proin y Attica 21 Hotels OAR Coruña (29-29), combinado con la importante victoria de Fertiberia Puerto Sagunto ante TRASMAPI GOBYCAR CITUBO H.C. EIVISSA (29-24), lo que deja un escenario de máxima emoción en la lucha por el primer puesto.

Un empate que deja todo abierto en Sevilla

El duelo disputado entre sevillanos y coruñeses terminó en tablas (29-29) en un encuentro de alta intensidad, propio de dos equipos llamados a pelear por objetivos ambiciosos en este tramo decisivo de la competición. Tanto el conjunto andaluz como el gallego se alternaron el dominio del marcador en un choque equilibrado, que se resolvió sin vencedor pero con consecuencias directas en la clasificación.

El reparto de puntos mantiene a ambos conjuntos en la zona alta, pero con la sensación de haber dejado escapar una oportunidad clave en la pelea por el liderato.

Puerto Sagunto no falla y aprieta la cabeza

Por su parte, el conjunto valenciano del Fertiberia Puerto Sagunto cumplió con su papel y sumó una victoria de peso (29-24) ante el conjunto ibicenco del TRASMAPI GOBYCAR CITUBO H.C. EIVISSA, en un partido que dominaron con solvencia en los momentos decisivos.

El triunfo permite a los de Sagunto igualar en la clasificación a los líderes, aprovechando el tropiezo en forma de empate del duelo directo entre Sevilla y OAR Coruña.

Empate a 41 puntos y cuatro jornadas para decidirlo todo

Con estos resultados, la clasificación en lo más alto queda completamente comprimida: ambos primeros clasificados se sitúan ahora con 41 puntos, cuando únicamente restan cuatro jornadas para la conclusión de la fase regular.

La igualdad es absoluta y el margen de error se reduce al mínimo en una lucha por el liderato que promete emoción hasta el final. Cada jornada será decisiva en un desenlace que se presenta abierto, intenso y marcado por la presión de no fallar en el tramo más determinante del campeonato.

La División de Honor Plata Masculina entra así en su fase más vibrante, con todo por decidir y con el liderato en juego hasta el último balón.

📸 Pepa Conesa', 'Redacción SMC', '/news/legacy/16431.webp', '2026-04-14T17:57:30+00', '2026-04-14T17:57:30+00'),
  ('f5834ca1-1e7a-5392-8676-a2b17603b6a9', 'published', 'results', 'ES', 'Primera Nacional', 'es', 'La Primera Nacional masculina entra en su fase decisiva: emoción en varios frentes a falta de dos jornadas', 'A falta de dos jornadas para el final de la Primera Nacional masculina, la competición entra en su momento más decisivo con varios grupos aún por resolver tanto el título como las plazas de acceso a la fase de ascenso.', 'La Primera Nacional masculina afronta sus dos últimas jornadas con mucho todavía por decidir en varios grupos, aunque otros ya tienen definidos a sus protagonistas principales.

En el Grupo A, con el Valinox Novás campeón desde hace semanas, toda la atención se centra en la lucha por la segunda plaza. El empate del Balonmano Lanzarote Ciudad de Arrecife ha abierto la puerta a que Balonmano Ingenio asalte esa posición, dependiendo ahora de sí mismo para lograr el billete a la fase de ascenso.

En el Grupo B, todo está resuelto en la zona alta, con Caja Rural de Zamora y Bathco Balonmano Torrelavega con su presencia asegurada en la fase decisiva.

Situación similar en el Grupo C, donde AMENABAR ZARAUTZ Z.K.E. y Club Balonmano Romo Broker Kirol ya tienen hecho el trabajo y estarán en la pelea por el ascenso.

Más igualdad encontramos en el Grupo D, donde KH-7 BM. Granollers se ha proclamado campeón, pero la segunda plaza se decidirá en las dos últimas jornadas. Mubak BM La Roca, actualmente segundo, mantiene una mínima ventaja de un punto sobre Club Handbol Bordils.

En el Grupo E, la lucha es total por el liderato. Handbol Sant Joan y BM Elda CEE están empatados en lo más alto, por lo que el título de grupo se resolverá en este tramo final.

Por último, en el Grupo F, máxima igualdad entre Dólmenes Antequera y Club Balonmano Cantera Sur, que comparten liderato y se jugarán el campeonato en las dos jornadas restantes.

Con este panorama, la categoría presenta tres escenarios claros: dos grupos donde se decidirá el título, otros dos en los que está en juego la segunda plaza de acceso a la fase de ascenso, y dos más donde todo ya está definido. Un final de temporada vibrante para una Primera Nacional que promete emoción hasta el último minuto.', 'Redacción SMC', '/news/legacy/16428.webp', '2026-04-13T14:59:29+00', '2026-04-13T14:59:29+00'),
  ('580da63d-2935-58f8-9002-e6934c0931e5', 'published', 'other', 'ES', 'Entrevista', 'es', 'AGUSTIN LABARTETE: SU LLEGADA A ESPAÑA Y SU FICHAJE POR BALONMANO CANTERA SUR GRACIAS A SMC', 'Agustín Labartete, jugador argentino de balonmano, ha fichado por el Balonmano Cantera Sur, equipo de la Primera Nacional Grupo F que pelea por el ascenso a la División de Honor Plata Masculina. Su llegada a España y el papel de Sports Manager Connect reflejan cómo los jugadores internacionales pueden encontrar oportunidades reales para desarrollar su carrera deportiva en el balonmano español.', 'En este vídeo conocemos la historia de Agustín Labartete, jugador argentino que ha dado un paso clave en su carrera tras cerrar su fichaje por el Balonmano Cantera Sur, equipo que compite en la Primera Nacional Grupo F y que está a las puertas de disputar la fase de ascenso a la División de Honor Plata Masculina.

A lo largo de la entrevista, Agustín nos cuenta su llegada a España, los desafíos de abrirse camino en un nuevo país y cómo descubrió Sports Manager Connect como una herramienta clave para generar oportunidades reales dentro del balonmano. Una historia de esfuerzo, adaptación y ambición que refleja el objetivo de nuestra plataforma: conectar talento con oportunidades.

🎯 Un testimonio real de cómo dar el siguiente paso en tu carrera deportiva.', 'Redacción SMC', '/news/legacy/16395.webp', '2026-03-28T11:22:36+00', '2026-03-28T11:22:36+00'),
  ('03adacfe-8c5a-5965-b6ee-fc6b5a7a2b71', 'published', 'results', 'ES', 'Primera Nacional', 'es', 'Valinox Novás se corona campeón del grupo A de la Primera Nacional con cuatro jornadas de antelación', 'El Valinox Novás ha asegurado el título del grupo A de la Primera Nacional de balonmano masculino tras su victoria por 34-14 frente al Ingenio canario. Con cuatro jornadas aún por disputarse, el equipo firma un récord impecable y se prepara para la fase de ascenso a la División de Honor Plata.', 'El Valinox Novás ha completado una temporada histórica, proclamándose campeón del grupo A de la Primera Nacional con cuatro partidos aún por jugar. La contundente victoria frente al Ingenio canario (34-14) suma su vigésima sexta victoria consecutiva, consolidando al equipo como líder indiscutible de la competición.

El entrenador del equipo, Guillermo Artime, destacó la magnitud de la hazaña: “Hemos hecho fácil algo que es muy difícil”, comentó. Artime, que llegó al club el pasado verano, remarca que la verdadera meta es devolver al Novás a la División de Honor Plata, un objetivo que persiguen con determinación y que considera más importante que lograr una temporada perfecta.

El técnico asturiano también subrayó la importancia de aprender de las derrotas: “Esa sensación amarga que deja la derrota es la que nos hace trabajar para no volver a sentirla”, reflexionó, destacando la filosofía de preparación y resiliencia que ha guiado al equipo durante toda la campaña.

Con la fase de ascenso a la vista, que se celebrará a principios de mayo, Valinox Novás se enfrentará a nuevos rivales. Artime mantiene los pies en el suelo: “Es muy difícil comparar. Estamos sacando datos, pero no sabes el valor de los equipos hasta que te enfrentas a ellos. Vamos a luchar para que el club vuelva al lugar del que nunca debió salir. Es un reto muy bonito”.

Oportunidades para el sector deportivo: El éxito del Valinox Novás no solo refleja la calidad de su plantilla y cuerpo técnico, sino también la importancia de estructuras sólidas y planificación estratégica en la Primera Nacional. Equipos como este atraen atención de agentes, scouts y profesionales del balonmano, generando oportunidades de desarrollo, visibilidad y crecimiento dentro del sector.', 'Redacción SMC', '/news/legacy/16155.webp', '2026-03-27T12:08:32+00', '2026-03-27T12:08:32+00'),
  ('3c16c4cd-fa39-5f8a-adeb-574525c73e06', 'published', 'transfers', 'ES', 'División de Honor Plata', 'es', 'Agustín Labartete refuerza al Balonmano Cantera Sur en su camino hacia División de Honor Plata', 'El argentino Agustín Labartete se incorpora al Balonmano Cantera Sur, segundo clasificado del grupo F de la Primera Nacional, en plena lucha por la fase de ascenso a la División de Honor Plata. El fichaje, gestado a través de Sports Manager Connect, demuestra cómo la plataforma conecta talento y oportunidades en el deporte.', 'El jugador argentino Agustín Labartete ha confirmado su fichaje por Balonmano Cantera Sur, segundo clasificado del grupo F de la Primera Nacional, tras disputar la temporada en el Lirón Teucro 80 Aniversario. Este movimiento llega en un momento clave, ya que el equipo andaluz está a punto de certificar su participación en la fase de ascenso a la División de Honor Plata masculina.

Labartete, conocido por su solidez defensiva y capacidad de liderazgo en la pista, se mostró entusiasmado con la oportunidad: “Es una oportunidad muy linda y no lo dudé dos veces”, comentó el jugador, destacando la motivación que supone unirse a un proyecto ambicioso y consolidado en la parte alta de la tabla.

El fichaje se gestó gracias a Sports Manager Connect, la plataforma que conecta talento y oportunidades en el deporte. Esta transacción demuestra el éxito de la plataforma para facilitar encuentros entre jugadores y clubes que buscan reforzarse estratégicamente.

Además, la incorporación de Labartete se ve reforzada por la presencia de Pablo Garrido y Alejandro Navarro, ex compañeros con los que compartirá vestuario, lo que facilitará su adaptación y cohesión con el equipo.

Desde una perspectiva de mercado, el movimiento refleja una tendencia creciente en la Primera Nacional: clubes en ascenso que buscan reforzarse con jugadores con experiencia internacional y vínculos previos para asegurar adaptaciones rápidas y competitividad inmediata. Este tipo de fichajes también potencia la visibilidad del club, facilita el scouting y genera oportunidades profesionales en toda la liga.

Oportunidades para el sector: La llegada de Labartete no solo refuerza a Cantera Sur en lo deportivo, sino que también resalta cómo plataformas como Sports Manager Connect impulsan la profesionalización del balonmano, conectando talento con oportunidades reales y generando un ecosistema de crecimiento para jugadores, agentes y clubes.', 'Redacción SMC', '/news/legacy/16107.webp', '2026-03-25T12:34:39+00', '2026-03-25T12:34:39+00'),
  ('d2ec93f1-20de-55a1-8b32-77b4a524949c', 'published', 'results', 'ES', 'Primera Nacional', 'es', 'Primera Nacional Grupo F: la jornada 23 aprieta el liderato y consolida la batalla por el ‘play-off’', 'Dólmenes Antequera mantiene el mando tras imponerse en un duelo directo, mientras Club Balonmano Cantera Sur sigue a un punto y Fundación Kutxabank CBM no pierde comba. La zona alta se comprime y la pelea por evitar el descenso continúa al rojo vivo tras una jornada 23 con marcadores ajustados y movimientos significativos.', 'La vigésimo tercera jornada de la Primera Nacional Masculina – Grupo F confirmó que el tramo decisivo de la temporada se jugará al límite. El triunfo de Dólmenes Antequera en uno de los partidos más exigentes del fin de semana le permite conservar el liderato con 39 puntos, aunque la presión de Club Balonmano Cantera Sur, que también sumó, mantiene la distancia en apenas un punto. Por detrás, Fundación Kutxabank CBM y ARS Naranjas de Palma del Río siguen firmes en la pugna por las posiciones de privilegio.

Un líder sólido en el momento clave

Dólmenes Antequera respondió con solvencia en su compromiso ante Cajasol Sevilla BM Proin, superando un encuentro de máxima exigencia que refuerza su candidatura al primer puesto. El conjunto malagueño alcanza los 39 puntos tras 23 jornadas, con un balance de 19 victorias, y confirma su regularidad en el tramo más delicado del campeonato.

Muy cerca continúa Club Balonmano Cantera Sur, que sacó adelante su compromiso frente a Dypre BM Ciudad de Algeciras. El segundo clasificado suma ya 38 puntos y mantiene un ritmo competitivo que le permite seguir dependiendo de sí mismo en la pelea por el liderato. La diferencia entre ambos es mínima y cualquier tropiezo puede alterar el orden en la tabla.

Fundación Kutxabank CBM, tercero con 34 puntos, protagonizó uno de los encuentros más ajustados del fin de semana al imponerse por la mínima a Limobel BM Pozuelo de Cva. La igualdad del marcador refleja la dificultad de un triunfo que mantiene al conjunto vasco plenamente implicado en la lucha por las posiciones de ‘play-off’.

Palma del Río y Bolaños no ceden

ARS Naranjas de Palma del Río continúa consolidado en la cuarta posición tras su victoria ante Helvetia Montequinto. El equipo cordobés alcanza los 33 puntos y mantiene una dinámica positiva que le permite mirar hacia arriba.

También suma 33 puntos BM Bolaños, que se impuso con autoridad a Silbon Cordoplas La Salle. La quinta plaza sigue abierta y el margen entre los aspirantes es estrecho, lo que anticipa un cierre de temporada de alta intensidad.

Por su parte, Pan Moguer dio un paso importante al vencer a domicilio a BM Alarcos Ciudad Real, alcanzando los 28 puntos y asentándose en la zona media alta de la clasificación.

Movimientos en la zona intermedia

La jornada también dejó ajustes en la franja media. Aural Centros Auditivos BM Málaga logró una victoria de valor ante BM Herencia Ararat, lo que le permite situarse con 23 puntos y ampliar margen respecto a la zona baja.

Melilla Ciudad del Deporte Balonmano Virgen de la Victoria sumó igualmente un triunfo relevante frente a One Eden Colegio San Francisco de Asís Mijas y alcanza los 22 puntos, reforzando su posición en un grupo donde las diferencias siguen siendo reducidas entre varios equipos.

En contraste, Limobel BM Pozuelo de Cva y Silbon Cordoplas La Salle continúan alternando resultados, mientras Helvetia Montequinto y Cajasol Sevilla BM Proin no lograron puntuar en esta jornada, lo que complica su progresión en la tabla.

La lucha por la permanencia, sin tregua

En la parte baja, BM Alarcos Ciudad Real se mantiene con 7 puntos tras una nueva derrota, mientras que BM Herencia Ararat continúa cerrando la clasificación. Cada jornada adquiere carácter decisivo para los equipos implicados en la permanencia, especialmente con un calendario que no concede margen de error.

Las diferencias en la zona baja no son definitivas, pero la dinámica reciente empieza a marcar tendencias. La capacidad de competir en los partidos directos será determinante en las próximas semanas.

Contexto competitivo y próxima jornada

Con 23 jornadas disputadas, el Grupo F presenta un escenario de máxima igualdad en la zona alta. Entre el líder y el quinto clasificado apenas hay seis puntos, lo que mantiene abierta tanto la pelea por el ascenso como la lucha por consolidar posiciones de privilegio.

La jornada 24, prevista para el 8 de marzo, ofrecerá nuevos enfrentamientos determinantes. Dólmenes Antequera visitará la pista de Silbon Cordoplas La Salle en un compromiso exigente, mientras Club Balonmano Cantera Sur rendirá visita a BM Alarcos Ciudad Real. Fundación Kutxabank CBM afrontará su duelo ante One Eden Colegio San Francisco de Asís Mijas y ARS Naranjas de Palma del Río recibirá a Melilla Ciudad del Deporte Balonmano Virgen de la Victoria.

Además, destaca el cruce entre Aural Centros Auditivos BM Málaga y BM Bolaños, un partido con implicaciones directas en la zona media-alta.

El Grupo F entra en su fase decisiva con todo por definir. La regularidad y la gestión de la presión marcarán la diferencia en un campeonato que mantiene la emoción jornada tras jornada.

📸 Balonmano Melilla', 'Redacción SMC', '/news/legacy/15982.webp', '2026-03-03T13:30:50+00', '2026-03-03T13:30:50+00'),
  ('f90e9090-fc4c-5ec7-a3c3-8ee59dea5d25', 'published', 'results', 'ES', 'División de Honor Plata', 'es', 'Jornada 20 en la División de Honor Plata Masculina: el líder se consolida y la pelea por el ascenso se aprieta', 'La División de Honor Plata Masculina continúa avanzando hacia su tramo decisivo y la jornada 20 volvió a evidenciar la enorme igualdad de la categoría. Con partidos resueltos por detalles y marcadores ajustados, la clasificación se mantiene comprimida, especialmente en la zona media, mientras el liderato empieza a marcar diferencias.', 'Resultados de la jornada 20

La fecha dejó encuentros de alta intensidad y un aplazamiento destacado:

Blendio Sinfín Santander Ciudad 31 – Barça Atlètic 29

BM Servigroup Benidorm 29 – Trasmapi Gobycar Citubo H.C. Eivissa 38

Attica 21 Hotels OAR Coruña 30 – C.B. Soria 29

Cajasol Sevilla BM. Proin 31 – Trops Málaga 21

BM Contazara Zaragoza 21 – Confía Base Oviedo 25

Club Balonmano Alcobendas 30 – UBU San Pablo Burgos 2031 29

Anaitasuna 30 – Club Cisne Colegio Los Sauces 25

Fertiberia Puerto Sagunto – Fundación Agustinos Alicante (aplazado)

Entre los resultados más significativos, el líder volvió a mostrarse sólido, mientras que varios equipos de la zona alta firmaron victorias de gran valor en partidos muy igualados.

Cajasol Sevilla mantiene el pulso en lo más alto

Tras veinte jornadas disputadas, Cajasol Sevilla BM. Proin se mantiene al frente de la clasificación con 34 puntos, consolidando su candidatura al ascenso directo. El conjunto andaluz continúa mostrando regularidad y equilibrio en ambas áreas, factores determinantes en una competición tan exigente.

Por detrás, Fertiberia Puerto Sagunto (30 puntos) y Fundación Agustinos Alicante (28 puntos) siguen al acecho, aunque el aplazamiento del duelo entre ambos mantiene abierta la pelea inmediata por la segunda posición.

La cuarta y quinta plaza la comparten Attica 21 Hotels OAR Coruña y UBU San Pablo Burgos 2031, ambos con 26 puntos, confirmando una lucha intensa por los puestos de privilegio.

En la zona media, la igualdad es máxima: Anaitasuna (23 puntos) y el trío formado por Trasmapi Gobycar Citubo H.C. Eivissa, BM Servigroup Benidorm y Blendio Sinfín Santander Ciudad (22 puntos) mantienen intactas sus aspiraciones, en una franja donde cada jornada puede alterar el orden clasificatorio.

La lucha ofensiva también tiene protagonistas

En el apartado individual, la tabla de goleadores sigue reflejando la importancia del rendimiento ofensivo en una liga de ritmo alto y marcadores elevados. Varios jugadores superan ya ampliamente el centenar de tantos y sostienen buena parte de la producción anotadora de sus respectivos equipos, siendo piezas clave en el desenlace de partidos ajustados.

Un tramo final que promete máxima tensión

Con la temporada entrando en su fase determinante, la División de Honor Plata mantiene intacto su atractivo competitivo. La pelea por el ascenso directo, las posiciones de playoff y la permanencia siguen abiertas, con diferencias mínimas que obligan a todos los equipos a mantener el nivel en cada jornada.

La jornada 20 refuerza la sensación de que el desenlace se decidirá por detalles, en una categoría que continúa ofreciendo igualdad, intensidad y emoción semana tras semana.', 'Redacción SMC', '/news/legacy/15975.webp', '2026-02-16T11:50:02+00', '2026-02-16T11:50:02+00'),
  ('2cd716be-c725-51c1-8c78-71d67d974c47', 'published', 'results', 'ES', 'Primera Nacional', 'es', 'BM Caja Rural de Zamora mantiene el liderato tras la Jornada 19 de la Primera Nacional Masculina – Grupo B', 'La Jornada 19 de la Primera División Nacional Masculina – Grupo B dejó resultados decisivos en la lucha por el liderato y la permanencia, con BM Caja Rural de Zamora consolidándose en lo más alto de la clasificación tras un ajustado triunfo a domicilio, mientras Bathco BM Torrelavega y Segura e Hijos BM Sanse continúan presionando en la zona noble de la tabla.', 'La Jornada 19 del Grupo B dejó resultados clave tanto en la pelea por el liderato como en la lucha por la permanencia, en un fin de semana marcado por la regularidad de los equipos punteros y movimientos importantes en la zona media y baja de la tabla.

Resultados de la jornada

Real Grupo de Cultura Covadonga 31 – 32 BM Caja Rural de Zamora

SAFA – Madrid 36 – 28 Universidad de León Ademar

SDC Astander Astillero 41 – 28 Caja Viva Balonmano Camargo

Clinisord Maravillas 27 – 35 Congesa XXI Ciudad de Salamanca

Grupo Egido BM Pinto 31 – 26 Lafuente Pereda Ciudad de Santander

Segura e Hijos BM Sanse 32 – 27 Recoletas Arroyo Cabero Edificaciones

Bathco BM. Torrelavega 32 – 26 Royal Premium Gijón

Horizonte Atlética 29 – 17 Auto-Center Principado

Análisis de la jornada

BM Caja Rural de Zamora continúa firme en lo más alto tras imponerse por la mínima en una de las salidas más exigentes del campeonato, manteniendo su condición de líder destacado. Bathco BM Torrelavega y Segura e Hijos BM Sanse no fallaron en casa y se mantienen en la persecución directa, consolidando el trío que marca el ritmo de la competición.

En la zona media, victorias de peso para Congesa XXI Ciudad de Salamanca y Grupo Egido BM Pinto, que toman aire en la clasificación, mientras que Horizonte Atlética firmó uno de los resultados más contundentes de la jornada ante Auto-Center Principado, reforzando su solidez como local.

En la parte baja, la goleada de SDC Astander Astillero ante Camargo supuso un balón de oxígeno, mientras que Clinisord Maravillas sigue sin encontrar continuidad de resultados.

Clasificación tras la Jornada 19 (primeros puestos)

BM Caja Rural de Zamora – 35 pts

Bathco BM Torrelavega – 29 pts

Segura e Hijos BM Sanse – 29 pts

Real Grupo de Cultura Covadonga – 22 pts

Recoletas Arroyo Cabero Edificaciones – 21 pts

Goleadores destacados

La lucha por el liderato ofensivo sigue muy abierta, con Sergio Rubio San Emeterio (Lafuente Pereda Ciudad de Santander) al frente con 136 goles, seguido muy de cerca por Hugo Suárez Fernández (Royal Premium Gijón) y Sergio Nicolás de la Cruz (Congesa XXI Ciudad de Salamanca).

Próxima jornada – Jornada 20

La competición no da tregua y la Jornada 20 traerá enfrentamientos de alto voltaje, destacando el duelo entre Universidad de León Ademar y BM Caja Rural de Zamora, así como el choque entre Royal Premium Gijón y Segura e Hijos BM Sanse, claves para definir tanto la lucha por el ascenso como la zona baja.

El Grupo B entra en su tramo decisivo con todo por decidir y cada punto adquiriendo un valor determinante.', 'Redacción SMC', '/news/legacy/15971.webp', '2026-02-04T13:43:56+00', '2026-02-04T13:43:56+00'),
  ('786e6c91-cde8-5c22-9147-104229b039f0', 'published', 'national_teams', 'ES', null, 'es', 'España se juega hoy una plaza clave de cara al próximo Mundial', 'La Selección Española de Balonmano se juega hoy ante Portugal una jornada decisiva en la Main Round del Europeo, con la posibilidad de ser tercera de grupo y acceder al cruce por el 5º puesto, que otorga clasificación directa para el próximo Mundial.', 'La Selección Española de Balonmano afronta este miércoles la última jornada de la Main Round del Campeonato Europeo de Balonmano con un objetivo muy definido: cerrar el torneo con opciones de asegurar el billete directo al próximo Campeonato del Mundo.

España se mide hoy a Portugal en un encuentro decisivo. Una victoria española, unida a los triunfos de Dinamarcafrente a Noruega y de Alemania ante Francia, permitiría a los Hispanos finalizar terceros de grupo.

Este escenario daría acceso al cruce por el 5º puesto, un partido de máxima importancia que otorga clasificación directa para el próximo Mundial, evitando así procesos posteriores de repesca.

Conscientes de lo que hay en juego, los Hispanos encaran el duelo ante Portugal con máxima concentración y responsabilidad. El cuerpo técnico ha incidido en la necesidad de mantener la solidez defensiva, la claridad en ataque y la gestión emocional en un partido donde no hay margen de error.

La jornada de hoy puede marcar el cierre del Europeo para España con un objetivo estratégico cumplido. Un triunfo, unido a los resultados favorables en los otros encuentros del grupo, abriría la puerta a seguir compitiendo por una plaza mundialista en un torneo que no concede segundas oportunidades.', 'Redacción SMC', '/news/legacy/15966.webp', '2026-01-28T13:25:51+00', '2026-01-28T13:25:51+00'),
  ('3aaa370c-da47-511d-8d26-989c55cad110', 'published', 'other', 'ES', 'Competición europea', 'es', 'España se mide a Francia en el EHF EURO 2026', 'España juega hoy ante Francia (18:00) la tercera jornada de la Main Round del Europeo 2026. Repasamos la situación del grupo, el calendario de los Hispanos y dónde verlo en TV', 'La selección española masculina de balonmano afronta este lunes 26 de enero (18:00 h) un nuevo reto en el EHF EURO 2026 ante Francia, en la penúltima jornada de la Main Round.

Situación de España en la Main Round

Tras el inicio de la ronda principal, España llega sin puntos en un grupo de máxima exigencia, con Alemania liderando y Francia/Dinamarca en plena lucha por las posiciones de semifinales. Según la clasificación publicada tras la jornada del 24 de enero, el Grupo 1 queda encabezado por Alemania (6), seguida de Francia (4) y Dinamarca (4), con España (0).

En cuanto a resultados recientes, España cayó en un final ajustado ante Noruega (34-35) y después cedió frente a Dinamarca (31-36).

España–Francia: un clásico para competir y cerrar el torneo con ambición

El duelo ante Francia llega con el objetivo de recuperar sensaciones y competir ante una de las selecciones más potentes del campeonato. El seleccionador Jordi Ribera ya apuntó tras la derrota con Noruega que el grupo debe ser “autocrítico” y aprender a gestionar mejor los momentos decisivos, manteniendo la mentalidad competitiva mientras haya opciones matemáticas.

Próximos partidos de España

España vs Francia — Lunes 26/01 | 18:00 h

España vs Portugal — Miércoles 28/01 | 15:30 h

Dónde ver el Europeo (España)

La competición puede seguirse en Teledeporte y RTVE Play.', 'Redacción SMC', '/news/legacy/15962.webp', '2026-01-26T13:21:20+00', '2026-01-26T13:21:20+00'),
  ('5d5759fa-0c19-5fbb-8a4a-f2eb353dfc30', 'published', 'results', 'ES', null, 'es', 'Crónica Jornada 17 – Primera División Nacional Masculina Grupo A | Resultados, Clasificación y Goleadores', 'Crónica completa de la Jornada 17 de la Primera Nacional Masculina Grupo A: resultados, clasificación actualizada, máximos goleadores y previa de la próxima jornada.', 'La Jornada 17 de la Primera División Nacional Masculina – Grupo A confirmó la enorme igualdad de la categoría, con partidos muy ajustados, varios empates y una clasificación que sigue marcada por márgenes mínimos tanto en la lucha por el liderato como en la pelea por la permanencia.

Resultados Jornada 17

La jornada estuvo marcada por la emoción hasta el último minuto en la mayoría de los encuentros:

Bueu Atlético Balonmán 31 – 30 Disiclín Balonmán Lalín

Saéplast BM Cañiza 34 – 34 Balonmano Ingenio

Balonmano Reconquista de Vigo 30 – 28 Granitos Ibéricos Carballal

Automanía Luceros 29 – 29 BM Porriño

Lirón Teucro 80 Aniversario 24 – 24 BM Lanzarote Ciudad de Arrecife

Calvo Xiria 34 – 30 BM Ribeiro Rodosa Ourense Provincia Termal

BM Culleredo 32 – 29 “Sermarther” Ciudad de Tacoronte

Valinox Novás 28 – 23 Gáldar Gran Canaria

Un total de tres empates y varios triunfos por la mínima reflejan el alto nivel competitivo del grupo.

Clasificación tras la Jornada 17

Tras completarse la decimoséptima jornada, Valinox Novás se mantiene como líder destacado con 34 puntos, firmando una trayectoria impecable y una diferencia de goles que refuerza su candidatura al ascenso.

Por detrás, BM Lanzarote Ciudad de Arrecife y Balonmano Ingenio continúan en posiciones de privilegio, mientras que la zona media presenta una igualdad extrema, con varios equipos separados por apenas uno o dos puntos.

En la parte baja de la tabla, la lucha por salir de los puestos de descenso sigue completamente abierta, con margen de reacción para varios conjuntos en las próximas jornadas.

Máximos goleadores | Primera Nacional Masculina Grupo A

La clasificación de goleadores sigue encabezada con autoridad por André de Moura Álvarez, que suma 176 goles en 17 partidos, siendo el referente ofensivo del campeonato.

Top 5 goleadores tras la Jornada 17:

André de Moura Álvarez – 176 goles

Daniel Jesús Martín Sánchez – 130 goles

Allan Magno de Lima Silva – 113 goles

Diego Rodríguez Rodríguez – 112 goles

Pablo Martínez Méndez – 109 goles

Datos que evidencian el elevado ritmo ofensivo de la competición.', 'Redacción SMC', '/news/legacy/15958.webp', '2026-01-20T18:24:27+00', '2026-01-20T18:24:27+00'),
  ('cfbaa19d-fe9c-5cd6-8cda-8e676d4ea4a5', 'published', 'other', 'ES', null, 'es', '¡FELIZ NAVIDAD!', 'Un año que empezó como un sueño y que hoy es una comunidad en crecimiento, un lugar donde jugadores, entrenadores y clubs comparten camino, oportunidades y pasión por nuestro deporte. Gracias por confiar en SMC, por construir con nosotros, por creer en una plataforma hecha para vosotros. Que estas fiestas traigan luz, ilusión y nuevos', 'Un año que empezó como un sueño y que hoy es una comunidad en crecimiento, un lugar donde jugadores, entrenadores y clubs comparten camino, oportunidades y pasión por nuestro deporte.

Gracias por confiar en SMC, por construir con nosotros, por creer en una plataforma hecha para vosotros.

Que estas fiestas traigan luz, ilusión y nuevos comienzos.

Y que 2026 nos encuentre avanzando, creciendo y celebrando más logros juntos.

Feliz Navidad y próspero Año Nuevo de parte de todo el equipo de Sports Manager Connect.', 'Redacción SMC', '/news/legacy/15955.webp', '2025-12-25T21:34:20+00', '2025-12-25T21:34:20+00'),
  ('5066a845-fad3-5fdc-8513-7d593461ac2d', 'published', 'other', 'ES', null, 'es', 'Último día para participar en el sorteo de Sports Manager Connect', 'Hoy es el último día para participar en el sorteo organizado por Sports Manager Connect con motivo de nuestras primeras Navidades como plataforma. El plazo para inscribirse permanecerá abierto hasta las 23:59 h de hoy, momento en el que se cerrará definitivamente la participación.', 'Desde Sports Manager Connect animamos a todos los usuarios y visitantes a aprovechar estas últimas horas y participar, ya que es la última oportunidad de optar al patinete eléctrico Reebok Urban 8.5 que hemos preparado como agradecimiento a la confianza y el apoyo recibidos durante estos primeros meses de vida del proyecto.

Todas las participaciones recibidas dentro del plazo establecido serán validadas conforme a las bases publicadas. Mañana se realizará el sorteo mediante una plataforma aleatoria y transparente, y se dará a conocer el nombre del ganador o ganadora a través de nuestros canales oficiales y de esta misma web.

Aprovecha las últimas horas, participa y forma parte de las primeras Navidades de Sports Manager Connect.', 'Redacción SMC', '/news/legacy/15951.webp', '2025-12-17T12:31:15+00', '2025-12-17T12:31:15+00'),
  ('3bf9f0d9-fe53-53a9-a968-2d8483f37d54', 'published', 'transfers', 'ES', 'Primera Nacional', 'es', 'Nueva oportunidad de empleo: Club de la zona alta de Primera Nacional (Grupo F) busca central con incorporación inmediata', 'Desde Sports Manager Connect anunciamos una nueva vacante profesional destinada a jugadores que buscan un proyecto serio, estable y con garantías. Un club consolidado en la zona alta de la clasificación del Grupo F de Primera Nacional ha abierto un proceso de selección para incorporar a un central, una pieza clave en su estructura deportiva para afrontar con ambición el resto de la temporada.', 'La entidad ofrece condiciones destacadas, entre ellas alojamiento, gastos cubiertos y alta en la Seguridad Social, reflejando su compromiso con un entorno profesionalizado y con la integración plena del jugador en el proyecto. Se trata de una oportunidad excepcional para aquellos que desean asumir un rol protagonista en un equipo competitivo y con objetivos claros.

El perfil solicitado corresponde a un central con experiencia en categorías nacionales, capaz de dirigir el juego, aportar criterio ofensivo, mantener equilibrio defensivo y adaptarse rápidamente a un modelo de juego estructurado. La lectura táctica, la toma de decisiones y la capacidad de liderazgo serán aspectos especialmente valorados.

Los interesados pueden postular directamente a través de Sports Manager Connect, donde encontrarán todos los detalles de la oferta, o enviar su material deportivo y CV a info@sportsmanagerconnect.es.

Desde SMC seguimos impulsando el crecimiento del mercado deportivo, facilitando el encuentro entre talento y proyectos sólidos. Esta nueva oportunidad es un ejemplo más del compromiso por ofrecer a los jugadores salidas reales y de calidad dentro del balonmano nacional.', 'Redacción SMC', null, '2025-12-10T12:09:19+00', '2025-12-10T12:09:19+00'),
  ('9df7d8e2-9ec6-58b2-bc3e-54006b55cc7f', 'published', 'results', 'ES', null, 'es', 'CRÓNICA DE LA JORNADA 12 – PRIMERA DIVISIÓN NACIONAL MASCULINA (GRUPO A)', 'La duodécima jornada de la Primera Nacional Masculina volvió a dejar un panorama de máxima igualdad en la zona alta y movimientos importantes en la parte media y baja de la tabla. Un fin de semana marcado por marcadores ajustados, giros de guion y actuaciones individuales decisivas.', 'Valinox Novás consolida su liderazgo

El líder volvió a demostrar solvencia con una nueva victoria a domicilio ante Granitos Ibéricos Carballal (32–25). El conjunto de O Rosal mantuvo su ritmo competitivo y ya suma 24 puntos con un sólido balance ofensivo que lo mantiene como el equipo más goleador del campeonato.

Lanzarote se afianza como perseguidor

BM Lanzarote Ciudad de Arrecife no falló en su visita a Tacoronte (20–24) y conserva la segunda plaza con 19 puntos. Su fiabilidad defensiva fue clave para contener a un rival que apretó en varios tramos del partido.

Ingenio cede terreno y el Teucro aprieta

Balonmano Ingenio sufrió en Culleredo una derrota inesperada (38–30), frenando su gran dinámica y cayendo a la tercera posición. Lirón Teucro 80 Aniversario, por su parte, sumó dos puntos importantes al imponerse a Saeplast BM Cañiza (28–32), manteniéndose firme en la cuarta posición.

Empate trepidante entre Xiria y Lalín

Calvo Xiria y Disiclín Lalín protagonizaron uno de los partidos más igualados de la jornada (33–33). El intercambio constante de goles y la intensidad defensiva marcaron un duelo que pudo decantarse para cualquiera de los dos.

Carballal recupera sensaciones; Culleredo se acerca al top-5

La victoria de Carballal en casa ante Culleredo (32–25), unida a los tropiezos de sus rivales directos, lo mantiene en una cómoda quinta posición. Culleredo, pese a la derrota en Carballal, había sumado una importante victoria previa y sigue escalando posiciones.

Porriño y Luceros caen por la mínima

BM Porriño volvió a quedarse a un solo gol ante Gáldar (25–26), mostrando competitividad pero sin premio. En la misma línea, Automanía Luceros cedió 28–29 frente al Reconquista, en otro final ajustado que condena al conjunto cangués, ahora en zona baja.

Reconquista de Vigo respira y mira hacia arriba

El equipo vigués logró una victoria vital como visitante (28–29), que le permite salir de los puestos de mayor peligro y alcanzar los 10 puntos. El triunfo refleja la evolución competitiva de un conjunto que venía acumulando buenas sensaciones y necesitaba refrendarlo con resultados.

Clasificación tras la jornada 12

La tabla sigue liderada por Valinox Novás (24 pt), seguido por Lanzarote (19 pt) e Ingenio (18 pt). En la zona media, Carballal (14 pt) y Culleredo (14 pt) mantienen su pulso particular, mientras que la parte baja continúa extremadamente ajustada con Porriño (7 pt), Ourense (5 pt) y Cañiza (4 pt) intentando recortar diferencias.

Máximos goleadores

Una jornada más, André de Moura Álvarez (Reconquista de Vigo) se mantiene como máximo artillero del grupo con 122 goles y una media de 10,17 por partido, seguido por Daniel Jesús Martín Sánchez (Ingenio, 87) y Diego Rodríguez (Carballal, 85).

La competición avanza a un ritmo frenético y la próxima jornada, ya en diciembre, promete nuevos duelos directos que pueden volver a mover la tabla antes del parón navideño.', 'Redacción SMC', '/news/legacy/15939.webp', '2025-12-02T15:03:58+00', '2025-12-02T15:03:58+00'),
  ('64a64eb5-ca01-5b83-8b18-0d383e1b9242', 'published', 'transfers', 'ES', null, 'es', 'Ožbej Šilc, nuevo fichaje del Balonmano Gáldar Gran Canaria', 'El Balonmano Gáldar Gran Canaria se refuerza con talento internacional. El club incorpora al pivote esloveno Ožbej Šilc, una apuesta de presente y futuro que llega para aportar físico, versatilidad y competitividad en ambas áreas.', 'El Balonmano Gáldar Gran Canaria anuncia la incorporación del jugador esloveno Ožbej Šilc, un joven y talentoso pivote de 22 años que reforzará la plantilla en lo que resta de temporada.

Nacido en 2002 y con una imponente estatura de 1,92 metros, Šilc destaca por su solidez física, contundencia defensiva y capacidad para aportar soluciones en ataque. Formado en las categorías base del RD Skojfa Loka de Eslovenia, dio el salto al balonmano español en la temporada 2024/25 con el EÓN Alicante B. Su evolución le permitió un año después integrarse en el primer equipo alicantino en Liga ASOBAL, bajo la dirección de Fernando Latorre.

La falta de minutos en la máxima categoría despertó el interés del club galdense. Tras el contacto directo del director deportivo Aday Sánchez, Šilc se incorpora al Gáldar hasta final de temporada, convirtiéndose en una pieza estratégica para el proyecto deportivo del equipo.

Con su llegada, el Balonmano Gáldar Gran Canaria suma un jugador completo y de presente, capaz de ofrecer rendimiento inmediato en las dos áreas. Un refuerzo que reafirma la apuesta del club por la competitividad y el crecimiento continuo.

📸@balonmanogaldar', 'Redacción SMC', '/news/legacy/15934.webp', '2025-11-21T10:02:44+00', '2025-11-21T10:02:44+00'),
  ('f7980c3c-f619-564a-9220-ed27f45718ab', 'published', 'results', 'ES', null, 'es', 'DIVISIÓN DE HONOR ORO FEMENINA | CRÓNICA DE LA JORNADA', 'La séptima jornada de la División de Honor Oro Femenina reafirmó el excelente momento competitivo de la categoría, con partidos igualados, movimientos destacados en la clasificación y actuaciones individuales de gran nivel. El fin de semana dejó victorias muy ajustadas, cambios en la zona alta y un equilibrio que anticipa una temporada tan exigente como apasionante.', 'Carballal sorprende en Zaragoza y triunfos clave en la parte alta

El duelo más ajustado de la jornada lo protagonizaron Schär Colores Zaragoza y A.D. Carballal, resuelto con un ajustado 29–30 en favor del conjunto gallego. Carballal suma así su primera victoria del curso, muy valiosa en su lucha por escalar posiciones.

Por su parte, Lleida Handbol Club logró una de las actuaciones más sólidas del fin de semana, imponiéndose a Lanzarote – Puerto del Carmen (27–18) con un rendimiento defensivo muy notable.

En Mislata, Anaitasuna firmó una victoria convincente 25–29, mientras que BM Ikasa Boadilla sacó adelante un encuentro exigente frente a Zuazo (24–26).

Dos de los conjuntos más regulares, Soliss BM Pozuelo de Calatrava y Lobas Global ATAC Oviedo, también cumplieron con claridad:

Pozuelo venció 21–30 a Pereda.

Lobas Oviedo superó 24–20 a Rincón Fertilidad Córdoba.

La jornada se completó con un ajustado 29–30 entre Vino Doña Berenguela BM Bolaños y Caja Rural CLEBA, uno de los duelos más igualados del fin de semana.

Clasificación: Lobas Oviedo se adueña del liderato

La tabla presenta movimientos relevantes tras siete jornadas disputadas:

Lobas Global ATAC Oviedo – 12 puntos

Camina con paso firme: 6 victorias, 1 derrota y la mejor defensa de la competición.

Soliss BM Pozuelo de Calatrava – 10 puntos

Uno de los equipos más fiables, con un ataque de alto nivel (198 goles).

Balonmano Zuazo – 10 puntos

Pese a la derrota, mantiene su lugar en la zona noble con buenos registros ofensivos.

Uneatlántico Pereda – 10 puntos

Proyecto muy sólido, especialmente en partidos de alta tensión.

BM Ikasa Boadilla – 10 puntos

En clara línea ascendente tras tres victorias consecutivas.

Por detrás, la pelea está muy abierta entre Bolaños, Lleida, CLEBA y Anaitasuna, mientras que Mislata, Lanzarote y Carballal intentan consolidarse para abandonar la zona baja.

La igualdad es una constante: nueve equipos están separados por tan solo cuatro puntos.

Goleadoras destacadas de la temporada

Caterina Rocío Casasola (Lleida) – 53 goles – media: 7.57

María Ángeles Ruiz Cazalla (Córdoba) – 50 goles – media: 7.14

Noelia Delfa Izquierdo (Pozuelo) – 47 goles – media: 6.71

Cecilia Colmenero (CLEBA) – 47 goles – media: 6.71

Antía Seijo Castro (Carballal) – 46 goles – media: 6.57

Casasola continúa liderando la tabla con un ritmo anotador notable, mientras que hasta cinco jugadoras superan los 40 goles en solo siete jornadas.

La próxima jornada (Jornada 8): duelos decisivos en la zona media

La octava jornada presenta enfrentamientos de alto interés:

A.D. Carballal vs Vino Doña Berenguela BM Bolaños

Partido clave para escapar de la parte baja.

Lanzarote – Puerto del Carmen vs Schär Zaragoza

Enfrentamiento directo entre equipos con necesidad de puntos.

Anaitasuna vs Lleida Handbol Club

Duelo atractivo entre dos estilos muy distintos.

BM Ikasa Boadilla vs Mislata

Boadilla busca consolidar su momento.

Pozuelo vs Zuazo

Uno de los choques grandes de la jornada: segundo contra tercero.

RAHI–Sepisur Córdoba vs Uneatlántico Pereda

Choque de alta exigencia física.

Caja Rural CLEBA vs Lobas Global ATAC Oviedo

El líder visita León en un partido de máxima intensidad.

La División de Honor Oro Femenina continúa ofreciendo una de las competiciones más igualadas de los últimos años, con varios proyectos creciendo cada semana y un liderato que puede cambiar en cualquier momento.', 'Redacción SMC', '/news/legacy/15928.webp', '2025-11-18T17:28:36+00', '2025-11-18T17:28:36+00'),
  ('68d713b1-f611-5028-b7e8-57db56f766c7', 'published', 'other', 'ES', 'División de Honor Plata', 'es', 'DIVISIÓN DE HONOR PLATA MASCULINA | Attica 21 Hotels OAR Coruña es el nuevo líder', 'La novena jornada de la División de Honor Plata Masculina dejó uno de los grandes titulares de la temporada: Attica 21 Hotels OAR Coruña es el nuevo líder tras imponerse con autoridad a Fundación Agustinos Alicante, hasta ese momento primer clasificado. Una jornada marcada por partidos de alto ritmo, igualdad en numerosos duelos y movimientos decisivos en la parte alta de la tabla.', 'OAR Coruña asalta el liderato con una victoria de prestigio

El duelo entre Fundación Agustinos Alicante (24 – 37) OAR Coruña era, sin duda, el foco principal de la jornada. El equipo coruñés mostró una superioridad notable, dominó el encuentro de principio a fin y firmó una de las actuaciones más sólidas del curso. El triunfo, además de prestigioso, les otorga el liderato y confirma al OAR como el conjunto más en forma del campeonato.

Cajasol Sevilla BM Proin y Agustinos completan un triple empate en cabeza con 14 puntos, pero la contundencia del resultado permite al conjunto gallego situarse en lo más alto por diferencia de goles.

Resultados completos de la jornada

Cajasol Sevilla BM Proin 25 – 23 BM Servigroup Benidorm

Victoria ajustada del Cajasol, que continúa firme en casa y se mantiene en la pelea por el liderato.

BM Contazara Zaragoza 33 – 33 Blendio Sinfín Santander Ciudad

Empate emocionante en un duelo de alternativas constantes y ataques muy efectivos.

BM Alcobendas 28 – 37 Barça Atlètic

El filial azulgrana se impuso con claridad y suma dos puntos importantes para subir posiciones.

Anaitasuna 29 – 28 Trasmapi Eivissa

Partido muy igualado que cayó del lado navarro en los instantes finales.

Fertiberia Puerto Sagunto 34 – 29 BM Soria

Puerto Sagunto mantiene su fiabilidad y continúa consolidado en la zona noble.

Club Cisne Colegio Los Sauces 30 – 25 Trops Málaga

Triunfo solvente del conjunto pontevedrés, que vuelve a escalar en la clasificación.

UBU San Pablo Burgos 26 – 17 Confia Base Oviedo

Burgos, muy sólido en defensa, refuerza su cuarta posición.

Clasificación: igualdad extrema en la zona alta

Tras la jornada, la tabla queda marcada por una igualdad máxima entre los favoritos:

Attica 21 Hotels OAR Coruña – 14 puntos

Cajasol Sevilla BM Proin – 14 puntos

Fundación Agustinos Alicante – 14 puntos

UBU San Pablo Burgos 2031 – 13 puntos

Fertiberia Puerto Sagunto – 13 puntos

Anaitasuna – 13 puntos

Del 1º al 6º solo hay un punto de diferencia, dibujando una lucha abierta por los puestos de cabeza. Por abajo, Alcobendas continúa sin puntuar, mientras que Soria, Málaga y Oviedo comparten 6 puntos.

Goleadores destacados

La competición también deja duelos individuales muy llamativos:

Marcos Vinicius Assumpção (BM Soria) – 82 goles

Joao Pedro Fialho (Cisne) – 69 goles

Luis Gustavo da Silva (Sinfín) – 64 goles

Iker Elola (Anaitasuna) – 55 goles

Elian Jesús Goux (Oviedo) – 54 goles

Cinco jugadores superan ya el medio centenar de goles, reflejo del alto ritmo ofensivo de la liga.

La próxima jornada: un duelo por el liderato

La décima jornada llega cargada de encuentros determinantes, empezando por el gran partido de la semana:

Attica 21 Hotels OAR Coruña vs Cajasol Sevilla BM Proin

Primer contra segundo. Un duelo directo que puede mover de nuevo el liderato.

Otros encuentros de interés:

BM Servigroup Benidorm vs BM Contazara Zaragoza

Blendio Sinfín vs BM Alcobendas

Barça Atlètic vs Anaitasuna

Trasmapi Eivissa vs Fertiberia Puerto Sagunto

BM Soria vs Club Cisne Los Sauces

Trops Málaga vs UBU San Pablo Burgos 2031

Fundación Agustinos Alicante vs Confia Base Oviedo

La competición entra de lleno en una fase decisiva en la que cada punto puede marcar diferencias significativas tanto en la lucha por el ascenso como en la permanencia.

📸 Cisne Colegio Los Sauces', 'Redacción SMC', '/news/legacy/15925.webp', '2025-11-17T12:26:56+00', '2025-11-17T12:26:56+00'),
  ('decbf502-662d-59e5-8542-83111d4db48d', 'published', 'results', 'ES', null, 'es', 'Jornada 9 del Grupo C: Zarautz sigue intratable y Eibar Eskubaloia se consolida como perseguidor', 'La novena jornada de la Primera División Nacional masculina – Grupo C mantuvo el alto nivel competitivo de la categoría, con victorias ajustadas y movimientos en la parte media de la tabla.', 'El Amenabar Zarautz Z.K.E. continúa invicto y al frente de la clasificación tras imponerse por 36–30 al Beti-Onak en un gran partido en casa. Con esta victoria, los guipuzcoanos suman 18 puntos en 9 jornadas, mostrando una regularidad impecable y un balance ofensivo sobresaliente con 328 goles a favor.

Su inmediato perseguidor, Eibar Eskubaloia, también logró los dos puntos tras vencer a domicilio al Balonmano Tarazona (31–35). Con 16 puntos, los eibarreses mantienen la presión sobre el líder y refuerzan su segunda posición.

El Club Balonmano Romo Broker Kirol se consolida como tercer clasificado (15 puntos) tras superar con solvencia a Tolosa Eskubaloia (34–31). Precisamente, el conjunto tolosarra se mantiene cuarto con 10 puntos, empatado con Il Capo Hondarribia–Bidasoa, que ganó 25–33 al BM Loyola.

En la zona media, Ereintza Aguaplast se impuso 31–28 a Uharte, mientras que Anaitasuna venció 31–29 a Egia Teila Fabrika. Por su parte, Saizar Usurbil K.E. consiguió un valioso triunfo (30–28) frente a Labarra Nikol Pulpo, y Barakaldo logró imponerse 29–22 ante Trapagaran.

Clasificación actualizada tras la jornada 9

Amenabar Zarautz Z.K.E. – 18 pts

Eibar Eskubaloia – 16 pts

CB Romo Broker Kirol – 15 pts

Tolosa Eskubaloia – 10 pts

Il Capo Hondarribia–Bidasoa – 10 pts

Balonmano Tarazona – 10 pts

Barakaldo – 9 pts

Ereintza Aguaplast – 9 pts

Beti-Onak – 8 pts

Anaitasuna – 8 pts

Labarra Nikol Pulpo – 7 pts

Saizar Usurbil K.E. – 6 pts

Egia Teila Fabrika – 6 pts

Trapagaran Eskubaloia – 5 pts

Uharte – 4 pts

BM Loyola – 3 pts

Goleadores destacados del Grupo C

El máximo realizador sigue siendo Iker Nazabal (Saizar Usurbil) con 70 goles (7,78 por partido), seguido de Ander Otegui (Ereintza Aguaplast) con 66 y Julen García (Tolosa) con 56.

Otros nombres destacados son Alberto Aguirrezabalaga (Zarautz) y Ibai Otxoa (Tolosa), ambos con 54 tantos.

Jornada 10: duelos directos en la parte alta

La próxima jornada (15–16 de noviembre) presenta choques decisivos:

Eibar Eskubaloia vs Amenabar Zarautz, auténtico duelo por el liderato.

Il Capo Hondarribia vs Ereintza Aguaplast, con ambos equipos buscando consolidarse en la zona noble.

Tolosa Eskubaloia vs Trapagaran, donde los locales tratarán de seguir escalando puestos.

El Grupo C avanza con una dinámica apasionante, en la que cada jornada redefine los objetivos de los equipos y mantiene vivo el pulso por el ascenso.

@eguillor_photo', 'Redacción SMC', '/news/legacy/15921.webp', '2025-11-11T15:00:07+00', '2025-11-11T15:00:07+00'),
  ('6900af7b-f107-5af1-8eea-cee5f50e10b1', 'published', 'results', 'ES', null, 'es', 'Cantera Sur y Dólmenes Antequera comparten liderato tras una jornada vibrante en el Grupo F', 'La jornada 9 de la Primera División Nacional Grupo F deja un empate en la cima entre Cantera Sur y Dólmenes Antequera, ambos con 15 puntos.', 'Jornada 9 del Grupo F: igualdad máxima y cambios en la zona alta

La novena jornada de la Primera División Nacional masculina (Grupo F) volvió a demostrar la enorme competitividad del grupo, con resultados ajustados y una clasificación que se comprime tanto en la lucha por el liderato como en la zona media.

El Club Balonmano Cantera Sur mantiene el primer puesto tras imponerse 32–27 al BM Alarcos Ciudad Real, sumando su séptima victoria del curso. Los almerienses igualan a Dólmenes Antequera, que también alcanzó los 15 puntos al vencer 25–20 a Córdoba La Salle en el Pabellón Fernando Argüelles.

Por detrás, el Cajasur CBM y el Melilla Ciudad del Deporte BM Virgen de la Victoria se afianzan en la zona alta con 13 puntos cada uno. El conjunto cordobés superó 31–27 al San Francisco de Asís Mijas, mientras que los melillenses ganaron por la mínima (31–30) al ARS Palma del Río en un duelo vibrante.

El BM Bolaños protagonizó una de las victorias más contundentes de la jornada (34–22 frente al BM Málaga), consolidándose en quinta posición con 12 puntos, los mismos que Palma del Río, que pese a su derrota se mantiene en el grupo perseguidor.

En la parte media, PAN Moguer (31–30 ante Montequinto) y Pozuelo de Calatrava (25–18 ante Herencia Ararat) escalan posiciones, mientras que el Cajasol Sevilla BM Proin logró una importante victoria a domicilio (25–26) frente a BM Ciudad de Algeciras, que le permite alejarse ligeramente de la zona baja.

Clasificación actualizada tras la jornada 9

Cantera Sur – 15 pts

Dólmenes Antequera – 15 pts

Cajasur CBM – 13 pts

Melilla Virgen de la Victoria – 13 pts

BM Bolaños – 12 pts

ARS Palma del Río – 12 pts

PAN Moguer – 11 pts

Pozuelo de CVA – 11 pts

BM Málaga – 10 pts

BM Ciudad de Algeciras – 9 pts

Cajasol Sevilla BM Proin – 8 pts

Helvetia Montequinto – 7 pts

Córdoba La Salle – 5 pts

San Francisco de Asís Mijas – 2 pts

BM Alarcos Ciudad Real – 1 pt

BM Herencia Ararat – 0 pts

Goleadores destacados de la jornada

El máximo goleador del grupo sigue siendo Manuel Barrios Lores (BM Alarcos) con 93 tantos (10,3 de media por partido), seguido de Gabriel Roldán (BM Málaga) con 69 y Mario García Morán (Cajasol Sevilla) con 66.

Jornada 10: duelos decisivos por la parte alta

La próxima jornada (15–16 de noviembre) traerá enfrentamientos clave:

ARS Palma del Río vs Cajasur CBM, duelo directo por el top-4.

Aural BM Málaga vs Dólmenes Antequera, derbi andaluz con mucho en juego.

PAN Moguer vs Melilla Virgen de la Victoria, choque de equipos en racha.

El campeonato alcanza su ecuador con máxima emoción en cada pista, dejando claro que este Grupo F de la Primera Nacional promete un final de primera vuelta lleno de alternativas.', 'Redacción SMC', '/news/legacy/15918.webp', '2025-11-10T15:17:32+00', '2025-11-10T15:17:32+00'),
  ('5aa78e74-2a0a-5011-ae7b-610d05c89a9b', 'published', 'other', 'ES', null, 'es', 'El BM Caja Rural de Zamora consolida su liderato en la Primera División Masculina Grupo B', 'El conjunto zamorano se mantiene firme al frente de la clasificación tras imponerse al Lafuente Pereda Ciudad de Santander (28-34). Covadonga, Sanse y Bathco Torrelavega B completan el grupo perseguidor con 11 puntos.', 'El BM Caja Rural de Zamora sigue intratable en el liderato

La jornada 8 de la Primera División Masculina – Grupo B dejó un nuevo triunfo del BM Caja Rural de Zamora, que se impuso a domicilio al Lafuente Pereda Ciudad de Santander (28-34). Con este resultado, el equipo zamorano suma 14 puntos en ocho jornadas y presenta el mejor balance ofensivo y defensivo de la categoría (+39 de diferencia de goles).

Covadonga y Sanse mantienen el pulso

El Real Grupo de Cultura Covadonga empató en su visita al Caja Viva Balonmano Camargo (35-35) y conserva la segunda posición con 11 puntos. Misma puntuación acumulan el Segura e Hijos BM Sanse, que cayó por la mínima (26-24) ante el Bathco BM Torrelavega B, y el propio filial torrelaveguense, que escala hasta la cuarta plaza tras una sólida actuación defensiva.

Máxima igualdad en la zona media

El Grupo Egido BM Pinto y el Horizonte Atlética también protagonizaron un duelo vibrante (38-35), que mantiene a ambos en mitad de la tabla con 9 puntos. Por su parte, el Royal Premium Gijón firmó una de las victorias más amplias de la jornada (31-21 frente al Astander Astillero), mientras que el Auto-Center Principado logró un valioso triunfo (29-28) ante Clinisord Maravillas.

La lucha por salir del fondo se aprieta

En la parte baja, Congesa XXI Ciudad de Salamanca logró una importante victoria frente a Universidad de León Ademar (32-28), mientras que Camargo y Maravillas siguen sin lograr despegar. El equipo cántabro, pese al empate ante Covadonga, continúa último con 3 puntos.

Los máximos goleadores del Grupo B

El liderato individual sigue en manos de Jesús Chagartegui Zorrilla (BM Camargo), con 80 goles y una media de 10 por partido. Le siguen Hugo Poladura Arroyo (Recoletas Arroyo) con 62 tantos y Antonio Torres Quiñonero (Bathco BM Torrelavega B) con 56.

Próxima jornada decisiva

La jornada 9 traerá enfrentamientos directos clave: el BM Caja Rural de Zamora recibirá al Recoletas Arroyo Cabero, mientras que Covadonga y BM Sanse se medirán en un duelo directo por el segundo puesto.', 'Redacción SMC', '/news/legacy/15912.webp', '2025-11-05T10:09:09+00', '2025-11-05T10:09:09+00'),
  ('38118af6-12d2-5d87-901f-df7e1871598b', 'published', 'results', 'ES', null, 'es', 'Valinox Novás mantiene su pleno y Ingenio se afianza en la zona alta tras la jornada 8 de la Primera División Masculina', 'La octava jornada del Grupo A en la Primera División Masculina dejó triunfos importantes para los equipos de cabeza y resultados ajustados en la zona media, con Valinox Novás consolidando su liderazgo y Balonmano Ingenio manteniéndose como principal perseguidor.', 'El Valinox Novás continúa intratable en lo más alto de la clasificación tras superar por 32-24 al Balonmano Reconquista de Vigo, sumando su octava victoria consecutiva y firmando un inicio de temporada impecable (8 de 8). El conjunto de O Rosal domina la tabla con 16 puntos y el mejor balance goleador del grupo.

En la segunda posición se mantiene el Balonmano Ingenio, que volvió a sumar fuera de casa al vencer por 35-40 al Ribeiro Rodosa Ourense Provincia Termal en un partido de ritmo alto y alternativas constantes.

Por detrás, el BM Lanzarote Ciudad de Arrecife cayó (31-27) ante Granitos Ibéricos Carballal, que aprovechó el factor cancha para escalar al quinto puesto y acercarse a la parte noble.

El Gáldar Gran Canaria también sacó adelante su compromiso con autoridad (35-22 ante Saeplast BM Cañiza), consolidándose cuarto y mostrando una de las defensas más sólidas del campeonato.

En la zona media, Calvo Xiria se impuso 27-24 al Lirón Teucro 80 Aniversario, que atraviesa una racha negativa con tres derrotas en los últimos cuatro partidos. BM Culleredo consiguió una victoria de mérito (33-29 ante Automanía Luceros), mientras que Sermarther Tacoronte hizo lo propio frente a Disiclín Balonmán Lalín (33-31), logrando oxígeno en la clasificación.

Por último, el Bueu Atlético Balonman venció 41-33 a BM Porriño, que continúa sin encontrar la regularidad.

En la tabla de goleadores, André de Moura Álvarez (Balonmano Reconquista de Vigo) sigue al frente con 87 goles y una media de 10,88 por partido, seguido de Iago Iglesias Marchena (Automanía Luceros, 64) y Marcos Vinicius Santiago Ribeiro (Gáldar Gran Canaria, 59).

La próxima jornada promete duelos directos clave en la lucha por la parte alta y por la permanencia, con varios enfrentamientos entre equipos separados por apenas un punto en la clasificación.', 'Redacción SMC', '/news/legacy/15909.webp', '2025-11-04T10:42:37+00', '2025-11-04T10:42:37+00'),
  ('d92ae2ea-403a-5e1e-ae6c-a44ced070182', 'published', 'national_teams', 'ES', 'Liga Guerreras Iberdrola', 'es', 'Bera Bera y Guardés dominan la Jornada 9 de la Liga Guerreras Iberdrola 2025', 'Super Amara Bera Bera y Mecalia Atlético Guardés siguen invictos tras la Jornada 9 de la Liga Guerreras Iberdrola, manteniendo el pulso por el liderato.', 'La novena jornada de la Liga Guerreras Iberdrola dejó una nueva demostración de fuerza de Super Amara Bera Bera y Mecalia Atlético Guardés, que mantienen su dominio al frente de la clasificación con pleno de victorias (8) y un solo empate.

El conjunto donostiarra se impuso a domicilio al Elda Prestigio (27–31), mientras que las de A Guarda lograron un valioso triunfo en el feudo del Conservas Orbe BM Porriño (21–25), en un derbi gallego que confirmó el gran momento del equipo dirigido por Cristina Cabeza.

Por detrás, el Rocasa Gran Canaria escaló hasta la tercera posición tras vencer con solvencia al Atticgo BM Elche (15–25), aprovechando el empate del Replasa Beti-Onak ante el Granollers (24–24) y el aplazamiento del duelo entre Costa del Sol Málaga y Zonzamas.

En la zona baja, el Caja Rural Aula Valladolid sumó un triunfo vital frente al Morvedre (34–26), mientras que Grafometal Sporting La Rioja se llevó un ajustado encuentro ante CICAR Lanzarote Ciudad de Arrecife (20–21), dejando al conjunto canario aún sin puntuar.

Tras la jornada, Bera Bera y Guardés comparten liderato con 17 puntos, seguidos por Rocasa (12), Beti-Onak (12) y Costa del Sol (12, con un partido menos).

En la parte baja, Morvedre y Zonzamas cierran con 4 puntos, y CICAR Lanzarote continúa colista sin estrenar su casillero.

Máxima goleadora:

Martina Capdevila (KH-7 BM Granollers) lidera la tabla con 58 goles (6,44 de media), seguida de Paulina Pérez Buforn (Porriño, 53) y Malena Vallés (Elda Prestigio, 50).', 'Redacción SMC', '/news/legacy/15906.webp', '2025-11-03T17:27:28+00', '2025-11-03T17:27:28+00'),
  ('91622cd0-bc76-5ec7-8356-640c0a074f6b', 'published', 'results', 'ES', 'Liga ASOBAL', 'es', 'El Barça recupera el liderato de la Liga Nexus Energía ASOBAL tras una intensa sexta jornada', 'El Barça recuperó el liderato de la Liga Nexos Energía ASOBAL tras imponerse al Bidasoa Irun en el duelo estelar de la jornada. La sexta fecha del campeonato dejó una clasificación comprimida en la zona alta, con Granollers, Ademar León y Torrelavega al acecho, y un protagonismo individual para Gonzalo Pérez Arce, máximo goleador del torneo con 53 tantos.', 'La sexta jornada de la Liga Nexus Energía ASOBAL dejó cambios significativos en la parte alta de la clasificación. El Barça retomó el liderato al imponerse al Bidasoa Irun (33–31) en un duelo directo disputado en el Palau Blaugrana. Los azulgranas, todavía invictos, volvieron a demostrar su solidez ofensiva y su capacidad para resolver los encuentros más exigentes, alcanzando los diez puntos en cinco partidos.

El Fraikin BM Granollers también cumplió y se mantiene igualado al Barça en la tabla, tras su victoria en Guadalajara (29–32), consolidándose como una de las grandes alternativas al dominio culé. En cambio, el Bidasoa Irun perdió su condición de líder al sumar su primera derrota del curso, cayendo al tercer puesto con nueve puntos.

Por detrás, el Abanca Ademar León continúa su buena dinámica tras vencer por la mínima al Rebi Balonmano Cuenca (29–28), situándose cuarto con los mismos puntos que el Bidasoa. También con nueve se mantiene el Bathco BM Torrelavega, que cedió en casa ante el Frigoríficos del Morrazo (28–30) en uno de los partidos más igualados del fin de semana.

El DICORPEBAL Logroño La Rioja protagonizó la goleada de la jornada al superar con claridad al Tubos Aranda (42–30), mientras que el Recoletas Atlético Valladolid logró un valioso triunfo a domicilio frente al Horneo Eón Alicante (25–27).

En la zona baja, Bada Huesca, Viveros Herol BM Nava, Sanicentro BM Guadalajara y Horneo Eón Alicante cierran la clasificación con solo dos puntos, aunque la igualdad general sigue siendo la nota dominante.

En el apartado individual, Gonzalo Pérez Arce (Abanca Ademar León) continúa al frente de la tabla de goleadores con 53 tantos (media de 8,83 por partido), seguido de Ander Torrico (Horneo Eón Alicante) con 43 y Marcos Fis Ballester (Fraikin BM Granollers) con 36.

📈 Clasificación tras la jornada 6:

Barça – 10 pts

Fraikin BM Granollers – 10 pts

Bidasoa Irun – 9 pts

Abanca Ademar León – 9 pts

Bathco BM Torrelavega – 9 pts

La próxima jornada volverá a poner a prueba la regularidad de los aspirantes, con duelos directos que pueden seguir moviendo la zona noble de la tabla.', 'Redacción SMC', '/news/legacy/15899.webp', '2025-10-20T10:16:11+00', '2025-10-20T10:16:11+00'),
  ('b60a5d0e-4c9e-571d-bfb0-24a01768b16b', 'published', 'results', 'ES', 'División de Honor Plata', 'es', 'Agustinos Alicante mantiene el pleno en la División de Honor Plata Masculina tras la jornada 5', 'Fundación Agustinos Alicante sigue líder invicto de la División de Honor Plata Masculina 2025/26 tras superar a Puerto Sagunto. Burgos y OAR Coruña completan el podio provisional en una jornada marcada por la igualdad y los triunfos locales.', 'La jornada 5 de la División de Honor Plata Masculina dejó nuevos movimientos en la clasificación, con Fundación Agustinos Alicante consolidado en lo más alto como único equipo invicto del campeonato. El conjunto alicantino superó con autoridad a Fertiberia Puerto Sagunto (27–21), firmando su quinta victoria consecutiva y manteniendo un inicio de temporada impecable.

En la persecución del líder, UBU San Pablo Burgos 2031 volvió a mostrar su poder ofensivo tras imponerse por 33–27 al Balonmano Alcobendas, y se mantiene segundo con ocho puntos. Con los mismos puntos, pero un partido más ajustado, el Attica 21 Hotels OAR Coruña se llevó una importante victoria en su visita a Soria (21–22), ascendiendo al tercer puesto y confirmando su buena dinámica.

La jornada estuvo marcada por la igualdad, con varios partidos decididos en los minutos finales. El Trasmapi Eivissacedió por la mínima ante el BM Servigroup Benidorm (27–28), mientras que el Confia Base Oviedo y el BM Contazara Zaragoza firmaron tablas (24–24) en uno de los duelos más disputados del fin de semana.

Entre los resultados destacados, el Cisne Colegio Los Sauces venció 32–29 a Anaitasuna, sumando su segunda victoria consecutiva y situándose en la quinta posición. También logró dos puntos clave el Barça Atlètic, que se impuso 36–32 al Blendio Sinfín Santander Ciudad, y el Cajasol Sevilla BM Proin, que sorprendió al Trops Málaga (25–29) a domicilio.

Tras cinco jornadas, la clasificación presenta a Agustinos Alicante (10 puntos) al frente, seguido de UBU San Pablo Burgos (8) y OAR Coruña (8). El grupo perseguidor, formado por Eivissa, Cisne y Barça Atlètic, se mantiene al acecho con seis puntos cada uno.

En el plano individual, el máximo goleador del campeonato continúa siendo Marcos Vinicius Assumpção (BM Soria)con 49 tantos (media de 9,8 por partido), seguido de Luis Gustavo da Silva (Sinfín) con 36 y Joao Pedro Fialho (Cisne)con 34.

Con el campeonato entrando en su primera fase decisiva, la lucha por las posiciones de cabeza promete máxima emoción en la División de Honor Plata Masculina 2025/26.

📸 @pedro.fototop', 'Redacción SMC', '/news/legacy/15895.webp', '2025-10-15T11:50:01+00', '2025-10-15T11:50:01+00'),
  ('5dcee0de-3531-5e87-b1a8-dd52b64e726e', 'published', 'national_teams', 'ES', null, 'es', 'El Barça conquista el Mundial de Clubes de Balonmano en una final épica ante Veszprém', 'El FC Barcelona se proclamó campeón del Mundial de Clubes de Balonmano 2025 tras derrotar al Telekom Veszprém por 31-30 en una final histórica disputada en El Cairo. Los azulgranas necesitaron dos prórrogas para levantar su sexto título mundial.', 'El FC Barcelona volvió a escribir una página dorada en la historia del balonmano al conquistar el Mundial de Clubes 2025 (IHF Super Globe) tras vencer al Telekom Veszprém por un ajustado 31-30. El duelo, disputado este jueves en el New Capital Sports Hall de El Cairo, fue una auténtica batalla que necesitó de dos prórrogas para decidir al campeón.

El partido estuvo marcado por la igualdad desde el inicio. El Veszprém, vigente campeón, mostró su potencia ofensiva en la primera línea, pero el Barça respondió con un juego veloz y una defensa intensa que mantuvo equilibrado el marcador. Cada acción se convirtió en decisiva en un choque en el que la tensión fue creciendo con el paso de los minutos.

El héroe de la noche fue el guardameta Emil Nielsen, que firmó una actuación memorable con 27 paradas, incluidas tres detenciones en lanzamientos de penalti. Su exhibición bajo palos resultó determinante para sostener al equipo y darle la confianza necesaria en los momentos de mayor presión.

Con este triunfo, el Barça rompe una sequía de seis años sin conquistar el Mundial de Clubes y suma su sexto entorchado mundial, consolidándose como uno de los clubes más laureados y dominadores de la historia. Para los de Antonio Carlos Ortega, el título supone además un impulso anímico de cara a la temporada europea y una demostración de que siguen siendo referencia mundial en el balonmano.', 'Redacción SMC', '/news/legacy/15889.webp', '2025-10-03T12:05:56+00', '2025-10-03T12:05:56+00'),
  ('08204e50-0b8f-536d-a5c8-9b263b6263b3', 'published', 'national_teams', 'ES', null, 'es', 'Final del Mundial de Clubes de Balonmano 2025: Barça y Veszprém se juegan el título', 'Mañana, jueves 2 de octubre de 2025, a las 19:00 h (hora de la península española), el FC Barcelona y el Telekom Veszprém disputarán la gran final del Mundial de Clubes de Balonmano (IHF Super Globe 2025). Será un duelo de titanes en El Cairo con el título mundial en juego.', 'El camino hacia la final

El Barça ha firmado hasta ahora una competición sobresaliente. Con actuaciones dominantes en la fase de grupos y una victoria sólida frente al Al Ahly en semifinales (26–21), los azulgranas han demostrado estar entre los candidatos más firmes al título.

Por su parte, el Veszprém ha mostrado su solidez en cada encuentro. Lideró su grupo con autoridad y venció en semifinales al Magdeburg, asegurando su presencia en la gran final.

Un duelo esperado

Esta final enfrenta a dos gigantes del balonmano europeo con historias repletas de éxitos:

FC Barcelona: con amplia experiencia internacional, aspira a recuperar un título mundial que no conquista desde 2019.

Telekom Veszprém: defensor del título en la pasada edición, busca reafirmar su dominio continental y global, bajo el mando de Xavi Pascual.

Se espera un partido equilibrado, con planteamientos tácticos exigentes, momentos de velocidad e intensidad defensiva, y la certeza de que cualquier detalle podrá decidir el desenlace.

Claves del encuentro

Porterías decisivas: quien rinda mejor bajo palos tendrá ventaja en un duelo parejo.

Ritmo del Barça: imponer velocidad en transiciones podría desnivelar el marcador.

Primera línea de Veszprém: sus exteriores y lanzamiento lejanos serán armas clave.

Gestión de errores y pérdidas: en partidos de este nivel, cada posesión cuenta.', 'Redacción SMC', '/news/legacy/15886.webp', '2025-10-01T15:00:48+00', '2025-10-01T15:00:48+00'),
  ('bc301c2b-a161-5f2c-9d8b-855a7d514895', 'published', 'results', 'ES', 'Primera Nacional', 'es', 'Primera Nacional Masculina – Grupo A: Jornada 3 marcada por las victorias a domicilio', 'Jornada muy productiva para los equipos visitantes y confirmación de que Valinox Novás y BM Lanzarote son los rivales a batir en este Grupo A.', 'La Jornada 3 de la Primera Nacional Masculina – Grupo A estuvo dominada por los triunfos visitantes, confirmando la igualdad y la exigencia de la categoría. En apenas tres jornadas, los dos grandes favoritos al ascenso, Valinox Novás y BM Lanzarote Ciudad de Arrecife, ya lideran la clasificación en solitario con pleno de victorias.

Resultados de la Jornada 3

Disiclín Lalín 29 – 32 Balonmano Ingenio

Saepast BM Cañiza 25 – 30 Granitos Ibéricos Carballal

BM Reconquista de Vigo 33 – 36 BM Porriño

Automanía Luceros 23 – 31 BM Lanzarote Ciudad de Arrecife

Lirón Teucro 32 – 27 Ribeiro Ourense

Calvo Xiria 40 – 29 Ciudad de Tacoronte

BM Culleredo 30 – 32 Gáldar Gran Canaria

Bueu Atlético 26 – 35 Valinox Novás

Con hasta seis victorias visitantes, la jornada confirmó el poderío de varios equipos en esta fase inicial. Valinox Novás pasó por encima de Bueu con un sólido 26-35, mientras que Lanzarote no dio opción a Automanía Luceros. Xiria y Teucro fueron los únicos que hicieron valer su condición de locales.

Clasificación tras la Jornada 3

Valinox Novás – 6 pts

BM Lanzarote Ciudad de Arrecife – 6 pts

Calvo Xiria – 4 pts

Lirón Teucro – 4 pts

Balonmano Ingenio – 4 pts

Granitos Ibéricos Carballal – 4 pts

BM Culleredo – 4 pts

Automanía Luceros – 4 pts

Disiclín Lalín – 3 pts

Bueu Atlético – 3 pts

BM Reconquista de Vigo – 2 pts

BM Porriño – 2 pts

Gáldar Gran Canaria – 2 pts

Saepast BM Cañiza – 0 pts

Ribeiro Ourense – 0 pts

Ciudad de Tacoronte – 0 pts

Novás y Lanzarote comandan en solitario, mientras Xiria y Teucro se consolidan en la zona noble. Por abajo, Tacoronte, Ourense y Cañiza aún no han estrenado su casillero.

Máximos goleadores

André de Moura (BM Reconquista de Vigo) – 36 goles

Guillermo Rial (Granitos Ibéricos Carballal) – 31 goles

Iago Iglesias (Automanía Luceros) – 30 goles

Marcos Vinicius (Gáldar Gran Canaria) – 26 goles

Ramón Gil (Disiclín Lalín) – 25 goles

El central del Balonmano Reconquista de Vigo, André de Moura, se mantiene como máximo artillero del grupo con 36 goles en tres jornadas, demostrando regularidad y peso ofensivo en su equipo.', 'Redacción SMC', '/news/legacy/15880.webp', '2025-09-30T11:37:44+00', '2025-09-30T11:37:44+00'),
  ('53d41f49-c4fc-5da8-87cb-4a87938a10af', 'published', 'results', 'ES', null, 'es', 'División de Honor Oro Femenina: resultados, clasificación y máximas goleadoras tras la Jornada 1', 'La División de Honor Oro Femenina levantó el telón de la temporada 2025/26 con una primera jornada cargada de intensidad y buen balonmano. El estreno dejó triunfos claros de varios candidatos y una clasificación inicial que empieza a perfilar las fuerzas de la categoría.', 'Resultados de la Jornada 1

Balonmano Zuazo 31 – 21 Handbol Mislata

Uneatlántico Pereda 33 – 21 Lleida Handbol Club

Lobas Global ATAC Oviedo 23 – 19 Schär Colores Zaragoza

Caja Rural CLEBA 42 – 36 A.D. Carballal

Rahi-Sepisur Córdoba 30 – 22 Lanzarote Puerto del Carmen

Soliss BM Pozuelo 24 – 24 Anaitasuna

Vino Doña Berenguela Bolaños 18 – 22 BM Ikasa Boadilla

La jornada inaugural estuvo marcada por la claridad de varios marcadores. El CLEBA firmó el encuentro más goleador de la fecha, superando a Carballal en un festival ofensivo (42-36). También convencieron Zuazo y Uneatlántico Pereda, que vencieron con solvencia en casa, mientras que Córdoba se impuso al Puerto del Carmen en otro duelo atractivo.

BM Ikasa Boadilla dio la sorpresa a domicilio, llevándose los puntos ante Bolaños, y Pozuelo y Anaitasuna protagonizaron el único empate de la fecha.

Clasificación tras la Jornada 1

Uneatlántico Pereda – 2 pts (+12)

Balonmano Zuazo – 2 pts (+10)

Rahi-Sepisur Córdoba – 2 pts (+8)

Caja Rural CLEBA – 2 pts (+6)

Lobas Global ATAC Oviedo – 2 pts (+4)

BM Ikasa Boadilla – 2 pts (+4)

Soliss BM Pozuelo de Cva – 1 pto

Anaitasuna – 1 pto

Schär Colores Zaragoza – 0 pts (-4)

BM Bolaños – 0 pts (-4)

A.D. Carballal – 0 pts (-6)

Lanzarote Puerto del Carmen – 0 pts (-8)

Handbol Mislata – 0 pts (-10)

Lleida Handbol Club – 0 pts (-12)

Los primeros líderes son Uneatlántico Pereda y Balonmano Zuazo, que además de sumar los dos puntos inaugurales, firmaron las victorias más contundentes de la jornada.

Máximas goleadoras

Antía Seijo (A.D. Carballal) – 11 goles

Caterina Rocío Casasola (Lleida Handbol) – 11 goles

María de los Ángeles Ruiz (Rahi-Sepisur Córdoba) – 10 goles

Cecilia Colmenero (Caja Rural CLEBA) – 10 goles

Delyne Ester Leiva (Lanzarote Puerto del Carmen) – 8 goles

Neus Carrasquilla (BM Ikasa Boadilla) – 8 goles

Ithaisa Castillo (Caja Rural CLEBA) – 8 goles

La tabla de artilleras la encabezan Antía Seijo (Carballal) y Caterina Casasola (Lleida), ambas con 11 tantos, seguidas de cerca por Ruiz y Colmenero con 10.', 'Redacción SMC', '/news/legacy/15877.webp', '2025-09-29T15:44:49+00', '2025-09-29T15:44:49+00'),
  ('31a124fa-8f1e-580d-9bfa-53fd39648002', 'published', 'national_teams', 'ES', 'Liga Guerreras Iberdrola', 'es', 'Liga Guerreras Iberdrola: Resumen de la Jornada 4, resultados, clasificación y máximas goleadoras', 'La Jornada 4 de la Liga Guerreras Iberdrola dejó emociones fuertes, partidos ajustados y resultados que empiezan a marcar tendencias en la clasificación. Con Super Amara Bera Bera y Mecalia Atlético Guardés manteniendo el pulso en lo más alto, Rocasa Gran Canaria y Costa del Sol Málaga se mantienen a la caza, mientras que Zonzamas Plus Car Lanzarote protagonizó la gran sorpresa al doblegar a KH-7 BM Granollers.', 'Resultados de la Jornada 4

Caja Rural Aula Valladolid 27 – 27 Elda Prestigio

Conservas Orbe BM Porriño 17 – 23 Costa del Sol Málaga

Atticgo BM Elche 23 – 24 Replasa Beti-Onak

Rocasa Gran Canaria 30 – 22 CICAR Lanzarote Ciudad de Arrecife

Mecalia Atlético Guardés 25 – 25 Super Amara Bera Bera

CB Morvedre 16 – 21 Grafometal Sporting La Rioja

Zonzamas Plus Car Lanzarote 33 – 27 KH-7 BM Granollers

La igualdad fue la tónica en varios encuentros, con dos empates de gran valor para los equipos implicados. Guardés y Bera Bera firmaron tablas en un choque de poder a poder entre dos de los favoritos al título, mientras que Aula Valladolid y Elda Prestigio también se repartieron los puntos en un duelo vibrante.

Costa del Sol Málaga cumplió a domicilio ante Porriño, mientras que Rocasa Gran Canaria volvió a mostrar su poder ofensivo. La jornada se cerró con la alegría de Zonzamas, que logró su primer triunfo y dejó sin opciones al Granollers.

Clasificación tras la Jornada 4

Super Amara Bera Bera – 7 pts

Mecalia Atlético Guardés – 7 pts

Rocasa Gran Canaria – 6 pts

Costa del Sol Málaga – 6 pts

Replasa Beti-Onak – 5 pts

Elda Prestigio – 5 pts

Atticgo BM Elche – 4 pts

BM Porriño – 4 pts

Caja Rural Aula Valladolid – 4 pts

Zonzamas Plus Car Lanzarote – 2 pts

KH-7 BM Granollers – 2 pts

CB Morvedre – 2 pts

Grafometal Sporting La Rioja – 2 pts

CICAR Lanzarote Ciudad de Arrecife – 0 pts

Bera Bera y Guardés lideran la tabla invictos, seguidos de cerca por Rocasa y Málaga. En la zona baja, CICAR Lanzarote sigue sin puntuar.

Máximas goleadoras

Marie Louis (Zonzamas Plus Car Lanzarote) – 27 goles (6,75 de media)

María González Martínez (Rocasa Gran Canaria) – 25 goles

María Pérez Martín (CB Morvedre) – 24 goles

Larissa Da Silva (Rocasa Gran Canaria) – 21 goles

Soledad López (Costa del Sol Málaga) – 21 goles

La francesa Marie Louis se confirma como la referencia ofensiva del Zonzamas y lidera la tabla de goleadoras, seguida muy de cerca por María González y María Pérez.', 'Redacción SMC', '/news/legacy/15874.webp', '2025-09-29T15:25:46+00', '2025-09-29T15:25:46+00'),
  ('29610c26-ad05-53a3-b969-27cf5d088e67', 'published', 'results', 'ES', 'Liga ASOBAL', 'es', 'Liga ASOBAL – Jornada 3: Granollers y Torrelavega mandan en lo más alto', 'La tercera jornada de la Liga Nexus Energía ASOBAL 2025/26 dejó resultados vibrantes y un nuevo cambio en la cima de la clasificación. Fraikin BM Granollers y Bathco BM Torrelavega son los grandes protagonistas, ambos líderes con pleno de victorias tras tres encuentros.', 'Resultados de la jornada

Caserío Ciudad Real 27 – 31 Cajasol Ángel Ximénez Puente Genil

Irudek Bidasoa Irún 26 – 26 Abanca Ademar León

Fraikin BM Granollers 37 – 33 Viveros Herol BM Nava

Frigoríficos del Morrazo 32 – 27 Bada Huesca

Tubos Aranda Villa de Aranda – Barça (pendiente de disputarse)

Recoletas Atlético Valladolid 32 – 22 BM Guadalajara

Horneo Eón Alicante 32 – 38 Bathco BM Torrelavega

Rebi Balonmano Cuenca 29 – 28 BM Logroño La Rioja

Clasificación destacada

Granollers y Torrelavega comparten liderato con 6 puntos, seguidos de cerca por Bidasoa (5) y Barça (4, con un partido menos). Valladolid se mete en la pelea con su solvente triunfo, mientras que Ademar rescató un empate en Irún. En la zona baja, Sanicentro Guadalajara sigue sin puntuar tras tres jornadas.

Máximos goleadores

Gonzalo Pérez Arce (Ademar León) – 27 goles

Joao Guilherme Perbelini (Cuenca) – 24 goles

Ander Torrico (Alicante) – 23 goles

Marcos Fis (Granollers) – 20 goles

Gustavo Da Silva (Valladolid) – 18 goles

Claves de la jornada

Granollers se consolida como candidato serio con una tercera victoria consecutiva.

Torrelavega, en plena forma, venció a domicilio a Horneo Eón Alicante y mantiene pleno.

Bidasoa y Ademar firmaron un empate de alta tensión en Artaleku.

En la parte baja, Guadalajara y Huesca siguen sin encontrar el rumbo.', 'Redacción SMC', '/news/legacy/15871.webp', '2025-09-29T11:58:02+00', '2025-09-29T11:58:02+00'),
  ('0395fad2-5b45-53bb-969f-8be7ad40b708', 'published', 'other', 'ES', 'División de Honor Plata Femenina', 'es', 'La Liga Oro y la División de Honor Plata Femeninas arrancan la temporada 2025/26', 'Este fin de semana comienza una de las competiciones más esperadas en el balonmano femenino español. La Liga Oro Femenina y la División de Honor Plata Femenina dan inicio a una nueva temporada bajo la organización de la Real Federación Española de Balonmano (RFEBM), reafirmándose como el gran escaparate para jóvenes talentos y como categorías clave en la estructura competitiva nacional.', 'Liga Oro Femenina: cuarta edición de la segunda categoría

La Liga Oro Femenina afronta en 2025/26 su cuarta edición desde que fue creada en 2022 como la nueva segunda categoría del balonmano femenino español, situada entre la Liga Guerreras Iberdrola y la División de Honor Plata.

Con 12 equipos participantes, la competición se ha consolidado rápidamente como un trampolín hacia la élite y como un escenario de gran visibilidad para clubes y jugadoras.

Los favoritos parten con la mirada puesta en el ascenso a la máxima categoría, mientras que los recién llegados buscarán consolidarse en un formato exigente que promete igualdad y emoción desde el inicio.

División de Honor Plata Femenina: cantera y desarrollo

La División de Honor Plata Femenina, por su parte, mantiene su papel como categoría de base y desarrollo. Dividida en varios grupos, sigue siendo el terreno perfecto para que nuevos talentos den el salto a competiciones superiores.

Los equipos históricos se medirán con clubes emergentes que llegan con mucha ambición, garantizando jornadas de máxima intensidad desde el primer fin de semana.

Una apuesta firme por el balonmano femenino

Con este modelo competitivo, la RFEBM consolida su apuesta por el balonmano femenino y por la creación de una pirámide deportiva que favorece el crecimiento de clubes y jugadoras. La Liga Oro, ya asentada tras tres temporadas de recorrido, será de nuevo la gran referencia de esta campaña, mientras que la División de Honor Plata seguirá cumpliendo su papel formativo y competitivo.', 'Redacción SMC', '/news/legacy/15867.webp', '2025-09-25T15:48:02+00', '2025-09-25T15:48:02+00'),
  ('3c5e21bd-e155-5ffa-bd1f-fd7f427511da', 'published', 'other', 'ES', 'Competición europea', 'es', 'El Barça visita al RK Zagreb en busca de reafirmarse en la Champions League', 'El Barça de balonmano afronta este miércoles un nuevo reto europeo con su visita al RK Zagreb (18:45 h, Esport3 y DAZN), en la tercera jornada del Grupo B de la EHF Champions League. Los azulgranas llegan con la necesidad de volver a sumar tras la derrota sufrida en el Palau Blaugrana frente al Magdeburgo (21-22), mientras que los croatas buscan estrenar su casillero de victorias.', 'Un clásico europeo con sabor a necesidad

El duelo entre Barça y Zagreb es ya un clásico en la máxima competición continental, pero en esta ocasión ambos conjuntos se presentan con urgencias distintas. El conjunto de Carlos Ortega quiere reafirmar su candidatura al liderato de grupo, mientras que los croatas, con dos derrotas consecutivas, necesitan reaccionar para no quedar descolgados.

El Barça, pendiente de Dika Mem

La principal incógnita en las filas azulgranas es el estado físico de Dika Mem, que podría volver a tener minutos tras superar sus molestias musculares. El liderazgo de Aleix Gómez, la solidez de la portería con Nielsen y la profundidad de banquillo son los grandes avales de un equipo que aspira a imponer su ritmo alto de juego.

Zagreb, en reconstrucción

El RK Zagreb llega a la cita tras un verano de cambios. La retirada de Timur Dibirov y las salidas de Matej Mandic y Zvonimir Srna han debilitado su plantilla, aunque mantiene referentes como Igor Karacic o Luka Lovre Klarica. En portería, Ante Grbavac asumirá el peso de frenar el arsenal ofensivo azulgrana.

Claves del partido

Intensidad defensiva: el Barça buscará frenar el lanzamiento exterior croata y correr al contraataque.

Gestión del desgaste: el calendario aprieta, con el Mundial de Clubes a la vuelta de la esquina.

Factor pista: el Arena Zagreb siempre es un escenario exigente, con un público que empuja a los suyos.

Objetivo: volver a ganar fuera

Un triunfo en Zagreb permitiría al Barça mantenerse en la zona alta del grupo y, sobre todo, recuperar confianza tras el tropiezo en casa. Para los de Ortega, cada punto en territorio rival puede ser clave en un grupo que se perfila muy igualado.', 'Redacción SMC', '/news/legacy/15850.webp', '2025-09-25T14:58:54+00', '2025-09-25T14:58:54+00'),
  ('760ba23e-dab0-5710-a594-89c709850558', 'published', 'results', 'ES', 'Primera Nacional', 'es', 'Primera Nacional Masculina Grupo D: resultados, clasificación completa y goleadores tras la Jornada 2', 'La Jornada 2 del Grupo D de la Primera Nacional Masculina confirmó la fortaleza de Sarrià, Granollers, Sant Joan Despí y Sant Quirze, que mantienen el pleno de victorias. La igualdad también fue protagonista en duelos ajustados como el Sant Cugat – Gràcia Sabadell o el triunfo por la mínima del Sant Quirze en Esplugues.', 'La Jornada 2 del Grupo D de la Primera Nacional Masculina dejó un gran espectáculo con marcadores ajustados y varios equipos que ya apuntan alto en este arranque de temporada.

La Unió Esportiva Sarrià confirmó su buen momento con una clara victoria ante el Handbol Banyoles (27-40), mientras que el KH-7 BM Granollers también sacó músculo imponiéndose al UEH Calella (41-33).

El Handbol Sant Cugat venció en un duelo muy disputado al OAR Gràcia Sabadell (41-38), y el Handbol Sant Quirze sufrió pero acabó ganando a domicilio al CH Esplugues (30-31).

En otros encuentros, el Handbol Sant Joan Despí A se impuso en casa al CH Sant Esteve Sesrovires (29-27), el Fundació Handbol Sant Vicenç logró un ajustado triunfo frente a La Salle Montcada A (28-29) y el Mubak BM La Roca sumó sus primeros puntos ganando al CH Palautordera-Salicru (26-31). La jornada se completó con la victoria del CH Sant Esteve de Palautordera sobre el CH Bordils (38-34).

Clasificación completa – Primera Nacional Masculina Grupo D (Jornada 2)

• Unió Esportiva Sarrià – 4 pts

• KH-7 BM Granollers – 4 pts

• Handbol Sant Joan Despí A – 4 pts

• Handbol Sant Quirze – 4 pts

• CH Sant Esteve Sesrovires – 2 pts

• CH La Salle Montcada A – 2 pts

• Mubak BM La Roca – 2 pts

• Handbol Sant Cugat – 2 pts

• OAR Gràcia Sabadell – 2 pts

• CH Sant Esteve de Palautordera – 2 pts

• CH Esplugues A – 2 pts

• Fundació Handbol Sant Vicenç – 2 pts

• CH Bordils – 0 pts

• UEH Calella – 0 pts

• CH Palautordera-Salicru – 0 pts

• Handbol Banyoles – 0 pts

Máximos goleadores del Grupo D

El máximo artillero tras dos jornadas es Sergi German Conill (Handbol Sant Cugat) con 21 goles, seguido por David Matías Moreno (Handbol Sant Joan Despí A) con 20 y Daniel Peiró Egea (OAR Gràcia Sabadell) con 18.

📸 @uesarria', 'Redacción SMC', '/news/legacy/15846.webp', '2025-09-24T10:45:56+00', '2025-09-24T10:45:56+00'),
  ('67aff1c9-123b-5983-9ff7-c11a51e3b476', 'published', 'results', 'ES', 'Primera Nacional', 'es', 'Primera Nacional Masculina Grupo C: resultados, clasificación completa y goleadores tras la Jornada 2', 'El Grupo C de la Primera Nacional Masculina vivió una intensa Jornada 2 marcada por la igualdad en varios encuentros y victorias de peso de los equipos de arriba. Zarautz, Tarazona y Eibar siguen intratables con pleno de triunfos, mientras que Iker Nazabal (Saizar Usurbil) se mantiene como máximo goleador con 20 dianas.', 'La Jornada 2 del Grupo C de la Primera Nacional Masculina ofreció emoción a raudales, partidos ajustados y alguna goleada que empieza a marcar las tendencias de este arranque liguero.

El Ereintza Aguaplast se impuso en un choque vibrante al Anaitasuna (29-28), decidiendo en los últimos instantes. También muy igualado terminó el duelo entre Beti-Onak y Tolosa C.F. Eskubaloia, que firmaron tablas (28-28).

El Balonmano Tarazona volvió a confirmar su buen inicio al derrotar al BM Loyola (37-32), mientras que el Amenabar Zarautz Z.K.E. protagonizó la goleada de la jornada frente al Trapagaran Eskubaloia (45-30).

En el resto de la fecha, el Club Balonmano Romo Broker Kirol sorprendió al Saizar Usurbil K.E. (30-33), el Labarra Nikol Pulpo EK no dio opción al Egia Teila Fabrika (35-23), y el Eibar Eskubaloia se llevó un triunfo trabajado ante el Balonmano Barakaldo (28-25). Además, el Il Capo Hondarribia-Bidasoa venció con claridad en la pista del Uharte(23-31).

Clasificación completa – Primera Nacional Masculina Grupo C (Jornada 2)

• Amenabar Zarautz Z.K.E. – 4 pts

• Balonmano Tarazona – 4 pts

• Eibar Eskubaloia – 4 pts

• Labarra Nikol Pulpo EK – 3 pts

• Ereintza Aguaplast – 3 pts

• Il Capo Hondarribia-Bidasoa – 2 pts

• Balonmano Barakaldo – 2 pts

• Anaitasuna – 2 pts

• Club Balonmano Romo Broker Kirol – 2 pts

• Tolosa C.F. Eskubaloia – 2 pts

• Egia Teila Fabrika – 2 pts

• BM Loyola – 1 pt

• Beti-Onak – 1 pt

• Saizar Usurbil K.E. – 0 pts

• Uharte – 0 pts

• Trapagaran Eskubaloia – 0 pts

Máximos goleadores del Grupo C

El líder de la tabla de goleadores tras la segunda jornada es Iker Nazabal Aisa (Saizar Usurbil K.E.), con 20 goles, seguido de Álvaro Torres del Val (Balonmano Tarazona), que suma 19. Completa el podio Ander Otegui Barbeito(Ereintza Aguaplast) con 16 dianas.

📸 Balonmano Huarte', 'Redacción SMC', '/news/legacy/15843.webp', '2025-09-24T09:37:18+00', '2025-09-24T09:37:18+00'),
  ('059520ba-4900-5fae-b658-8c4072c678c5', 'published', 'results', 'ES', 'División de Honor Plata', 'es', 'Jornada 2 de la División de Honor Plata Masculina', 'La División de Honor Plata Masculina arranca con un grupo de favoritos que no fallan, equipos que buscan su sitio en la zona media y otros que deberán reaccionar cuanto antes para no complicarse la temporada.', 'La segunda jornada de la División de Honor Plata Masculina estuvo marcada por la igualdad en varias canchas y la consolidación de los equipos que apuntan alto desde el inicio. Fundación Agustinos Alicante, Barça Atlètic y Anaitasuna firmaron su segundo triunfo consecutivo y se sitúan en lo más alto de la tabla, mientras que otros conjuntos como OAR Coruña y BM Contazara Zaragoza también dejaron buenas sensaciones.

Resultados de la Jornada 2

Trasmapi Eivissa 28 – 33 Fundación Agustinos Alicante

Barça Atlètic 37 – 31 BM Soria

Blendio Sinfín Santander 26 – 26 Trops Málaga

BM Servigroup Benidorm 28 – 22 Confia Base Oviedo

Attica 21 Hotels OAR Coruña 33 – 30 UBU San Pablo Burgos 2031

Cajasol Sevilla BM Proin 35 – 29 Club Cisne Colegio Los Sauces

BM Contazara Zaragoza 30 – 29 Fertiberia Puerto Sagunto

BM Alcobendas 22 – 30 Anaitasuna

Agustinos Alicante, Barça Atlètic y Anaitasuna no fallan

El Fundación Agustinos Alicante volvió a demostrar pegada al vencer a domicilio al Trasmapi Eivissa (28-33), colocándose como líder por diferencia de goles. El Barça Atlètic se impuso con claridad al BM Soria (37-31), mientras que el Anaitasuna no dio opción al BM Alcobendas (22-30). Los tres equipos suman pleno de victorias en este arranque.

OAR Coruña y Zaragoza, victorias clave

El Attica 21 Hotels OAR Coruña superó en un ajustado encuentro al UBU San Pablo Burgos (33-30) y se mete en la zona alta con cuatro puntos. También logró un triunfo importante el BM Contazara Zaragoza, que derrotó al Fertiberia Puerto Sagunto por la mínima (30-29).

Empate en Santander y estreno de Benidorm y Cajasol

El Blendio Sinfín y el Trops Málaga firmaron el único empate de la jornada (26-26), mientras que el BM Servigroup Benidorm estrenó su casillero al vencer al Confia Base Oviedo (28-22). El Cajasol Sevilla BM Proin también logró su primera victoria tras imponerse al Cisne (35-29).

Clasificación completa tras la Jornada 2

Fundación Agustinos Alicante – 4 pts (+14)

Barça Atlètic – 4 pts (+12)

Anaitasuna – 4 pts (+12)

Attica 21 Hotels OAR Coruña – 4 pts (+5)

UBU San Pablo Burgos 2031 – 2 pts (+9)

Trasmapi Eivissa – 2 pts (+6)

Fertiberia Puerto Sagunto – 2 pts (+3)

Cajasol Sevilla BM Proin – 2 pts (+2)

Blendio Sinfín Santander – 2 pts (0)

BM Contazara Zaragoza – 2 pts (-3)

BM Servigroup Benidorm – 2 pts (-6)

Trops Málaga – 1 pt (-6)

Confia Base Oviedo – 1 pt (-6)

Club Cisne Colegio Los Sauces – 0 pts (-8)

BM Soria – 0 pts (-17)

BM Alcobendas – 0 pts (-17)

Máximos goleadores

Marcos Vinicius Braga (BM Soria) – 20 goles

Alejandro Colón Martín (BM Alcobendas) – 17 goles

Luis Gustavo Da Silva (Blendio Sinfín) – 15 goles

Daniel Reinanate Santonja (Agustinos Alicante) – 15 goles

Enrique Camas (BM Contazara Zaragoza) – 15 goles', 'Redacción SMC', '/news/legacy/15838.webp', '2025-09-23T09:56:38+00', '2025-09-23T09:56:38+00'),
  ('67f8b8ee-1826-5780-8aa9-a05551f77db4', 'published', 'results', 'ES', 'Liga ASOBAL', 'es', 'Jornada 2 de la Liga Nexus Energía ASOBAL', 'Con Barça firme en el liderato, Bidasoa, Granollers y Torrelavega confirman su ambición en este inicio de temporada. La jornada también dejó estrenos importantes y partidos resueltos por la mínima, lo que anticipa una temporada vibrante en la Liga ASOBAL 2025/26.', 'La segunda jornada de la Liga Nexus Energía ASOBAL dejó emoción, resultados ajustados y la confirmación de los favoritos. El Barça no dio opción al Recoletas Atlético Valladolid, mientras que Bidasoa Irun y Fraikin BM Granollers volvieron a sumar dos puntos de peso. Además, Caserío Ciudad Real firmó su primera victoria en la máxima categoría.

Resultados de la Jornada 2

Caserío Ciudad Real 25 – 23 REBI Balonmano Cuenca

Cajasol Ángel Ximénez Puente Genil 30 – 36 Bidasoa Irun

Abanca Ademar León 36 – 39 Fraikin BM Granollers

Viveros Herol BM Nava 34 – 33 Frigoríficos del Morrazo

Bada Huesca 28 – 25 Tubos Aranda Villa de Aranda

Barça 35 – 25 Recoletas Atlético Valladolid

Sanicentro BM Guadalajara 29 – 35 Horneo Eón Alicante

Bathco BM Torrelavega 29 – 25 BM Logroño La Rioja

Barça, sólido en el liderato

El vigente campeón volvió a imponer su ley en el Palau Blaugrana con un claro 35-25 ante Atlético Valladolid, manteniendo un arranque perfecto con dos victorias en dos jornadas y el mejor balance goleador (+23).

Bidasoa y Granollers, firmes perseguidores

El Bidasoa Irun venció con solvencia en la pista del Puente Genil (30-36), mientras que el Granollers protagonizó un partidazo en León para imponerse al Abanca Ademar (36-39). Ambos suman también pleno de victorias y acompañan al Barça en lo más alto.

Primer triunfo para Caserío y Eón Alicante

El recién ascendido Caserío Ciudad Real celebró su primer triunfo en ASOBAL tras superar al REBI Cuenca (25-23). También se estrenó el Horneo Eón Alicante, que ganó a domicilio al BM Guadalajara (29-35).

Torrelavega y Ademar, protagonistas de la jornada

El Bathco BM Torrelavega se impuso al BM Logroño (29-25) en un partido intenso, confirmando su gran inicio de curso y colocándose en la cuarta plaza. Por su parte, Ademar León perdió en casa en un duelo espectacular ante Granollers pero mantiene sensaciones positivas.

Clasificación completa tras la Jornada 2

Barça – 4 pts (+23)

Irudek Bidasoa Irun – 4 pts (+13)

Fraikin BM Granollers – 4 pts (+8)

Bathco BM Torrelavega – 4 pts (+5)

Abanca Ademar León – 2 pts (+1)

Tubos Aranda Villa de Aranda – 2 pts (+1)

Recoletas Atlético Valladolid – 2 pts (0)

BM Logroño La Rioja – 2 pts (0)

Viveros Herol BM Nava – 2 pts (-3)

Caserío Ciudad Real – 2 pts (-5)

Horneo Eón Alicante – 2 pts (-7)

Bada Huesca – 2 pts (-7)

REBI Balonmano Cuenca – 0 pts (-3)

Frigoríficos del Morrazo – 0 pts (-5)

Sanicentro BM Guadalajara – 0 pts (-10)

Cajasol Ángel Ximénez Puente Genil – 0 pts (-11)

Máximos goleadores

Gonzalo Pérez Arce (Ademar León) – 20 goles

Ander Torrico (Horneo Eón Alicante) – 19 goles

Joao Guilherme Ribeiro (REBI Cuenca) – 16 goles

Marcos Fís Ballester (Granollers) – 14 goles

Sergi Franco Miró (Granollers) – 13 goles

📸 Balonmano Caserío Ciudad Real', 'Redacción SMC', '/news/legacy/15834.webp', '2025-09-23T09:20:56+00', '2025-09-23T09:20:56+00'),
  ('abc4463e-2964-553d-b285-fc5e1a1bf9ad', 'published', 'results', 'ES', null, 'es', 'Primera División Masculina Grupo F: resultados, clasificación y goleadores de la Jornada 1', 'La Primera División Masculina – Grupo F inició la temporada con una jornada inaugural marcada por la intensidad, los goles y varias victorias de peso. Cajasur CBM se colocó líder tras firmar la goleada más amplia, mientras que Melilla, Pan Moguer y BM Málaga también arrancaron con fuerza.', 'La Primera División Masculina – Grupo F alzó el telón con una primera jornada llena de intensidad, estrenos destacados y partidos muy disputados que ya dibujan las primeras tendencias de la competición.

El Cajasur CBM arrancó con paso firme tras imponerse con autoridad al BM Herencia (38-22), en un encuentro en el que los cordobeses mostraron su superioridad desde el inicio y firmaron la mayor diferencia de goles de la jornada.

Otro de los favoritos, el Melilla Ciudad del Deporte BM Virgen de la Victoria, también comenzó con triunfo sólido frente a BM Bolaños (37-29), confirmando su ambición de estar arriba desde el primer momento. En la misma línea, el Pan Moguer debutó con una clara victoria sobre Cajasol Sevilla BM Proin (33-24), dejando muy buenas sensaciones ante su afición.

El Aural Centros Auditivos BM Málaga también cumplió fuera de casa al superar al One Eden Colegio San Francisco de Asís Mijas (24-30), mientras que el Club Balonmano Cantera Sur se impuso en casa al Limobel BM Pozuelo de Calatrava (29-24).

Por su parte, el Dólmenes Antequera se llevó un valioso triunfo a domicilio frente a Helvetia Montequinto (25-29), y el ARS Palma del Río logró un ajustado 31-29 frente a Silbon Cordoplas La Salle en un derbi cordobés vibrante. La jornada se cerró con la victoria de Dypre BM Ciudad de Algeciras, que doblegó al BM Alarcos Ciudad Real (28-30) en un partido intenso y muy igualado.

Clasificación

Tras la primera fecha, Cajasur CBM lidera la tabla gracias a su amplia diferencia de goles, seguido de Pan Moguer y Melilla BM Virgen de la Victoria. En la zona baja, BM Herencia, Cajasol Sevilla BM Proin y BM Bolaños no pudieron estrenar su casillero de puntos.

Goleadores

En el apartado individual, Gonzalo Manuel Cervera (Dypre BM Ciudad de Algeciras) se colocó como máximo artillero con 13 tantos, seguido por Mario García (Cajasol Sevilla BM Proin) con 11. Antonio Pineda (Silbon Cordoplas La Salle) y Manuel Barrios (BM Alarcos Ciudad Real) completaron el podio de goleadores con 10 cada uno.

La competición no ha hecho más que empezar, pero la Jornada 1 ya dejó claro que el Grupo F será sinónimo de emoción y máxima igualdad.

📸 Melilla Ciudad del Deporte Balonmano Virgen de la Victoria', 'Redacción SMC', '/news/legacy/15830.webp', '2025-09-18T10:52:40+00', '2025-09-18T10:52:40+00'),
  ('a50f325b-f23f-5dcd-867a-c480b69364f9', 'published', 'results', 'ES', 'Primera Nacional', 'es', 'Primera Nacional Masculina Grupo B: resultados, clasificación y goleadores de la Jornada 1', 'La Primera Nacional Masculina Grupo B echó a andar con una primera jornada cargada de goles y emociones. El SDC Astander Astillero y el Bathco BM Torrelavega se estrenaron con contundencia, mientras que el BM Caja Rural de Zamora también cumplió a domicilio. Además, la igualdad fue protagonista en partidos como el empate entre BM Pinto y Ademar León o el ajustado triunfo del Royal Premium Gijón en Covadonga.', 'La Primera Nacional Masculina – Grupo B comenzó con una primera jornada vibrante en la que no faltaron los goles, las victorias ajustadas y las confirmaciones de algunos favoritos al ascenso.

El SDC Astander Astillero debutó con un gran triunfo frente a SAFA Madrid (41-34), en un encuentro de ritmo frenético y mucho acierto ofensivo. Rubén Carvajal fue el gran protagonista con 13 goles, colocándose como máximo anotador de la jornada.

El BM Caja Rural de Zamora cumplió a domicilio ante el Clinisord Maravillas (25-30), dejando buenas sensaciones en su estreno liguero.

El duelo entre el Grupo Egido BM Pinto y el Universidad de León Ademar acabó en tablas (34-34), demostrando la igualdad que se espera en este grupo desde la primera jornada.

En un final de infarto, el Segura e Hijos BM Sanse superó por la mínima al Caja Viva – BM Camargo (32-31), sumando sus dos primeros puntos en casa.

Uno de los equipos más sólidos del estreno fue el Bathco BM Torrelavega, que se impuso con contundencia al Congesa XXI Ciudad de Salamanca (38-26), confirmando su candidatura a estar en la parte alta.

El Horizonte Atlética también debutó con victoria clara ante el Lafuente Pereda Ciudad de Santander (25-21), aprovechando su fortaleza defensiva.

El Auto-Center Principado y el Recoletas Arroyo Cabero ofrecieron un partido igualado que terminó en empate (27-27), dejando a ambos conjuntos con un punto.

Por último, el Royal Premium Gijón se llevó una trabajada victoria en la pista del Real Grupo Cultura Covadonga(25-26), en uno de los choques más equilibrados de la jornada.

Clasificación tras la Jornada 1 – Primera Nacional Grupo B

• Bathco BM Torrelavega – 2 pts (+12)

• SDC Astander Astillero – 2 pts (+7)

• BM Caja Rural de Zamora – 2 pts (+5)

• Horizonte Atlética – 2 pts (+4)

• Segura e Hijos BM Sanse – 2 pts (+1)

• Royal Premium Gijón – 2 pts (+1)

• Grupo Egido BM Pinto – 1 pto (0)

• Universidad de León Ademar – 1 pto (0)

• Recoletas Arroyo Cabero – 1 pto (0)

• Auto-Center Principado – 1 pto (0)

• Caja Viva BM Camargo – 0 pts (-1)

• Real Grupo Cultura Covadonga – 0 pts (-1)

• Lafuente Pereda Ciudad de Santander – 0 pts (-4)

• Clinisord Maravillas – 0 pts (-5)

• SAFA Madrid – 0 pts (-7)

• Congesa XXI Ciudad de Salamanca – 0 pts (-12)

Máximos goleadores de la Jornada 1 – Grupo B

• Rubén Carvajal (SDC Astander Astillero) – 13 goles

• Alejandro Pereiro (SAFA Madrid) – 11 goles

• Pedro López (Universidad de León Ademar) – 11 goles

• Jesús Chagartegui (Caja Viva BM Camargo) – 9 goles

• Santiago Baronetto (Auto-Center Principado) – 9 goles

Conclusión

La Primera Nacional Masculina Grupo B comenzó con victorias de peso para Astillero, Bathco Torrelavega y Zamora, además de partidos ajustados que evidencian la igualdad del grupo. En el plano individual, Rubén Carvajal brilló con 13 tantos para liderar la tabla de goleadores.

📸 Javier Bárcena (Asociación Atlética Avilesina)', 'Redacción SMC', '/news/legacy/15827.webp', '2025-09-17T11:42:00+00', '2025-09-17T11:42:00+00'),
  ('8338c7a6-9861-5ebd-9281-bc060dbaa7d4', 'published', 'results', 'ES', 'Primera Nacional', 'es', 'Primera Nacional Masculina Grupo A: resultados, clasificación y goleadores de la Jornada 1', 'La Primera Nacional Masculina Grupo A arrancó con una primera jornada llena de emoción, donde equipos como Valinox Novás, Culleredo y Teucro comenzaron con paso firme, mientras que otros como Luceros y Reconquista de Vigo lograron victorias ajustadas en partidos decididos por pequeños detalles. La igualdad y los goles fueron protagonistas en un inicio que promete una temporada vibrante.', 'La Primera Nacional Masculina – Grupo A arrancó con una primera jornada cargada de emoción, intensidad y varias victorias que ya empiezan a marcar el pulso de la competición. Los equipos favoritos cumplieron con solvencia, aunque también hubo margen para la igualdad y algún final de infarto.

Resultados destacados de la Jornada 1

El Valinox Novás se estrenó con autoridad superando al Sermarther Ciudad de Tacoronte (36-20). Los gallegos dejaron claro que quieren ser protagonistas desde el inicio, firmando la victoria más amplia de la fecha.

También contundente estuvo el BM Culleredo, que se impuso al BM Ribeiro Rodosa Ourense Provincia Termal (37-30) en un duelo ofensivo con ritmo alto y alternativas en el marcador hasta los últimos minutos.

El Lirón Teucro 80 Aniversario debutó con triunfo sólido frente al BM Porriño (31-24), mostrando pegada y equilibrio en defensa.

Por su parte, el Bueu Atlético Balonmán arrancó con buen pie venciendo al Gáldar Gran Canaria (35-30), en un partido que se rompió en la segunda parte a favor de los locales.

El BM Lanzarote Ciudad de Arrecife logró un ajustado pero valioso triunfo en la pista del Calvo Xiria (30-32), dejando a los gallegos sin premio pese a su esfuerzo.

El Disiclín Balonmán Lalín también salió reforzado de su visita al Saepplast BM Cañiza (24-26), en un derbi gallego cargado de intensidad.

En un choque de máxima igualdad, el Automanía Luceros derrotó por la mínima al Granitos Ibéricos Carballal (30-29), estrenándose con dos puntos de oro.

Finalmente, el Balonmano Reconquista de Vigo logró imponerse al Balonmano Ingenio (34-33) en el encuentro más emocionante de la jornada, decidido en los instantes finales.

Clasificación tras la Jornada 1 – Primera Nacional Grupo A

Valinox Novás – 2 pts (+16)

BM Culleredo – 2 pts (+7)

Lirón Teucro 80 Aniversario – 2 pts (+7)

Bueu Atlético Balonmán – 2 pts (+5)

BM Lanzarote Ciudad de Arrecife – 2 pts (+2)

Disiclín Balonmán Lalín – 2 pts (+2)

Balonmano Reconquista de Vigo – 2 pts (+1)

Automanía Luceros – 2 pts (+1)

Balonmano Ingenio – 0 pts (-1)

Granitos Ibéricos Carballal – 0 pts (-1)

Calvo Xiria – 0 pts (-2)

Saeplast BM Cañiza – 0 pts (-2)

Gáldar Gran Canaria – 0 pts (-5)

BM Ribeiro Rodosa Ourense Provincia Termal – 0 pts (-7)

BM Porriño – 0 pts (-7)

Sermarther Ciudad de Tacoronte – 0 pts (-16)

Goleadores de la Jornada 1 – Primera Nacional Grupo A

Iago Iglesias (Automanía Luceros) – 13 goles

André de Moura (Balonmano Reconquista de Vigo) – 11 goles

Mauro Jaureguiberry (BM Lanzarote Ciudad de Arrecife) – 10 goles

Diego Rodríguez (Granitos Ibéricos Carballal) – 10 goles

Iago Vidal (Lirón Teucro 80 Aniversario) – 10 goles

Conclusión

La Primera Nacional Masculina Grupo A comienza fuerte, con favoritos como Valinox Novás, Lanzarote y Teucro imponiendo su ley desde la primera jornada, mientras que la tabla de goleadores también empieza a perfilar a jugadores decisivos como Iago Iglesias Marchena (Luceros), máximo anotador del debut.', 'Redacción SMC', '/news/legacy/15824.webp', '2025-09-16T09:34:22+00', '2025-09-16T09:34:22+00'),
  ('22c128b9-a86c-54ee-91a3-78c661dd2f2b', 'published', 'results', 'ES', 'División de Honor Plata', 'es', 'División de Honor Plata Masculina: resultados y resumen de la jornada inaugural', 'La División de Honor Plata Masculina levantó el telón con una jornada inaugural repleta de goles, igualdad y victorias de peso. El Trasmapi Ibiza HC Eivissa firmó la goleada de la fecha en Soria, mientras que Barça Atlètic, Burgos, Anaitasuna y Agustinos Alicante también comenzaron con paso firme. La igualdad se vivió en Oviedo, donde el Confia Base y el Sinfín Santander repartieron puntos.', 'La División de Honor Plata Masculina vivió una jornada inaugural intensa, marcada por resultados abultados, partidos igualados y confirmaciones de los aspirantes al ascenso.

El Trasmapi UD Ibiza HC Eivissa dejó una de las actuaciones más contundentes de la jornada tras imponerse con claridad al Balonmano Soria (29-40). El conjunto balear mostró pegada ofensiva y un ritmo que el cuadro soriano no pudo contener.

También empezó con fuerza el Barça Atlètic, que se llevó la victoria de Málaga frente al Trops (30-36). Los azulgranas dominaron el segundo tiempo para certificar un estreno solvente.

La igualdad se reflejó en Oviedo, donde el Confia Base Oviedo y el Blendio Sinfín Santander firmaron tablas (30-30) en un partido muy competido hasta el último ataque.

El UBU San Pablo Burgos no dio opción al BM Servigroup Benidorm (31-19) en un encuentro donde la solidez defensiva y la eficacia en el lanzamiento fueron determinantes para los burgaleses.

En un duelo disputado, el Attica 21 Hotels OAR Coruña asaltó la pista del Club Cisne Colegio Los Sauces (26-28), confirmando su ambición en esta temporada.

El Fertiberia Puerto Sagunto cumplió en casa superando al Balonmano Proin Sevilla (28-24) en un choque en el que supo manejar la renta en los minutos finales.

El Anaitasuna también debutó con victoria, imponiéndose al BM Contazara Zaragoza (32-28) en Pamplona, gracias a un segundo tiempo de mayor intensidad.

Por último, el Fundación Agustinos Alicante logró un sólido triunfo ante el Balonmano Alcobendas (30-21), mostrando un juego coral que ilusiona a su afición.

Resultados de la Jornada – División de Honor Plata Masculina

BM Soria 29 – 40 Trasmapi UD Ibiza HC Eivissa

Trops Málaga 30 – 36 Barça Atlètic

Confia Base Oviedo 30 – 30 Blendio Sinfín Santander

UBU San Pablo Burgos 31 – 19 BM Servigroup Benidorm

Club Cisne Colegio Los Sauces 26 – 28 Attica 21 Hotels OAR Coruña

Fertiberia Puerto Sagunto 28 – 24 Balonmano Proin Sevilla

Anaitasuna 32 – 28 BM Contazara Zaragoza

Fundación Agustinos Alicante 30 – 21 Balonmano Alcobendas', 'Redacción SMC', '/news/legacy/15814.webp', '2025-09-15T11:51:57+00', '2025-09-15T11:51:57+00'),
  ('8a90e586-d4c9-518b-ab67-6ecc03db14aa', 'published', 'national_teams', 'ES', 'Liga Guerreras Iberdrola', 'es', 'Liga Guerreras Iberdrola: resultados y resumen de la Jornada 3', 'La tercera jornada de la Liga Guerreras Iberdrola volvió a dejar una competición igualada y llena de emoción, con empates, victorias ajustadas y duelos de alto nivel. El Bera Bera defendió su condición de campeón superando al Rocasa, mientras que equipos como Elche, Granollers y Mecalia Atlético Guardés firmaron triunfos clave para afianzarse en la zona alta de la clasificación.', 'La tercera jornada de la Liga Guerreras Iberdrola volvió a demostrar la enorme competitividad de la competición, con empates, partidos ajustados y victorias de gran valor para equipos que buscan consolidarse en la parte alta de la clasificación.

El duelo más vibrante se vivió en Málaga, donde el Costa del Sol Málaga y el Caja Rural Aula Valladolid firmaron tablas (26-26). Fue un partido de alternativas constantes en el que ninguno de los dos conjuntos logró abrir brecha definitiva, reflejando la igualdad de sus aspiraciones.

Por la mínima se resolvió también el encuentro entre Replasa Beti-Onak y Conservas Orbe BM Porriño (24-25). El conjunto gallego supo resistir en un final agónico y se llevó dos puntos fundamentales a domicilio.

El Atticgo BM Elche volvió a mostrar solidez en defensa y venció al Cicar Lanzarote Ciudad de Arrecife (19-23), confirmando su buen inicio de curso y dejando al conjunto canario sin premio pese a su esfuerzo.

El vigente campeón, Super Amara Bera Bera, se impuso al Rocasa Gran Canaria (30-27) en uno de los choques más esperados de la jornada. Las donostiarras tiraron de experiencia para asegurar la victoria en un duelo de alto nivel que refuerza sus aspiraciones de repetir título.

En Logroño, el Mecalia Atlético Guardés sorprendió al Grafometal Sporting La Rioja (19-26) con una actuación sólida y eficaz, logrando un triunfo a domicilio que les impulsa en la clasificación.

También sonrió el KH-7 BM. Granollers, que se impuso al C.BM. Morvedre (31-28) en un encuentro ofensivo y abierto, donde el acierto local en los momentos decisivos resultó clave.

Por último, el Elda Prestigio y el Zonzamas Plus Car Lanzarote repartieron puntos (24-23) en un partido muy igualado que se decidió en los últimos segundos y que deja a ambos equipos con sensaciones positivas de cara a las próximas jornadas.', 'Redacción SMC', '/news/legacy/15811.webp', '2025-09-15T11:44:39+00', '2025-09-15T11:44:39+00'),
  ('e461ebce-4dd4-559b-bb12-c824f6d22fc7', 'published', 'other', 'ES', 'Liga ASOBAL', 'es', 'Arrancó la Liga Nexus ASOBAL', 'La Liga Nexus ASOBAL 2025/26 levantó el telón con una primera jornada marcada por la autoridad del Barça en su estreno y la solidez de equipos como Bidasoa Irun, Granollers, Ademar León y Valladolid. La emoción no faltó en un fin de semana que dejó duelos vibrantes, como el ajustado triunfo del Bathco Torrelavega en Cuenca.', 'La Liga Nexus ASOBAL echó a rodar este fin de semana con una primera jornada que dejó espectáculo, intensidad y varios encuentros decididos por pequeños detalles. El vigente campeón, el Barça, comenzó su andadura con autoridad, mientras que otros aspirantes mostraron su fortaleza en duelos muy competidos.

Irudek Bidasoa Irun fue uno de los equipos más sólidos del estreno, imponiéndose con claridad al Caserío Ciudad Real(32-25). El conjunto irundarra dominó de principio a fin y dejó claro que quiere estar en la pelea por los puestos altos.

En otro de los grandes choques de la jornada, el Fraikin BM. Granollers se llevó un trabajado triunfo ante el Ángel Ximénez Puente Genil (38-33), en un encuentro de ritmo trepidante en el Palau d’Esports que se decidió en los minutos finales gracias al empuje ofensivo vallesano.

El Abanca Ademar León logró vencer a domicilio al Frigoríficos del Morrazo (25-29). Los leoneses tiraron de experiencia en los momentos clave y se llevaron dos puntos valiosos en una cancha siempre complicada.

En Aranda, el Tubos Aranda Villa de Aranda superó al Viveros Herol BM. Nava (29-25) en un derbi castellano con gran ambiente en las gradas y un tramo final en el que los locales supieron mantener la ventaja.

El Recoletas Atlético Valladolid debutó con victoria en casa ante el Bada Huesca (35-25). Los pucelanos firmaron un encuentro muy completo en ataque y defensa, cerrando un marcador contundente que les llena de confianza.

Por su parte, el Barça arrancó la temporada tal y como terminó la pasada: ganando con solvencia. Los blaugranas se impusieron en la pista del Horneo Eón Alicante (24-37), mostrando su profundidad de plantilla y pegada ofensiva.

El BM. Logroño La Rioja también sumó sus primeros puntos al derrotar al BM. Guadalajara (34-30), en un duelo de alternativas que terminó decantándose para los riojanos gracias a su mayor acierto en los momentos decisivos.

Por último, el Bathco BM. Torrelavega se llevó un triunfo ajustado en Cuenca frente al Rebi Balonmano Cuenca (27-28). Fue uno de los partidos más vibrantes de la jornada, decidido por un solo gol en un final no apto para cardíacos.

Resultados de la jornada 1 – Liga Nexus ASOBAL

Irudek Bidasoa Irun 32 – 25 Caserío Ciudad Real

Fraikin BM. Granollers 38 – 33 Ángel Ximénez Puente Genil

Frigoríficos del Morrazo 25 – 29 Abanca Ademar León

Tubos Aranda Villa de Aranda 29 – 25 Viveros Herol BM. Nava

Recoletas Atlético Valladolid 35 – 25 Bada Huesca

Horneo Eón Alicante 24 – 37 Barça

BM. Logroño La Rioja 34 – 30 BM. Guadalajara

Rebi Balonmano Cuenca 27 – 28 Bathco BM. Torrelavega', 'Redacción SMC', '/news/legacy/15808.webp', '2025-09-15T11:38:51+00', '2025-09-15T11:38:51+00'),
  ('1a26df4a-44c9-537a-bad7-22253af5dce6', 'published', 'results', 'ES', 'Competición europea', 'es', 'El Barça debuta con victoria en la Jornada 1 de la EHF Champions League 2025/26', 'La EHF Champions League 2025/26 comenzó con espectáculo en la jornada inaugural. El Barça cumplió en su estreno venciendo al GOG (37-32), mientras que Magdeburgo sorprendió al PSG y Kielce, Füchse y Aalborg confirmaron su fortaleza.', 'a EHF Champions League 2025/26 ya está en marcha. La primera jornada de la fase de grupos dejó grandes partidos, triunfos de los favoritos y alguna sorpresa, con el FC Barcelona como único representante español, que debutó con victoria en el Palau Blaugrana.

Resultados de la Jornada 1

Barça 37–32 GOG

HBC Nantes 34–40 Füchse Berlin

Industria Kielce 38–27 Kolstad Handball

OTP Bank Pick Szeged 33–34 Orlen Wisla Plock

Eurofarm Pelister 25–23 HC Zagreb

SC Magdeburg 37–31 PSG

Aalborg Håndbold 32–28 Veszprém

Dinamo Bucarest 30–33 Sporting CP

Un debut convincente del Barça

El FC Barcelona abrió su participación con un triunfo trabajado frente al GOG danés (37–32). Los azulgrana marcaron el ritmo del partido desde el inicio, apoyados en una defensa sólida y el acierto ofensivo en los momentos clave.

Con este resultado, el equipo dirigido por Carlos Ortega confirma que sigue siendo uno de los grandes favoritos para alcanzar la Final Four de Colonia.

Kielce, Füchse y Aalborg firman victorias de peso

Entre los marcadores más destacados, el Industria Kielce no tuvo problemas para vencer al Kolstad noruego (38–27), mientras que el Füchse Berlin dio un golpe de autoridad en la pista del Nantes (34–40).

En Dinamarca, el Aalborg Håndbold se impuso a un duro rival como el Veszprém (32–28), reforzando sus aspiraciones de estar entre los mejores.

Magdeburgo tumba al PSG

Uno de los grandes resultados de la jornada fue la victoria del SC Magdeburg frente al Paris Saint-Germain (37–31). El conjunto alemán mostró un nivel altísimo y confirmó que será un rival a tener muy en cuenta.

Sporting CP brilla en Bucarest

El Sporting CP también comenzó con buen pie al imponerse al Dinamo Bucarest (30–33), demostrando la fortaleza del balonmano portugués en Europa.', 'Redacción SMC', '/news/legacy/15802.webp', '2025-09-12T09:46:52+00', '2025-09-12T09:46:52+00'),
  ('a9d7170a-860b-5e92-aeb5-71325b0cee15', 'published', 'results', 'ES', 'Liga ASOBAL', 'es', 'La Liga Nexus Energía ASOBAL 2025/26 levanta el telón con una primera jornada apasionante', 'La Liga Nexus Energía ASOBAL 2025/26 ya está aquí. El campeonato de referencia del balonmano masculino español inicia una nueva temporada con una primera jornada que promete emoción, intensidad y grandes duelos en cada pabellón.', 'El arranque tendrá lugar el viernes 12 de septiembre, con un partido de máxima expectación en el Polideportivo Artaleku. El Irudek Bidasoa Irun recibe al Caserío Ciudad Real (20:30h), en un duelo que mide la solidez del conjunto vasco ante un recién ascendido con hambre de sorprender. Antes, a las 19:00h, el Fraikin BM Granollersdebutará en el Palau d’Esports frente al Ángel Ximénez–Puente Genil, un choque siempre igualado.

El sábado 13 será jornada grande con tres partidos destacados. El BM Logroño La Rioja se medirá en casa al BM Guadalajara (17:15h) para abrir la tarde, seguido por el enfrentamiento entre el Rebi BM Cuenca y el Bathco BM Torrelavega (18:45h) en un clásico de intensidad castellano-manchega. La jornada sabatina culminará en el Pabellón Municipal Pitiu Rochel, donde el Horneo Eón Alicante recibirá al Barça (20:15h), vigente campeón y gran favorito al título.

El domingo 14 cerrará la jornada inaugural con tres encuentros de enorme interés. El Recoletas Atlético Valladolid se enfrentará al Bada Huesca en Huerta del Rey (12:30h), mientras que por la tarde se disputará el esperado derbi entre el Frigoríficos del Morrazo y el ABANCA Ademar León (18:00h). El telón bajará en el Pabellón Santiago Manguán, donde el Tubos Aranda Villa de Aranda recibirá al Viveros Herol BM Nava (19:00h), en un choque con sabor a rivalidad local.

La Liga Nexus Energía ASOBAL 2025/26 comienza con todos los ingredientes: favoritos que quieren reafirmar su poderío, aspirantes decididos a dar la sorpresa y pabellones listos para vivir un nuevo año de pasión por el balonmano.', 'Redacción SMC', '/news/legacy/15753.webp', '2025-09-08T12:23:52+00', '2025-09-08T12:23:52+00'),
  ('7474df82-f879-566b-a8f6-6af7c52d2313', 'published', 'other', 'ES', null, 'es', 'Super Amara Bera Bera conquista su tercera Supercopa Ibérica', 'Exhibición del Super Amara Bera Bera en Pamplona: 38–21 al Benfica y tercer título consecutivo de la Supercopa Ibérica para el club donostiarra.', 'El Super Amara Bera Bera volvió a demostrar por qué es el gran referente del balonmano femenino en la península al proclamarse campeón de la Supercopa Ibérica por tercera vez consecutiva. El conjunto donostiarra se impuso con claridad al SL Benfica por 38–21 en el Pabellón Anaitasuna de Pamplona, firmando una actuación tan contundente como histórica.

El equipo dirigido por Imanol Álvarez salió decidido desde el primer minuto. Con un parcial inicial de 10–1, las guipuzcoanas marcaron el rumbo del encuentro y dejaron sin opciones a un Benfica superado por la intensidad defensiva y la velocidad en ataque de las campeonas. Al descanso, el marcador ya reflejaba un 19–10 que dejaba prácticamente sentenciada la final.

La segunda parte fue una confirmación del dominio azul, que no bajó el ritmo en ningún momento. Con una defensa sólida y un ataque coral, Bera Bera fue ampliando la ventaja hasta alcanzar el 38–21 definitivo. En ese despliegue sobresalió la figura de Carmen Arroyo, elegida MVP de la final, además de jugadoras como Elena Amores y Lyndie Tchaptchet, muy efectivas en ataque, y la guardameta Nicole Wiggins, que volvió a ser clave bajo palos.

Con este triunfo, Bera Bera suma ya tres Supercopas Ibéricas consecutivas (2023, 2024 y 2025), confirmando su hegemonía en una competición que enfrenta a los mejores equipos de España y Portugal. El club donostiarra no solo acumula títulos, sino que reafirma un proyecto deportivo sólido, con una plantilla que combina talento, experiencia y ambición.

El próximo reto para las campeonas será el regreso a la Liga Guerreras Iberdrola, con una exigente visita a Elche el próximo miércoles, en un duelo que se podrá seguir en directo por Teledeporte.

El dominio mostrado en Pamplona consolida al Super Amara Bera Bera como uno de los equipos más poderosos de Europa y abre un nuevo capítulo en su historia dorada.', 'Redacción SMC', '/news/legacy/15750.webp', '2025-09-06T12:12:38+00', '2025-09-06T12:12:38+00'),
  ('f15d17b5-1f1e-58d4-8cc6-418e0e07e11a', 'published', 'other', 'ES', null, 'es', 'III Supercopa Ibérica Femenina: la élite del balonmano arranca hoy en Pamplona', 'Hoy, 5 de septiembre de 2025, arranca la tercera edición de la Supercopa Ibérica Femenina, que se celebrará en el Pabellón Anaitasuna de Pamplona y reunirá a los mejores clubes de España y Portugal en un torneo que marca el inicio oficial de la temporada.', 'La ciudad de Pamplona se viste de gala para acoger desde hoy la III Supercopa Ibérica Femenina de balonmano, un torneo que en apenas tres ediciones se ha consolidado como una de las grandes citas internacionales del inicio de temporada. El Pabellón Anaitasuna será el escenario donde los mejores equipos de España y Portugal midan fuerzas en busca del primer título del curso.

El formato repite el esquema habitual con dos semifinales en la jornada inaugural y la disputa del tercer puesto y la gran final el sábado 6 de septiembre. A las 18:15 horas abrirán el torneo el Super Amara Bera Bera, vigente campeón de la Liga Guerreras Iberdrola, frente al Madeira SAD, subcampeón de la Copa de Portugal. Más tarde, a las 20:30 horas, el turno será para el Replasa Beti-Onak, finalista de la Copa de la Reina, que se enfrentará al SL Benfica, campeón de la liga lusa.

Los vencedores de ambos duelos se verán las caras en la gran final del sábado a las 20:00 horas, mientras que los perdedores jugarán previamente, a las 17:45, por la tercera plaza. Todos los encuentros podrán seguirse en directo a través de Teledeporte y RTVE Play, garantizando así la máxima difusión de un evento que continúa impulsando el crecimiento y la visibilidad del balonmano femenino.

La cita llega además acompañada de un marco especial: la Gala Nacional del Balonmano Femenino, que tendrá lugar hoy en el Palacio de Congresos Baluarte y en la que se reconocerá a las grandes protagonistas de la temporada pasada. Una antesala perfecta para un torneo que promete emoción, intensidad y espectáculo, con Pamplona como epicentro del balonmano ibérico.', 'Redacción SMC', '/news/legacy/15747.webp', '2025-09-05T08:43:38+00', '2025-09-05T08:43:38+00'),
  ('479bf04a-7e76-51ff-a8a7-3e9cc1e40e7c', 'published', 'national_teams', 'ES', 'Liga Guerreras Iberdrola', 'es', 'Jornada 2 de la Liga Guerreras Iberdrola', 'La segunda fecha de la Liga Guerreras Iberdrola 2025/26 volvió a dejar espectáculo y partidos de gran nivel', 'Resultados completos de la segunda jornada

Rocasa Gran Canaria 30–17 Grafometal Sporting La Rioja

CBM Morvedre 27–24 Zonzamas Plus Car Lanzarote

Caja Rural Aula Valladolid 20–33 Replasa Beti-Onak

Costa del Sol Málaga 28–24 Elda Prestigio

Conservas Orbe Porriño 31–14 San José Obrero

Mecalia Atlético Guardés 23–22 KH-7 BM Granollers

Atticgo BM Elche – Super Amara Bera Bera (se disputará el 10 de septiembre)

Resumen de la jornada

La segunda fecha de la Liga Guerreras Iberdrola 2025/26 volvió a dejar espectáculo y partidos de gran nivel:

En Gran Canaria, el Rocasa dominó de principio a fin y superó al Grafometal Sporting La Rioja (30–17).

El CBM Morvedre firmó un trabajado triunfo ante el Zonzamas Car Lanzarote (27–24) en un duelo muy parejo.

El Replasa Beti-Onak protagonizó una de las grandes victorias de la jornada al imponerse en Valladolid al Aula(20–33).

En Málaga, el Costa del Sol se impuso al Elda Prestigio (28–24) gracias a su intensidad defensiva y a la seguridad bajo palos de Merche Castellanos.

El Conservas Orbe Porriño brilló en casa con una victoria contundente sobre el San José Obrero (31–14), mostrando una gran fortaleza ofensiva.

El gran derbi gallego en A Sangriña fue para el Mecalia Atlético Guardés, que derrotó por la mínima al KH-7 BM Granollers (23–22) en un final no apto para cardíacos.

La jornada se cerrará el 10 de septiembre, cuando el Atticgo BM Elche reciba al Super Amara Bera Bera, un duelo directo entre dos aspirantes a la parte alta de la clasificación.', 'Redacción SMC', '/news/legacy/15735.webp', '2025-09-04T14:20:54+00', '2025-09-04T14:20:54+00'),
  ('ae2d6148-4c2e-5320-9520-108615cbc9c3', 'published', 'national_teams', 'ES', 'Liga Guerreras Iberdrola', 'es', 'Primera jornada Liga Guerreras Iberdrola 2025: resultados', 'La Liga Guerreras Iberdrola 2025/26 arrancó con 244 goles, cinco triunfos visitantes, dos victorias locales y un empate en la jornada inaugural.', 'La temporada 2025/26 de la Liga Guerreras Iberdrola comenzó este fin de semana dejando espectáculo, igualdad y algún que otro resultado inesperado. En los siete partidos disputados se anotaron un total de 244 goles, con un claro dominio visitante: cinco triunfos a domicilio, dos victorias locales y un empate muy trabajado en tierras navarras.

El estreno dejó patente el alto nivel competitivo de la competición y la ilusión con la que los equipos afrontan una campaña que promete ser apasionante.

Resultados de la jornada 1:

KH-7 Granollers 29 – 32 Rocasa Gran Canaria

Elda Prestigio 32 – 24 BM Morvedre

Grafometal Sporting La Rioja 13 – 19 Atticgo Bm Elche

Super Amara Bera Bera 35 – 20 Conservas Orbe Porriño

• Cicar Lanzarote Ciudad De Arrecife 22 – 27 BM Aula Valladolid

Replasa Beti-Onak 23 – 23 Costa del Sol Málaga

Zonzamas Plus Car Lanzarote 23 – 28 Mecalia Atletico Guardés

Balance de la jornada

El Rocasa Gran Canaria protagonizó uno de los grandes estrenos al imponerse en Granollers, mostrando solidez en todas sus líneas. Entre los equipos locales, destacaron Elda Prestigio, que firmó una clara victoria frente al Morvedre, y el vigente campeón Super Amara Bera Bera, que arrancó con una trabajada victoria en casa sustentada en su defensa.

El duelo más igualado se vivió en Navarra, donde Beti-Onak y Costa del Sol Málaga firmaron tablas en un partido trepidante. También sobresalió el triunfo del recién ascendido Lobas Oviedo, que sorprendió al Elche en su pista.

En los otros encuentros, Atticgo Elche y Aula Valladolid lograron sumar dos puntos muy valiosos como visitantes, en un inicio de temporada que ya refleja la igualdad que se espera a lo largo del curso.', 'Redacción SMC', '/news/legacy/15733.webp', '2025-09-01T10:01:39+00', '2025-09-01T10:01:39+00'),
  ('1571f200-63b9-56ed-af71-02f1f02830ab', 'published', 'other', 'ES', null, 'es', 'El Barça conquista la Supercopa Ibérica', 'El FC Barcelona reafirmó su dominio absoluto en la Supercopa Ibérica al alzar el título por cuarta edición consecutiva. En una final dramática, superaron al Sporting CP por 35-34 tras un empate 31-31 en el tiempo reglamentario y una emocionante tanda de penaltis', 'El FC Barcelona volvió a escribir una página dorada en la historia del balonmano al proclamarse campeón de la Supercopa Ibérica 2025, derrotando al Sporting CP por 35-34 en una final vibrante que se resolvió desde la línea de siete metros.

El encuentro estuvo marcado por la igualdad de principio a fin. El conjunto portugués llegó a los minutos finales con ventaja (29-31), pero los azulgranas supieron reaccionar en los momentos de mayor presión. Un gol decisivo de Timothey N’Guessan permitió igualar el marcador (31-31) y forzar la tanda de penaltis.

En esa lotería final emergió la figura de Viktor Hallgrimsson, que detuvo el último lanzamiento de Carlos Álvarez y selló así la cuarta Supercopa Ibérica consecutiva para los culés. Con esta victoria, el Barça mantiene su hegemonía en la competición, siendo hasta ahora el único campeón desde su creación en 2022.

El pabellón de Matosinhos fue testigo de un duelo de altísimo nivel, en el que tanto el Barça como el Sporting demostraron por qué son dos de los clubes más potentes del panorama europeo. Sin embargo, la sangre fría y la experiencia blaugrana volvieron a marcar la diferencia en el momento decisivo.

Con este nuevo título, el FC Barcelona arranca la temporada 2025/26 con las mejores sensaciones posibles, reafirmando su condición de referente absoluto en el balonmano ibérico y europeo.', 'Redacción SMC', '/news/legacy/15729.webp', '2025-08-31T09:42:35+00', '2025-08-31T09:42:35+00'),
  ('fcb192f5-4094-5362-9c24-39a7dfce953d', 'published', 'results', 'ES', null, 'es', 'FC Barcelona y Sporting CP se citan en la final de la Supercopa Ibérica 2025', 'El Barça derrotó al Porto (28-25) y el Sporting pasó por encima de Ademar León (42-27) para alcanzar la gran final en Matosinhos', 'La Supercopa Ibérica de balonmano 2025 ya conoce a sus finalistas. Este sábado se disputaron en Matosinhos (Portugal) las semifinales del torneo, con dos choques vibrantes que dejaron como vencedores a FC Barcelona y Sporting CP, que se verán las caras mañana en la gran final.

Barça 28–25 Porto: experiencia y control azulgrana

En la primera semifinal, el FC Barcelona se impuso al FC Porto por 28-25 en un encuentro donde los culés llevaron la iniciativa durante gran parte del choque. Pese a los intentos del conjunto portugués por remontar, la solidez azulgrana y su acierto en los minutos finales fueron determinantes para certificar el pase a la final.

Sporting 42–27 Ademar León: exhibición lisboeta

El segundo duelo de la jornada enfrentó al Sporting CP con el Abanca Ademar León. El equipo lisboeta fue un vendaval desde el inicio, imponiendo un ritmo altísimo que desarboló al cuadro leonés. El marcador final de 42-27 reflejó la superioridad del conjunto portugués, que jugará el título en casa.

Final de la Supercopa Ibérica 2025: Barça vs Sporting

Tras los resultados de semifinales, la gran final será un auténtico choque de titanes:

📅 Domingo, 31 de agosto de 2025

⏰ 17:30 h (hora peninsular española)

📺 En directo por @teledeporte y @rtveplay

El FC Barcelona buscará reafirmar su hegemonía continental, mientras que el Sporting CP tratará de hacer historia levantando el título ante su afición en Matosinhos.

👉 Sigue toda la actualidad de la Supercopa Ibérica 2025 y del mundo del balonmano en nuestra web.', 'Redacción SMC', '/news/legacy/15725.webp', '2025-08-30T19:27:10+00', '2025-08-30T19:27:10+00'),
  ('b4975294-f766-570a-b9b1-93c554efec00', 'published', 'national_teams', 'ES', 'Liga Guerreras Iberdrola', 'es', 'La Liga Guerreras Iberdrola 2025/26 arranca hoy con intensos duelos', 'La temporada 2025/26 de la Liga Guerreras Iberdrola, máxima categoría del balonmano femenino español, arranca oficialmente hoy, 30 de agosto de 2025, con una jornada inaugural cargada de enfrentamientos apasionantes', 'Los duelos programados para dar el pistoletazo de salida son:

Replasa Beti-Onak vs Costa del Sol Málaga

Super Amara Bera Bera vs Conservas Orbe Zendal Porriño

KH-7 BM Granollers vs Rocasa Gran Canaria

CICAR Lanzarote Ciudad de Arrecife vs Caja Rural Aula Valladolid

Grafometal Sporting La Rioja vs AtticGo Elche

Zonzamas Plus Car Lanzarote vs Mecalia Atlético Guardés

Elda Prestigio vs Balonmano Morvedre', 'Redacción SMC', '/news/legacy/15721.webp', '2025-08-30T12:55:04+00', '2025-08-30T12:55:04+00'),
  ('f8b182f0-b196-523d-9490-e2a32379c653', 'published', 'other', 'ES', null, 'es', 'Supercopa Ibérica 2025: fechas, sede y equipos participantes', 'La Supercopa Ibérica masculina 2025 se jugará en Matosinhos los días 30 y 31 de agosto con Barça, Ademar León, Sporting CP y Porto.', 'La Supercopa Ibérica masculina de balonmano 2025 se disputará en Matosinhos (Portugal) los próximos 30 y 31 de agosto, consolidándose como uno de los torneos de referencia en el calendario de pretemporada.

El campeonato reunirá a cuatro gigantes de la península:

Barça, tricampeón de las ediciones anteriores.

Abanca Ademar León, como representante español junto a los azulgranas.

Sporting CP, histórico del balonmano portugués.

FC Porto, rival clásico y aspirante al título.

El formato será nuevamente de Final Four, con dos semifinales el sábado 30 y la gran final, junto al partido por el tercer puesto, el domingo 31.

Horarios oficiales de la Supercopa Ibérica 2025

Sábado, 30 de agosto

14:30 h – Semifinal: Barça vs FC Porto

17:30 h – Semifinal: Sporting CP vs Abanca Ademar León

Domingo, 31 de agosto

14:30 h – Partido por el 3.º puesto

17:30 h – Gran final

La cita en Matosinhos promete espectáculo y rivalidad, con el Barça defendiendo su hegemonía frente a la ambición de portugueses y leoneses. La Supercopa Ibérica, impulsada conjuntamente por las federaciones española y portuguesa, se consolida así como un torneo de prestigio y escaparate perfecto antes del arranque oficial de las competiciones nacionales y europeas.', 'Redacción SMC', '/news/legacy/15697.webp', '2025-08-29T10:00:24+00', '2025-08-29T10:00:24+00'),
  ('2e50e01b-308f-5efe-a6d0-d36ffcb39d9b', 'published', 'other', 'ES', null, 'es', 'El Barça se alza con la Supercopa de Catalunya', 'Partido sin historia: el campeón domina con claridad y suma un nuevo título de forma consecutiva', 'En un duelo disputado ayer, 26 de agosto de 2025, en el CEM Les Moreres de Esplugues de Llobregat, el Barça se proclamó vencedor de la Supercopa de Catalunya de balonmano tras imponerse con contundencia al Fraikin Granollers, con un marcador final de 38‑25.

Desde el inicio, el conjunto dirigido por Carlos Ortega mostró su superioridad. Un demoledor parcial de salida cimentado por un Emil Nielsen imperial en portería —con 13 paradas en la primera mitad— marcó el rumbo del choque.

En ataque, sobresalieron Domen Makuc (MVP del partido), Dika Mem y Luis Frade, que lideraron la ofensiva azulgran. La ventaja alcanzó cifras de doble dígito antes del descanso (19‑10) y llegó hasta los +13 en la segunda parte (29‑16), una brecha que se mantuvo hasta el pitido final.

Con este resultado, el Barça conquista su 13ª Supercopa de Catalunya consecutiva, y la mantiene como el título que abre con éxito la temporada 2025/26.', 'Redacción SMC', '/news/legacy/15687.webp', '2025-08-27T09:47:07+00', '2025-08-27T09:47:07+00'),
  ('564035fa-25fe-58fe-ba1e-2089e73bed80', 'published', 'national_teams', 'ES', null, 'es', 'José Ignacio Prades será el nuevo seleccionador femenino de Serbia', 'El actual técnico del Elda Prestigio compaginará el banquillo de la Liga Guerreras Iberdrola con el reto internacional.', 'La Federación Serbia de Balonmano ha apostado por el entrenador español José Ignacio Prades para dirigir a su selección nacional femenina. El técnico, que actualmente ocupa el banquillo del Elda Prestigio en la Liga Guerreras Iberdrola, asumirá esta nueva responsabilidad internacional en paralelo a su trabajo en el club eldense.

Aunque la firma oficial aún está pendiente, desde Serbia ya se da por cerrada la incorporación de Prades, que cuenta con una amplia experiencia al más alto nivel, tras haber sido seleccionador de las Guerreras y haber dirigido a España en citas internacionales de primer nivel.

El estreno del preparador podría producirse en las próximas semanas, en un calendario donde Serbia buscará consolidarse en la élite europea. Mientras tanto, el Elda Prestigio continúa preparando su debut liguero, previsto para este sábado 30 de agosto, con la tranquilidad de saber que su entrenador seguirá al frente del proyecto.

Con este nombramiento, Prades refuerza su prestigio internacional y vuelve a situar al balonmano español en primera línea mundial.', 'Redacción SMC', '/news/legacy/15660.webp', '2025-08-26T16:19:07+00', '2025-08-26T16:19:07+00'),
  ('ba4f87d1-90a8-5386-bdd5-e99127ebad74', 'published', 'other', 'ES', null, 'es', 'Nace Sports Manager Connect', 'La plataforma que revolucionará la conexión en el mundo del deporte. Sports Manager Connect ha llegado para revolucionar la manera en que deportistas, profesionales del deporte y clubes se conectan. ¡Descubre más!', 'Una nueva era para la gestión deportiva comienza hoy

El ecosistema deportivo ha dado un paso más hacia la digitalización con el lanzamiento de Sports Manager Connect, una plataforma innovadora que busca transformar la forma en que deportistas, profesiones del deporte y clubes interactúan y encuentran nuevas oportunidades.

Tras meses de desarrollo y un trabajo exhaustivo por parte de su equipo, Sports Manager Connect ve la luz como una solución digital diseñada para mejorar la visibilidad de los profesionales del deporte y facilitar la conexión entre ellos. Desde su fase inicial, la plataforma ha generado expectativas en el sector, presentándose como un espacio donde la tecnología y el talento deportivo se encuentran.

El origen de Sports Manager Connect

La idea de crear Sports Manager Connect nació de una necesidad clara: la falta de un espacio centralizado donde jugadores, entrenadores, agentes y clubes pudieran interactuar de manera efectiva. A lo largo de los años, el sector ha dependido de contactos personales y redes sociales generalistas, lo que ha dificultado la profesionalización y la visibilidad del talento emergente.

Con esta problemática en mente, un grupo de expertos en tecnología y gestión deportiva se propuso diseñar una plataforma que eliminara barreras y abriera nuevas posibilidades para todos los actores del mundo del deporte. Hoy, esa visión se hace realidad.

Un lanzamiento con grandes expectativas

El lanzamiento de Sports Manager Connect marca el inicio de una nueva etapa para la gestión deportiva digital. La plataforma ya está disponible en sportsmanagerconnect.es y ha comenzado a recibir sus primeros usuarios, quienes han destacado su facilidad de uso y su enorme potencial para generar conexiones valiosas.

El equipo detrás del proyecto ha anunciado que, en los próximos meses, se introducirán nuevas funcionalidades y mejoras basadas en las necesidades de la comunidad. Además, se espera que clubes y organizaciones deportivas se sumen progresivamente, consolidando a Sports Manager Connect como una herramienta indispensable para el sector.

El futuro de Sports Manager Connect

Con una propuesta innovadora y un fuerte compromiso con el crecimiento del deporte, Sports Manager Connect aspira a convertirse en la referencia digital para la conexión y profesionalización de los actores del ámbito deportivo.

La invitación está abierta: únete a esta revolución y forma parte de la comunidad que cambiará el futuro del deporte.

Descubre más en sportsmanagerconnect.es', 'Redacción SMC', '/news/legacy/14389.webp', '2025-08-21T09:00:57+00', '2025-08-21T09:00:57+00'),
  ('a347656c-9513-5b20-b745-6ee43e5137dc', 'published', 'other', 'ES', null, 'es', 'España roza la gloria en El Cairo y cae en penaltis ante Alemania', 'Los “Baby Hispanos” lucharon hasta el final en la gran final del Mundial Sub-19 (41–40)', 'La selección española juvenil masculina no pudo revalidar su corona mundial tras caer en una dramática final frente a Alemania. El encuentro, disputado en El Cairo, se decidió en una agónica tanda de penaltis (41–40) después de dos prórrogas en las que ambos equipos se dejaron el alma sobre la pista.

España, que había dominado gran parte del encuentro con un juego coral y dinámico, se topó con la inspiración del portero alemán Finn Knaack, decisivo en la tanda final. Los “Baby Hispanos” ofrecieron un gran nivel competitivo, demostrando que el relevo generacional del balonmano nacional está asegurado.

Entre los nombres propios, destacó Marcos Fis, elegido MVP del torneo, confirmando su condición de líder ofensivo de la nueva generación. Además, Sergio Sánchez fue incluido en el siete ideal del campeonato como mejor extremo izquierdo, un reconocimiento al nivel mostrado durante toda la competición.

Pese al sabor amargo de la derrota, España firma un torneo sobresaliente en el que eliminó a potencias como Suecia en semifinales y demostró el enorme talento que atesora su cantera. Con esta plata mundial, los “Baby Hispanos” confirman que el futuro del balonmano español sigue brillando con fuerza.', 'Redacción SMC', '/news/legacy/15645.webp', '2025-08-17T21:00:50+00', '2025-08-17T21:00:50+00'),
  ('06c7af95-a845-5bd2-aaa6-6948555a4b32', 'published', 'national_teams', 'ES', null, 'es', 'España se mete en la final del Mundial Sub-19', 'Los “Baby Hispanos” vencieron 33–30 a Suecia en una semifinal vibrante en El Cairo', 'La selección española juvenil masculina de balonmano logró un triunfo de prestigio en las semifinales del Mundial Sub-19 al imponerse a Suecia por 33–30. Con este resultado, los “Baby Hispanos” alcanzan la gran final y defenderán el título logrado en 2023, confirmando el excelente momento de la cantera nacional.

El choque, disputado en El Cairo, tuvo un ritmo intenso desde el inicio. España marcó diferencias gracias a la efectividad de Marcos Fis, máximo goleador del encuentro con 7 tantos, y a la solidez en portería de Faílde, que detuvo lanzamientos clave en los momentos más apretados. Además, Sergio Sánchez, elegido MVP del partido, brilló con su capacidad ofensiva y liderazgo en la pista.

El conjunto dirigido por Alberto Suárez se mantuvo firme ante la reacción sueca en la segunda mitad, cerrando el duelo con actuaciones destacadas de Martín Duque, Quim Rocas, Collado y Bayo, fundamentales para asegurar la victoria.

Con esta clasificación, España disputará su cuarta final mundial juvenil: tras los subcampeonatos de 2011 y 2017, y el título conquistado en 2023. Ahora, el combinado nacional buscará ampliar su palmarés en la gran final frente a Alemania.', 'Redacción SMC', '/news/legacy/15642.webp', '2025-08-15T20:00:02+00', '2025-08-15T20:00:02+00'),
  ('70c97f01-77bc-50d6-9026-8c0554c3977d', 'published', 'results', 'ES', null, 'es', 'España Juvenil remonta ante Egipto y sella su paso a semifinales', 'España Juvenil conquista una victoria épica por 31-29 frente a Egipto, anfitrión del torneo, en un duelo vibrante que le permite avanzar a semifinales del Mundial U19.', 'En un enfrentamiento histórico disputado ayer en El Cairo, 14 de agosto de 2025, España Juvenil protagonizó una remontada memorable para vencer por 31‑29 a la selección anfitriona, Egipto, en los cuartos de final del Campeonato Mundial U19. Con esta victoria, el combinado español asegura su presencia en las semifinales del torneo.

Claves del partido

El choque, lleno hasta el último asiento, registró récord de asistencia para un partido juvenil: más de 22 000 espectadores en las gradas.

Egipto dominó los primeros compases del partido, llegando al descanso con ventaja (15‑13). Incluso amplió su renta en la segunda mitad, llegando a situarse a cuatro goles arriba en un momento determinado.

España, sin embargo, no perdió la fe. Gracias a una defensa férrea comandada por Bayo y San Felipe, y con el portero Faílde recuperando sensaciones en momentos clave, logró voltear el marcador con un parcial final de 15‑9.

Los artífices del triunfo español fueron:

Marcos Fis, autor de 13 goles y designado MVP del partido, incluyendo un gol decisivo en los minutos finales.

Sergio Sánchez, quien encadenó dos tantos en apenas cinco segundos cuando el equipo perdía por cuatro, acercando al equipo en el marcador.

Próximo paso: Suecia

Con este triunfo, España se enfrentará en semifinales —este viernes 15 de agosto— a Suecia, vigente campeona de Europa, en un encuentro que promete ser de máxima intensidad y determinante para acceder a la gran final', 'Redacción SMC', '/news/legacy/15593.webp', '2025-08-15T10:50:23+00', '2025-08-15T10:50:23+00'),
  ('b0df4330-c6dd-57bf-81f4-f1fb46a4845d', 'published', 'other', 'ES', null, 'es', 'Rodrigo Corrales regresa al PSG en 2026', 'El guardameta internacional español firmará por el Paris Saint-Germain hasta junio de 2028, tras finalizar su etapa en el Telekom Veszprém húngaro.', 'El Paris Saint-Germain Handball ha confirmado el fichaje de Rodrigo Corrales, uno de los porteros más destacados del balonmano internacional. El guardameta gallego, de 34 años, volverá al club parisino a partir de la temporada 2026-27, firmando un contrato que se extenderá hasta junio de 2028.

Corrales, actualmente en el Telekom Veszprém de Hungría, ya defendió la portería del PSG entre 2014 y 2017, etapa en la que conquistó varios títulos nacionales y alcanzó la final de la EHF Champions League. Su regreso se produce en un momento de gran madurez deportiva, respaldado por su experiencia en competiciones europeas y por sus éxitos con la selección española.

Con dos medallas olímpicas —bronce en Tokio 2020 y París 2024—, además de títulos en Europeos y Mundiales, Corrales se ha consolidado como uno de los referentes en su posición. El PSG apuesta por su veteranía y liderazgo para reforzar una plantilla que busca recuperar el dominio absoluto en Francia y conquistar Europa.', 'Redacción SMC', '/news/legacy/15548.webp', '2025-08-13T14:12:21+00', '2025-08-13T14:12:21+00'),
  ('1fc162b6-facc-504a-b747-43b6a5d32515', 'published', 'national_teams', 'ES', null, 'es', 'España juvenil avanza con paso firme hacia los cuartos del Mundial de El Cairo', 'La selección española sub-19 vence con autoridad a Arabia Saudí (37-25) y encarrila su clasificación para los cuartos de final del campeonato mundial.', 'La selección española juvenil de balonmano volvió a demostrar su solvencia en el Mundial de El Cairo tras imponerse con claridad a Arabia Saudí por 37-25, en un encuentro que dejó patente la superioridad del combinado nacional. Desde el pitido inicial, los pupilos de Nacho Moyano marcaron el ritmo del partido, imponiendo una defensa sólida y un ataque rápido que desarboló a su rival.

El gran protagonista del choque fue Marcos Fis, que lideró la ofensiva española con una actuación sobresaliente tanto en la finalización como en la creación de juego. España, que ya había sumado victorias en sus anteriores compromisos, controló en todo momento el marcador, llegando al descanso con una renta cómoda que supo administrar en la segunda parte.

Con este resultado, el conjunto nacional encarrila su clasificación para los cuartos de final y afronta con optimismo los próximos retos. El próximo duelo será determinante para definir su posición en el grupo y, de paso, medir sus aspiraciones ante rivales de mayor entidad.', 'Redacción SMC', '/news/legacy/15534.webp', '2025-08-11T15:00:11+00', '2025-08-11T15:00:11+00'),
  ('f36df11d-1444-56a0-a2df-d1282cabc5f0', 'published', 'other', 'ES', null, 'es', 'Definidos los calendarios de las competiciones nacionales 2025/2026', 'La Real Federación Española de Balonmano ha celebrado este viernes en su sede de la calle Ferraz (Madrid) los sorteos correspondientes a los calendarios de competición para la próxima temporada 2025/2026 en tres de las principales categorías nacionales: Liga Guerreras Iberdrola, División de Honor Plata Masculina y División de Honor Oro Femenina.', 'Liga Guerreras Iberdrola

La máxima categoría del balonmano femenino español arrancará el fin de semana del 30 de agosto de 2025. El sorteo ha determinado una primera jornada cargada de emoción, entre la que destaca el derbi valenciano entre Elda Prestigio y Balonmano Morvedre. El resto de partidos serán:

• Replasa Beti-Onak vs. Costa del Sol Málaga

• Super Amara Bera Bera vs. Conservas Orbe Zendal Porriño

• KH-7 BM Granollers vs. Rocasa Gran Canaria

• CICAR Lanzarote Ciudad de Arrecife vs. Caja Rural Aula Valladolid

• Grafometal Sporting La Rioja vs. AtticGo Elche

• Zonzamas Plus Car Lanzarote vs. Mecalia Atlético Guardés

División de Honor Plata Masculina

La competición masculina comenzará el 14 de septiembre de 2025 con una categoría que vuelve a destacar por su equilibrio competitivo. En la primera jornada se disputarán los siguientes encuentros:

• Balonmano Soria vs. Trasmapi Gobycar Citubo HC Eivissa

• Trops Málaga vs. Barça Atlètic

• Confía Base Oviedo vs. Blendio Sinfín Santander

• UBU San Pablo Burgos vs. Servigroup Benidorm

• Club Cisne vs. Attica 21 Hotels OAR Coruña

• Fertiberia Puerto Sagunto vs. Proin BM Sevilla

• Anaitasuna vs. BM Contazara Zaragoza

• Fundación Agustinos Alicante vs. Balonmano Alcobendas

División de Honor Oro Femenina

El sorteo de la segunda categoría femenina se celebró a las 11:00h y contó con 14 equipos, entre los que destaca la incorporación del Lanzarote Puerto del Carmen, que recibió el número 11 a petición propia.

La fecha de inicio de esta categoría será el 28 de septiembre de 2025. La jornada inaugural enfrentará a los siguientes equipos:

• Zuazo Femenino vs. Grupo USA Handbol Mislata UPV

• Lleida Handbol Club vs. Uneatlántico Pereda

• Lobas Global Atac Oviedo vs. Schär Colores Zaragoza

• Caja Rural Cleba vs. Solimusic Events Carballal

• Salma Adesal Córdoba vs. Lanzarote Puerto del Carmen

• Soliss BM Pozuelo de CVA vs. Anaitasuna

• Vino Doña Berenguela BM Bolaños vs. BM Ikasa Boadilla

Próximos pasos

Los calendarios completos, así como las fechas clave y horarios oficiales, estarán disponibles próximamente en la web oficial de la RFEBM y en su canal de YouTube. Esta nueva temporada promete grandes emociones en cada jornada, con clubes preparados para competir al máximo nivel desde el primer minuto.

Desde Sports Manager Connect, seguiremos informando con detalle sobre el desarrollo de cada competición y los protagonistas del balonmano nacional.', 'Redacción SMC', '/news/legacy/15464.webp', '2025-06-30T13:53:52+00', '2025-06-30T13:53:52+00'),
  ('fe21cb50-6886-5c41-9df9-5b9eb09b80e2', 'published', 'other', 'ES', null, 'es', 'El SC Magdeburg conquista Europa', 'El conjunto de Magdeburgo se proclamó campeón de la EHF Champions League 2025 al imponerse con autoridad al Füchse Berlín en la final celebrada en Colonia. Es su tercer título continental tras los conseguidos en 2002 y 2023.', 'El SC Magdeburg se alzó este domingo con el título de campeón de la EHF Champions League 2025 al vencer por 32‑26 al Füchse Berlín en una final 100 % alemana disputada en la Lanxess Arena de Colonia.

Desde el inicio, Magdeburgo mostró mayor solidez táctica y acierto ofensivo, marchándose al descanso con una ventaja de 16‑12. En la segunda parte, no aflojaron el ritmo y supieron neutralizar cualquier intento de remontada por parte del conjunto berlinés.

Kristjánsson y Sergey Hernández, claves en la final

El islandés Gísli Kristjánsson fue el gran protagonista ofensivo del encuentro, con 8 goles y una dirección de juego brillante que le valieron ser elegido MVP de la Final Four.

En portería, el español Sergey Hernández se lució con 18 paradas, convirtiéndose en un muro infranqueable para Berlín y consolidando una actuación soberbia en todo el torneo.

Una final histórica y un nuevo dominio alemán

Con este triunfo, Magdeburgo suma su tercer título europeo (tras 2002 y 2023) y confirma su posición como uno de los gigantes actuales del balonmano continental. También fue la tercera vez en la historia que dos equipos alemanes se disputan la final de la Champions League.

El club celebrará el título este lunes con una recepción oficial en el Ayuntamiento de Magdeburgo, donde jugadores, cuerpo técnico y afición celebrarán un éxito que ya forma parte de su historia.', 'Redacción SMC', '/news/legacy/15331.webp', '2025-06-15T20:00:29+00', '2025-06-15T20:00:29+00'),
  ('a2c6b19a-9013-58db-84fe-6a0c5877172c', 'published', 'results', 'ES', null, 'es', 'Magdeburgo y Berlín sellan su pase a una gran final 100% alemana', 'SC Magdeburg superó al FC Barcelona por 31‑30 con un gol en el último segundo, mientras que el Füchse Berlín se impuso claramente al HBC Nantes (34‑24), incluso con la ausencia de su estrella, descalificada a los pocos minutos del comienzo.', 'SC Magdeburg sorprende al Barça y vuelve a eliminarlo

SC Magdeburg venció al FC Barcelona en una semifinal vibrante que se decidió sobre la bocina (31‑30). Un gol de Hornke en el último segundo selló el pase y prolongó la “bestia negra” de Magdeburg sobre los catalanes, que ya habían caído en penaltis en 2023.

El Barça quiso imponer un ritmo alto y contó con un excelente inicio de Dika Mem, autor de ocho goles. Pero las expulsiones clave de Petrus, Carlsbogard y Ariño dejaron al equipo en inferioridad en los minutos decisivos, lo que permitió al rival aprovechar y llevarse la victoria.

La polémica arbitral también fue protagonista: el entrenador Carlos Ortega lamentó que “el criterio no ha sido igual para los dos equipos”.

Füchse Berlín impone su autoridad y avanza sin su estrella

En el otro duelo, Füchse Berlín dominó al HBC Nantes con claridad (34‑24), pese a perder temprano a su figura Mathias Gidsel, descalificado por una dura infraccion.

El talento emergente del equipo fue clave: Lasse Andersson sumó 7 goles, Tim Freihöfer aportó 10 y el portero Milosavljev estuvo en estado de gracia con una gran actuación. Con una defensa sólida y efectividad ofensiva, Berlín controló el partido de principio a fin.

Rumbo a la final 100 % germana

Queda listo un duelo entre SC Magdeburg y Füchse Berlín, una final íntegramente alemana que se jugará mañana a las 18:00 h CEST. Antes, a las 15:00 h, Barça y Nantes se enfrentarán en el partido por el tercer puesto.', 'Redacción SMC', '/news/legacy/15216.webp', '2025-06-14T19:16:47+00', '2025-06-14T19:16:47+00'),
  ('76f623ea-cd22-553f-a3e8-a3819d0f1001', 'published', 'results', 'ES', null, 'es', 'Arranca la Final  Four 2025', 'La Final Four se celebra hoy y mañana en la Lanxess Arena de Colonia (Alemania) con los cuatro equipos que superaron cuartos: Füchse Berlín, Nantes, Barça y Magdeburgo. Hoy se disputan las dos semifinales, la gran final será mañana.', 'Hoy sábado 14 de junio arranca la Final Four de la EHF Champions League de balonmano en la Lanxess Arena de Colonia, Alemania, sede habitual del torneo desde hace más de una década.

A las 15:00 CEST, se jugará la primera semifinal entre Füchse Berlín (Alemania) y HBC Nantes (Francia), en su primer enfrentamiento en esta competición. A continuación, a las 18:00 CEST, se disputará la segunda semifinal entre FC Barcelona (España), vigente campeón con 11 títulos, y SC Magdeburg (Alemania), que interrumpió la hegemonía de Barça en 2023.

El domingo 15 de junio, a las 15:00, se jugará el partido por el tercer puesto, y a las 18:00 CEST, la gran final, donde se decidirá al campeón de Europa.

El evento será retransmitido en directo por DAZN y Esport3 en España, y por EHFTV (sujeto a restricciones geográficas).', 'Redacción SMC', '/news/legacy/15204.webp', '2025-06-14T11:43:07+00', '2025-06-14T11:43:07+00')
on conflict (id) do nothing;

alter table public.news_articles enable trigger news_articles_before_write;
