# GIOOCHAT V2 🚀

Plataforma multiempresa de captura y gestión de leads de bajo costo.

## 🎯 Características

- 📱 Formularios tipo chat (estilo WhatsApp)
- 🏢 Multiempresa y multiusuario
- 👥 4 roles: Super Admin, Admin, Supervisor, Vendedor
- 📊 CRM integrado con Kanban
- 🤖 Bot configurable con botones
- 🔔 PWA + Push Notifications
- 🎨 Branding personalizable por empresa
- 💬 Conversación bidireccional (vendedor ↔ prospecto)
- ⚡ Automatizaciones personalizables

---

## 🛠️ Stack Tecnológico

- **Frontend:** Next.js 14, React 18, TailwindCSS
- **Backend:** Next.js API Routes, Prisma ORM
- **Base de Datos:** PostgreSQL (Supabase)
- **Storage:** Supabase Storage
- **Deploy:** Vercel
- **Push Notifications:** Web Push API

---

## 📋 Setup Local

### 1. Instalar dependencias

```bash
npm install
```

### 2. Configurar variables de entorno

Crear archivo `.env.local`:

```bash
# Database
DATABASE_URL="postgresql://user:password@host:5432/gioochat"

# JWT Secret
JWT_SECRET="tu-secret-super-seguro-aqui"

# VAPID Keys (para push notifications)
NEXT_PUBLIC_VAPID_KEY="BDd3_hVL9fZi9Ybo..."
VAPID_PRIVATE_KEY="bdSiNzUhUP6piAxLH..."

# Supabase (opcional para storage)
NEXT_PUBLIC_SUPABASE_URL="https://xxx.supabase.co"
NEXT_PUBLIC_SUPABASE_ANON_KEY="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
```

### 3. Generar VAPID Keys

```bash
npx web-push generate-vapid-keys
```

### 4. Setup de base de datos

```bash
# Generar Prisma Client
npm run db:generate

# Crear tablas en BD
npm run db:push

# Abrir Prisma Studio (opcional)
npm run db:studio
```

### 5. Crear usuario Super Admin inicial

```bash
npm run seed
```

Esto creará:
- Email: `admin@gioochat.com`
- Password: `Admin123!`

### 6. Ejecutar en desarrollo

```bash
npm run dev
```

Abrir [http://localhost:3000](http://localhost:3000)

---

## 🚀 Deploy a Producción

### 1. Crear cuenta en Vercel

1. Ir a [vercel.com](https://vercel.com)
2. Conectar con GitHub
3. Importar repositorio

### 2. Configurar variables de entorno en Vercel

En el dashboard de Vercel:
- Settings → Environment Variables
- Agregar todas las variables del `.env.local`

### 3. Deploy

```bash
git push origin main
```

Vercel despliega automáticamente.

---

## 📊 Estructura del Proyecto

```
gioochat-v2/
├── app/                      # Next.js App Router
│   ├── api/                  # API Routes
│   │   ├── auth/            # Login, registro
│   │   ├── chat/            # Chat público, captura
│   │   ├── prospects/       # CRUD prospectos
│   │   └── automations/     # Automatizaciones
│   ├── dashboard/           # Dashboards por rol
│   ├── chat/                # Webchat público
│   └── login/               # Login page
├── components/              # Componentes React
├── lib/                     # Utilidades
│   ├── prisma.ts           # Prisma client
│   ├── auth.ts             # JWT utils
│   └── push.ts             # Push notifications
├── prisma/
│   ├── schema.prisma       # Schema de BD
│   └── seed.ts             # Datos iniciales
├── public/
│   ├── manifest.json       # PWA manifest
│   └── sw.js               # Service Worker
└── package.json
```

---

## 👥 Roles y Permisos

### Super Admin (tú)
- ✅ Ver todas las empresas
- ✅ Crear/editar empresas
- ✅ Crear/editar usuarios
- ✅ Analytics globales

### Admin (por empresa)
- ✅ Ver su empresa
- ✅ Crear/editar usuarios de su empresa
- ✅ Ver todos los leads
- ✅ Configurar bot
- ✅ Crear automatizaciones

### Supervisor
- ✅ Ver leads de su equipo
- ✅ Asignar leads
- ✅ Analytics de equipo

### Vendedor
- ✅ Ver sus leads asignados
- ✅ Chatear con prospectos
- ✅ Cambiar estado de leads

---

## 📱 Características Móviles

### PWA (Progressive Web App)
- Instalable en pantalla de inicio
- Funciona offline
- Experiencia de app nativa

### Push Notifications
- Notificaciones cuando vendedor escribe
- Vibración
- Click → Abre chat directo

---

## 🤖 Configuración del Bot

1. Dashboard → Bot Flow
2. Agregar nodos:
   - Mensaje simple
   - Botones con opciones
   - Captura de datos
   - Upload de archivos
3. Conectar flujo
4. Preview
5. Activar

---

## ⚡ Automatizaciones

1. Dashboard → Automatizaciones
2. Crear nueva:
   - **Cuando:** Tiempo, acción, sin interacción
   - **Si:** Condiciones opcionales
   - **Entonces:** Mover etapa, notificar, asignar
3. Activar

---

## 🔒 Seguridad

- ✅ Contraseñas hasheadas (bcrypt)
- ✅ JWT para autenticación
- ✅ Middleware de autorización por rol
- ✅ Validación de datos (Zod)
- ✅ Rate limiting (TODO)

---

## 📈 Costos

### Gratis (hasta escalar):
- Vercel: 100GB bandwidth
- Supabase: 500MB DB + 1GB storage
- GitHub: Repos ilimitados

### Pagos (cuando escale):
- Supabase Pro: $25/mes (8GB DB)
- Vercel Pro: $20/mes (si excede límites)

---

## 🐛 Debugging

### Logs en desarrollo:
```bash
npm run dev
# Ver consola del navegador para frontend
# Ver terminal para backend
```

### Logs en producción:
- Vercel Dashboard → Functions → Ver logs
- Sentry (recomendado para producción)

---

## 📞 Soporte

**Desarrollado por:** Claude + Geovanny Fallas
**Versión:** 2.0.0
**Fecha:** Mayo 2026

---

## 🎯 Roadmap

### ✅ Fase 1 (Completado)
- Setup básico
- Multiempresa
- Auth con roles

### 🔄 En desarrollo
- Bot configurable
- Automatizaciones
- PWA + Push

### 📅 Próximamente
- Integraciones (WhatsApp, CRM)
- Analytics avanzado
- Reportes

---

**¡Listo para capturar leads! 🚀**
