import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Gioochat - Captura y Gestión de Leads",
  description: "Plataforma multiempresa de captura y gestión de leads de bajo costo",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="es">
      <body className="antialiased">{children}</body>
    </html>
  );
}
