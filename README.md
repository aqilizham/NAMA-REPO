# Sistem Sukarelawan 2026

Aplikasi pengurusan sukarelawan untuk pendaftaran, saringan, penempatan, latihan, kehadiran, kit, sokongan, audit trail dan laporan CSV. Frontend ialah static HTML/CSS/JavaScript dan Supabase digunakan untuk Auth, PostgreSQL serta Row Level Security.

## Deployment

Hosting utama projek ini ialah **Vercel**. URL production akan direkodkan di sini selepas projek `lokalrepo-com/sistem-sukarelawan-2026` diimport ke Vercel.

Repositori sudah Vercel-ready:

- `index.html` berada di root.
- Tiada build framework atau `package.json` diperlukan.
- `vercel.json` menyediakan security headers asas.
- Redirect authentication ditentukan daripada domain semasa melalui `window.location`, jadi ia menyokong domain Vercel tanpa hard-coded GitHub Pages URL.
- `supabase-config.js` mengandungi Supabase URL dan publishable key untuk frontend.

### Tetapan import Vercel

1. Import repository `lokalrepo-com/sistem-sukarelawan-2026`.
2. Framework Preset: `Other`.
3. Root Directory: `.`.
4. Build Command: kosong.
5. Output Directory: kosong/default.
6. Deploy branch: `main`.

Selepas Vercel memberikan domain production, tambah domain tersebut di Supabase:

- Authentication → URL Configuration → Site URL
- Authentication → URL Configuration → Redirect URLs

Gunakan format:

```text
https://NAMA-PROJEK.vercel.app/
https://NAMA-PROJEK.vercel.app
```

## Fail Penting

- `index.html`: shell aplikasi dan script loading.
- `styles.css`: reka bentuk dan responsive layout.
- `supabase-config.js`: Supabase URL dan publishable key.
- `supabase-client.js`: Supabase client initializer.
- `auth.js`: login, register, logout dan profile loading.
- `services.js`: service untuk sukarelawan, permohonan, saringan, kehadiran, laporan, audit dan sokongan.
- `app.js`: UI dan event binding.
- `vercel.json`: konfigurasi deployment Vercel.
- `supabase/schema.sql`: schema, constraints, trigger dan helper function.
- `supabase/rls-policies.sql`: Row Level Security policies.
- `supabase/user-management-migration.sql`: approval status dan Pengurusan Pengguna.
- `supabase/account-status-access-migration.sql`: sekatan akses mengikut status akaun.
- `supabase/seed-demo-data.sql`: data demo pilihan.

## Supabase Production

Frontend menggunakan konfigurasi berikut:

```js
window.SUKARELAWAN_SUPABASE_CONFIG = {
  url: "https://YOUR_PROJECT_REF.supabase.co",
  anonKey: "YOUR_SUPABASE_PUBLISHABLE_KEY"
};

window.SUKARELAWAN_DEMO_MODE = false;
```

`anonKey` atau publishable key memang dibenarkan berada dalam frontend. Keselamatan data bergantung pada RLS. Jangan masukkan `service_role` atau secret key ke dalam frontend, Vercel atau repository.

## Akaun dan Peranan

User baharu didaftarkan sebagai:

- Role: `Sukarelawan`
- Status: `Menunggu Kelulusan`

Admin Induk boleh mengaktifkan akaun dan menetapkan role melalui modul `Pengurusan Pengguna`.

| Role | Akses |
| --- | --- |
| Admin Induk | Urus semua data, pengguna, role, status dan export. |
| Admin Kluster | Urus data dalam kluster sendiri. |
| Admin Venue | Urus penempatan, latihan, kehadiran dan kit venue. |
| Ketua Unit | Rekod latihan dan kehadiran untuk unit sendiri. |
| Sukarelawan | Lihat dan kemas kini profil, permohonan dan tiket sendiri. |

RLS dikuatkuasakan di database, bukan sekadar pada paparan frontend.

## Run Local

Daripada folder repository:

```bash
python -m http.server 8080
```

Kemudian buka:

```text
http://localhost:8080/
```

## Testing Production

- Login dan logout berjaya.
- Registration dan confirmation email kembali ke domain Vercel.
- Akaun `Menunggu Kelulusan` tidak mendapat akses dashboard penuh.
- Admin Induk boleh mengaktifkan akaun dan menetapkan role.
- Akses data mematuhi kluster, venue dan unit.
- CSV export tertakluk kepada RLS.
- Data kekal selepas refresh, clear cache dan login dari peranti lain.

## Limitasi

- User invitation atau penciptaan akaun secara admin mesti dilakukan melalui Supabase Dashboard atau Auth Admin API dalam trusted server environment.
- SMS/WhatsApp, PayGate, SponsorHub dan AssistAI masih integration placeholder.
- Backup production perlu diurus melalui Supabase backup plan.
