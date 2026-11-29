-- =============================================================================
-- Primeras noticias propias de la web nueva (noviembre 2026)
--
-- Artículos de redacción que no caducan (guías y opinión) y el anuncio de la
-- web nueva. Portadas en public/news/2026/. Ids fijos: se puede repetir.
-- =============================================================================

-- El disparador de publicación pondría la fecha de hoy: se conservan las fechas.
alter table public.news_articles disable trigger news_articles_before_write;

insert into public.news_articles
  (id, status, section, country, competition, language, title, summary, body, author_name, image_url, published_at, created_at)
values
  ('5d977672-74e5-53bb-88a5-d8198e2e2db8', 'published', 'other', null, 'Sports Manager Connect', 'es', 'Sports Manager Connect estrena web: Move, ofertas, mensajes y comunidad en cinco idiomas', 'La plataforma renueva por completo su web para que jugadores, profesionales, agentes y clubes de balonmano se encuentren, hablen y cierren acuerdos sin intermediarios, ahora en español, inglés, francés, alemán y portugués.', 'Sports Manager Connect nació con una idea sencilla: que el talento del balonmano no se pierda por falta de contactos. La nueva web da un paso más en esa dirección y reúne en un solo sitio todo lo que necesita quien busca su próximo reto o su próximo fichaje.

Move es el corazón de la plataforma. Permite buscar jugadores, jugadoras, entrenadores, agentes y clubes por posición, país, edad, nivel o disponibilidad, y guardar en favoritos los perfiles que interesan para seguirlos de cerca.

El tablón de anuncios reúne las ofertas de los clubes y la disponibilidad de jugadores, profesionales y agentes. Cada anuncio muestra cuánta gente se ha interesado y permite enviar una candidatura en dos clics.

Los mensajes directos permiten hablar sin intermediarios y con seguridad: solo pueden escribir las cuentas que cumplen los requisitos de cada perfil, y cualquier persona puede bloquear o denunciar una conversación.

La comunidad es un foro para hablar de fichajes, táctica, formación o actualidad con un alias, sin exponer el nombre real. Y la sección de noticias recoge la actualidad del balonmano nacional e internacional.

Todo está disponible en cinco idiomas, y los perfiles de clubes, agentes y profesionales pasan por una verificación para que quien contacta sepa con quién está hablando.

Si ya tenías cuenta en la web anterior, tu cuenta se ha trasladado: solo tienes que crear una contraseña nueva desde «¿Has olvidado tu contraseña?» y aceptar las nuevas condiciones. Si eres nuevo, crear un perfil es gratis durante el primer año.', 'Redacción Sports Manager Connect', '/news/2026/estrenamos-web.webp', '2026-11-29 09:00:00+01', '2026-11-29 09:00:00+01'),
  ('46c4325a-0919-50aa-8797-22df581881c2', 'published', 'other', null, 'Guía para jugadores', 'es', 'Cómo crear un perfil de jugador que haga que un club te llame', 'Un director deportivo dedica unos segundos a cada perfil antes de decidir si sigue leyendo. Repasamos qué datos mira primero, cómo presentar tu trayectoria y los errores que más oportunidades hacen perder.', 'Quien busca refuerzos suele revisar decenas de perfiles en poco tiempo. La primera impresión se decide en segundos, así que conviene que lo importante se vea a simple vista.

1. Los datos básicos, completos y verdaderos. Posición principal y secundaria, mano dominante, altura, peso, año de nacimiento y nacionalidad son lo primero que se filtra. Un perfil sin altura o sin posición, sencillamente, no aparece en muchas búsquedas.

2. Una foto reciente y clara. Mejor de cara, con buena luz y, si es posible, con la equipación. Evita fotos de grupo o recortadas de una celebración.

3. La trayectoria ordenada de la más reciente a la más antigua. Indica club, categoría, temporadas y, si los tienes, datos objetivos: partidos, goles, porcentaje de lanzamiento o paradas. Los números no lo son todo, pero dan contexto.

4. Tu disponibilidad, siempre actualizada. Un club necesita saber si puedes incorporarte ya, a final de temporada o si solo escuchas ofertas. Marcar «disponible» cuando no lo estás hace perder el tiempo a todos.

5. Lo que buscas, en una frase. País o ligas que te interesan, si te planteas compaginar con estudios o trabajo y si necesitarías vivienda. Ser claro filtra las ofertas que no encajan.

6. Un vídeo de jugadas. Es, con diferencia, lo que más pesa. En otra guía explicamos cómo prepararlo para que lo vean entero.

7. Idiomas. Si hablas otros idiomas, dilo: para un club extranjero puede ser decisivo.

Por último, revisa tu perfil cada pocos meses. Un perfil abandonado transmite poco interés; uno actualizado tras cada temporada transmite exactamente lo contrario.', 'Redacción Sports Manager Connect', '/news/2026/perfil-que-ficha.webp', '2026-11-28 10:30:00+01', '2026-11-28 10:30:00+01'),
  ('ea7d2c35-a3da-5e9b-be03-18e7846c9f9a', 'published', 'other', null, 'Guía para jugadores', 'es', 'Tu vídeo de jugadas: ocho claves para que un entrenador lo vea hasta el final', 'El vídeo es la carta de presentación más potente de un jugador, pero muchos se quedan sin ver por ser largos, confusos o de mala calidad. Estas son las claves para que el tuyo funcione.', 'Un buen vídeo puede abrir más puertas que cualquier currículum. Un mal vídeo, en cambio, se cierra a los veinte segundos. Estas ocho claves marcan la diferencia.

1. Corto. Entre tres y cinco minutos es suficiente. Si alguien quiere ver más, te pedirá partidos completos.

2. Lo mejor, al principio. Las cinco o seis mejores acciones deben estar en el primer minuto. Muchos entrenadores no pasan de ahí.

3. Que se sepa quién eres. Indica al inicio tu nombre, posición, año de nacimiento, altura y club, y señala con un círculo o una flecha dónde estás antes de cada jugada.

4. Acciones de tu puesto. Un pivote debe mostrar bloqueos, continuaciones y recepciones; un extremo, contraataques y lanzamientos desde ángulo cerrado; un portero, paradas en distintas zonas y su salida al contraataque. Incluye también defensa: los entrenadores se fijan mucho en ella.

5. Contexto real. Mejor acciones de partido que de entrenamiento, y frente a rivales de tu nivel o superior. Indica la categoría y la temporada.

6. Calidad suficiente. No hace falta una producción profesional, pero sí una imagen estable en la que se vea el campo. Evita la música alta: muchos lo ven sin sonido o prefieren oír el partido.

7. Actualizado. Un vídeo de hace tres temporadas dice poco de cómo juegas hoy.

8. Fácil de abrir. Súbelo a una plataforma de vídeo con enlace público y añádelo a tu perfil, para que cualquiera pueda verlo en el móvil sin descargar nada.', 'Redacción Sports Manager Connect', '/news/2026/video-highlights.webp', '2026-11-27 18:00:00+01', '2026-11-27 18:00:00+01'),
  ('99ddb2f6-6220-59d9-baca-12c09d2c7c24', 'published', 'transfers', null, 'Guía de fichajes', 'es', 'Antes de aceptar una oferta de un club extranjero: lo que conviene revisar', 'Jugar fuera puede ser un salto enorme en una carrera, pero también una fuente de problemas si no se atan bien los detalles. Repasamos los puntos que conviene aclarar por escrito antes de firmar.', 'Recibir una oferta de otro país es una gran noticia. Precisamente por eso conviene no dejarse llevar por la emoción y aclarar todo antes de decir que sí.

El contrato, por escrito y entendido. Pide el contrato completo antes de viajar y, si no está en un idioma que dominas, una traducción. Revisa la duración, el salario y si es bruto o neto, las primas, las cláusulas de rescisión y qué ocurre en caso de lesión.

Vivienda, transporte y comidas. En muchas ligas el club ofrece piso, coche o comidas como parte del acuerdo. Si es así, que figure en el contrato, con detalle: no es lo mismo un piso individual que uno compartido.

Seguro médico y atención sanitaria. Pregunta qué cubre el seguro, quién lo paga y qué pasa con la recuperación de una lesión larga.

Permisos y papeles. Si vas a un país fuera de tu zona, el club debe gestionar visado y permiso de trabajo. Además, los cambios entre federaciones nacionales requieren tramitar el transfer internacional; asegúrate de que alguien del club se encarga y de los plazos.

El proyecto deportivo. Pregunta qué papel tendrás, quién es el entrenador, en qué competiciones juega el equipo y qué objetivos tiene. Hablar con algún jugador actual o anterior del club suele ser muy revelador.

La vida fuera de la pista. Idioma, clima, coste de la vida, posibilidad de estudiar o trabajar en paralelo. Una buena temporada empieza por estar a gusto fuera del pabellón.

Y si tienes dudas, apóyate en alguien de confianza: un agente con experiencia en ese país, tu club actual o la asociación de jugadores. Firmar con prisa es el error más caro.', 'Redacción Sports Manager Connect', '/news/2026/oferta-extranjero.webp', '2026-11-26 12:00:00+01', '2026-11-26 12:00:00+01'),
  ('472cea35-f252-5d6d-a71e-e7a8f8ad0b56', 'published', 'other', null, 'Guía para jugadores', 'es', 'Qué debe hacer (y qué no) un buen agente de balonmano', 'Un buen representante puede acelerar una carrera; uno malo puede frenarla durante años. Te contamos qué esperar de un agente, qué preguntas hacerle y qué señales deberían ponerte en alerta.', 'En el balonmano cada vez más jugadores y jugadoras confían su carrera a un agente. Elegir bien es tan importante como elegir club.

Lo que sí debe hacer un buen agente:

Conocer el mercado. Saber qué clubes buscan tu perfil, en qué ligas encajas y qué condiciones son razonables para tu nivel.

Defender tus intereses en el contrato. Revisar cláusulas, negociar salario y condiciones y explicarte con claridad lo que firmas.

Pensar a medio plazo. A veces la mejor opción no es la que más paga, sino la que te da minutos y te permite crecer.

Ser transparente. Debe explicarte desde el principio cuánto cobra, cuándo y quién le paga, y dejarlo por escrito.

Lo que no debería hacer:

Pedirte dinero por adelantado a cambio de promesas. Desconfía de quien cobra antes de conseguir nada.

Presionarte para firmar sin tiempo para leer el contrato o consultar a alguien de confianza.

Atarte con un contrato de representación muy largo o sin forma de salida si no cumple lo acordado.

Antes de firmar con un agente, pregúntale a quién representa, habla con alguno de esos jugadores y comprueba si su perfil está verificado. En Sports Manager Connect, los agentes pasan por una verificación antes de aparecer como tales, precisamente para que sepas con quién estás hablando.', 'Redacción Sports Manager Connect', '/news/2026/buen-agente.webp', '2026-11-25 17:30:00+01', '2026-11-25 17:30:00+01'),
  ('7dc459b4-eb26-5e4a-b47c-584da5de0e4e', 'published', 'opinion', null, null, 'es', 'El balonmano merece un mercado más transparente', 'Demasiados fichajes siguen dependiendo de una llamada a un conocido. Abrir el mercado no resta valor a las relaciones personales: multiplica las oportunidades de quienes hoy no tienen a nadie que hable por ellos.', 'En el balonmano, como en tantos deportes, buena parte de los fichajes se siguen cerrando como hace décadas: un entrenador llama a otro, un conocido recomienda a un jugador, alguien vio un partido por casualidad. Las relaciones personales tienen un enorme valor, pero cuando son el único camino, el mercado se vuelve pequeño.

El resultado lo conocemos todos. Jugadores con nivel que se quedan sin equipo porque nadie fuera de su provincia sabe que existen. Clubes modestos que no encuentran el pivote o la portera que necesitan, aunque los haya a unos cientos de kilómetros. Jugadoras que abandonan antes de tiempo porque no ven cómo dar el siguiente paso.

La transparencia no consiste en publicar salarios ni en convertir cada fichaje en un escaparate. Consiste en algo más básico: que quien busca y quien ofrece puedan encontrarse con información fiable. Saber quién está disponible, qué buscan los clubes y con quién estás hablando.

Eso beneficia también a quien ya tiene contactos. Un director deportivo que puede filtrar perfiles por posición, país y disponibilidad ahorra semanas de llamadas. Un agente serio gana credibilidad cuando su perfil está verificado. Y la base del deporte, que es donde más talento se pierde, gana una ventana que nunca tuvo.

El balonmano lleva años creciendo en audiencia, en profesionalización y en presencia internacional. Su mercado tiene que crecer al mismo ritmo. Las herramientas existen; lo que falta es la costumbre de usarlas. Ese es el cambio que queremos ayudar a construir.', 'Redacción Sports Manager Connect', '/news/2026/mercado-transparente.webp', '2026-11-24 11:00:00+01', '2026-11-24 11:00:00+01')
on conflict (id) do nothing;

alter table public.news_articles enable trigger news_articles_before_write;
