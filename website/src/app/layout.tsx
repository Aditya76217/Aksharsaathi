import type { Metadata } from "next";
import { Inter, Outfit } from "next/font/google";
import "../styles/globals.css";

const inter = Inter({
  subsets: ["latin"],
  variable: "--font-inter",
  display: "swap",
});

const outfit = Outfit({
  subsets: ["latin"],
  variable: "--font-outfit",
  display: "swap",
});

export const metadata: Metadata = {
  title: "AksharSaathi - Dyslexia Assistive Tech for Indian Languages",
  description:
    "A gamified, NLP-powered learning platform helping Indian children with dyslexia develop reading and writing skills across multiple Indian languages.",
  keywords: [
    "dyslexia",
    "Indian languages",
    "learning disability",
    "Hindi",
    "children education",
    "assistive technology",
    "gamified learning",
    "NLP",
    "reading practice",
    "phonics",
  ],
  openGraph: {
    title: "AksharSaathi - Your Reading Companion",
    description:
      "Empowering Indian children with dyslexia through gamified, NLP-powered learning across 22+ Indian languages.",
    type: "website",
    locale: "en_IN",
  },
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en" className={`${inter.variable} ${outfit.variable}`}>
      <body>{children}</body>
    </html>
  );
}
