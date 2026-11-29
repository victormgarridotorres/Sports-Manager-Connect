import { notFound } from "next/navigation";

/** Cualquier dirección que no existe dentro de un idioma muestra la 404 traducida ([locale]/not-found.tsx). */
export default function CatchAll() {
  notFound();
}
