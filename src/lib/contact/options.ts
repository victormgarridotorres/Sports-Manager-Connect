export const contactTopics = ["general", "support", "partners", "press", "privacy"] as const;
export type ContactTopic = (typeof contactTopics)[number];
export const isContactTopic = (v: unknown): v is ContactTopic => typeof v === "string" && (contactTopics as readonly string[]).includes(v);
