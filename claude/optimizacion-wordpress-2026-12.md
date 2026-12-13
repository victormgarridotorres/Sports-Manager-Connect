# Optimización de sportsmanagerconnect.es (WordPress) · diciembre 2026

> **Estado: fase 0 hecha (medición «antes» y diagnóstico desde fuera).**
> Todavía **no se ha cambiado nada** en la web. Las fases 1–5 necesitan entrar en
> wp-admin, y esta sesión de Claude corre en la nube, sin acceso a tu Chrome
> (ver «Cómo seguir» al final).

## 1. Métricas ANTES (13-12-2026)

Medido con Lighthouse 12 (el mismo motor que PageSpeed Insights) desde un
servidor en la nube. La API pública de PageSpeed había agotado su cupo diario.

**Advertencia:** desde ese entorno no cargaban los servicios externos de CookieYes y Google.
Las cifras reales son algo peores y hay unas pocas peticiones más.

| Página | Disp. | Nota | LCP | CLS | TBT | FCP | Respuesta servidor | Peso | Peticiones |
|---|---|---|---|---|---|---|---|---|---|
| Home | Móvil | 55 | 38,1 s | 0 | 10 ms | 20,5 s | 0,43 s | 66,1 MB | 232 |
| Home | Escritorio | 55 | 10,4 s | 0 | 0 ms | 7,2 s | 0,44 s | 65,4 MB | 233 |
| /transfermarkt/ (Move) | Móvil | 55 | 23,4 s | 0,017 | 10 ms | 21,7 s | 2,32 s | 62,9 MB | 213 |
| /transfermarkt/ (Move) | Escritorio | 55 | 7,4 s | 0,003 | 0 ms | 6,9 s | 0,43 s | 63,0 MB | 213 |
| Ficha jugador | Móvil | 55 | 22,0 s | 0 | 0 ms | 21,0 s | 2,65 s | 62,9 MB | 210 |
| Ficha jugador | Escritorio | 56 | 7,1 s | 0 | 0 ms | 6,9 s | 2,25 s | 62,9 MB | 210 |
| Foro (/forums/) | Móvil | 55 | 21,6 s | 0 | 0 ms | 21,0 s | 2,39 s | 65,4 MB | 225 |
| Foro (/forums/) | Escritorio | 56 | 7,1 s | 0,002 | 0 ms | 7,0 s | 0,43 s | 65,5 MB | 225 |

- La ficha usada es /jugador/natalia-martin-morales/.
- Lighthouse no mide INP; TBT es su equivalente en laboratorio. CLS e INP/TBT están bien: **el problema es el peso y lo que bloquea el pintado.**
- Accesibilidad 86–90, SEO 77–85 (la ficha de jugador no tiene meta description), buenas prácticas 93–96.

## 2. Hallazgos, por impacto

### 🔴 1. 56 MB de vídeo en TODAS las páginas (el problema nº 1)
Los 5 popups de Elementor (IDs 13662, 13835, 13846, 13850, 13860) se imprimen en todas
las páginas, incluso en el foro y en las fichas. Cuatro de ellos llevan un vídeo autoalojado con `preload="auto"`,
así que el navegador **descarga los cuatro vídeos enteros** aunque nadie abra el popup:

| Vídeo | Peso |
|---|---|
| CLUBS-‐-Hecho-con-Clipchamp.mp4 | 14,6 MB |
| AFICIONADOS-1.mp4 | 14,4 MB |
| JUGADORES-1.mp4 | 13,5 MB |
| PROFESIONALES.mp4 | 13,4 MB |

Sus imágenes de portada (posters) son PNG de unos 650 KB cada una.

**Arreglo (sin riesgo):**
1. En cada popup, en el widget Vídeo → «Precarga», elegir **Ninguna**.
2. Convertir los 4 posters a WebP (≈ 60–90 KB).
3. Recomprimir los MP4 a 720p (≈ 3–5 MB cada uno).
4. Revisar las «Condiciones de visualización» de los popups para que solo se carguen donde se usan.

Solo el punto 1 debería bajar el peso de cada página de unos 65 MB a menos de 10 MB.

### 🔴 2. 60 familias de Google Fonts vienen de **MailPoet**, no de Elementor
Las 3 hojas `fonts.googleapis.com` llevan los IDs `mailpoet_custom_fonts_0/1/2`. Se quitan
en **MailPoet → Ajustes → Avanzado → «Usar fuentes personalizadas»: No**. Los formularios
de MailPoet usarán la fuente de la web. Elementor ya sirve Roboto en local y con `font-display: swap`.

### 🔴 3. CSS/JS cargados en todas partes
En la Home hay **104 hojas CSS y 87 scripts**. Entre los más pesados:

| Recurso | Peso |
|---|---|
| `rael-frontend.css` (Responsive Addons) | 746 KB |
| `particles.js` | 298 KB |
| `swiper.js` (duplicado: Elementor ya trae el suyo) | 297 KB |
| `um-fontawesome.min.css` | 272 KB |

También cargan en todas las páginas:

| Plugin | Recursos |
|---|---|
| Responsive Addons | fancybox, photoswipe, plyr, magnific-popup, animate, particles, sticky |
| Ultimate Member | 19 hojas |
| bbPress + Style Pack | 9 |
| WooCommerce | 3 + bloques + Stripe |
| ACF y Frontend Admin | 4 |
| Iconos | dashicons, elusive, foundation, genericons, menu-icons y font-awesome 4 + 5 + 6 |

Lighthouse estima que se pueden ahorrar 2,1 MB de CSS sin usar, 1,8 MB de JS sin usar y
unos 19 s de bloqueo del pintado en móvil.

### 🟠 4. Imágenes
- El LCP de la Home es una **imagen de fondo de un contenedor** (`1e82df0`), y el navegador no la
  descubre hasta tarde. Hay que precargarla con `fetchpriority="high"`.
- `Diseno-sin-titulo-3.png` pesa 1,7 MB; otros PNG pesan de 650 a 750 KB.
- En las fichas, el LCP es el logo de colaboradores (`wp-image-16133`).
- Lighthouse estima 2,3 MB de ahorro con WebP o AVIF y tamaños correctos.

### 🟠 5. Respuesta del servidor irregular
De 0,43 s a 2,65 s según la página. Esto indica que la caché de página (WP-Optimize) no siempre
sirve la página: muchas peticiones salen como «not cached». Se revisará en la fase 3.

### 🟡 6. Seguridad y SEO detectados desde fuera
- WordPress está en **7.2** (la versión actual).
- `/wp-json/wp/v2/users` **muestra públicamente** los nombres de usuario, incluido el del administrador. Conviene ocultarlo.
- `xmlrpc.php` responde 503. Parece ya bloqueado por Limit Login Attempts o por el hosting; hay que confirmarlo.
- El sitemap de Rank Math funciona (`/sitemap_index.xml`).
- Accesibilidad:
  - 7 textos con poco contraste en la Home;
  - 4 enlaces sin texto (iconos);
  - orden de encabezados incorrecto.

## 3. Plan propuesto (pendiente de ejecutar)

| Fase | Qué | Riesgo | Necesita tu OK |
|---|---|---|---|
| 0 | Copia completa en UpdraftPlus | — | No (pero la lanzas tú o yo con acceso) |
| 1 | Inventario de plugins y actualizaciones por grupos; licencias de Ultimate Member | Medio | Sí, para borrar o desactivar plugins |
| 2a | **Precarga «Ninguna» en los 4 vídeos de popups** + posters a WebP | Muy bajo | No |
| 2b | Quitar las fuentes de MailPoet | Muy bajo | No |
| 2c | Rendimiento de Elementor + desactivar widgets de Responsive Addons sin uso | Bajo | No |
| 2d | Cargar Woo/bbPress/UM/MailPoet solo donde hacen falta: **recomiendo un snippet en WPCode** (gratis, ya instalado y reversible con un interruptor). Perfmatters es de pago y Asset CleanUp añade otro plugin más | Medio | Sí |
| 3 | Una sola caché de página (WP-Optimize, que ya está) con exclusiones; Cloudflare gratis opcional | Medio | Sí (Cloudflare exige alta) |
| 4 | Limpieza de la base de datos con WP-Optimize + `WP_POST_REVISIONS` = 5 | Bajo (con copia) | Sí |
| 5 | Seguridad, SEO y accesibilidad | Bajo | Según el punto |

## 4. Cómo seguir

Las fases 1–5 se hacen dentro de wp-admin. Esta sesión de Claude está en la nube y no puede
manejar tu Chrome. Hay dos opciones:

1. **Claude con acceso a tu navegador**: abrir esta tarea desde la app de escritorio de Claude
   (o Claude Code en tu Mac) con la extensión Claude in Chrome. Así puede trabajar en tu Chrome con la sesión ya iniciada.
2. **Guiado**: tú haces los clics y yo te digo cada paso con todo detalle. Se empieza por el punto 2a,
   que es el que más se nota.

## 5. Mantenimiento mensual recomendado (borrador)
- **Cada semana:** comprobar que la copia de UpdraftPlus se hizo; revisar los pedidos y suscripciones con error en WooCommerce.
- **Cada mes (primer lunes):**
  - copia manual;
  - actualizar plugins por grupos (mismo orden que en la fase 1);
  - revisar la web en vivo (Home, login, buscador, foro, mensajes, checkout);
  - limpiar la base de datos con WP-Optimize;
  - medir la Home en PageSpeed y anotar las cifras aquí.
- **Cada trimestre:**
  - revisar plugins sin uso;
  - comprobar las licencias (Ultimate Member, Elementor Pro, ACF Pro);
  - comprobar la versión de PHP;
  - revisar los usuarios administradores.
