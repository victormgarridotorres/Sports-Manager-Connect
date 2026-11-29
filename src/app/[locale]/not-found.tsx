import { locales, type Locale } from "@/i18n/config";
import { getDictionary } from "@/i18n/get-dictionary";
import { NotFoundBody, type NotFoundTexts } from "@/components/not-found-body";

/**
 * 404 dentro del layout del idioma (cabecera, pie y <html lang>). not-found no
 * recibe params: se preparan los textos de los 5 idiomas (son pocos) y el
 * componente cliente elige según la URL.
 */
export default async function NotFound() {
  const texts = Object.fromEntries(
    await Promise.all(
      locales.map(async (l) => {
        const d = await getDictionary(l);
        const t: NotFoundTexts = {
          ...d.notFound,
          links: [
            { href: "/move", label: "Move" },
            { href: "/listings", label: d.listings.crumb },
            { href: "/news", label: d.news.crumb },
            { href: "/community", label: d.community.crumb },
            { href: "/contact", label: d.contact.crumb },
          ],
        };
        return [l, t] as const;
      }),
    ),
  ) as Record<Locale, NotFoundTexts>;
  return <NotFoundBody texts={texts} />;
}
