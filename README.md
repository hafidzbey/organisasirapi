<p align="center">
  <img src="assets/logo.svg" alt="OrganisasiRapi logo" width="640">
</p>

<h1 align="center">OrganisasiRapi</h1>
<p align="center"><strong>Website dan portal pengurus, tanpa drama ganti periode.</strong></p>
<p align="center">
  <img alt="Status" src="https://img.shields.io/badge/status-planned%20wave%203-0F766E">
  <img alt="Founder" src="https://img.shields.io/badge/founder-Abdulloh%20Hafidz-111827">
</p>

## Status

**Planned — Wave 3 (prioritas pertama di wave ini), belum dibangun.** Repo ini berisi logo, brand detail, dan rencana produk. Belum ada client, user, atau penjualan.

Repo ini saat ini berisi logo, brand detail, dan rencana produk. Kode menyusul setelah tahap build/QA produk ini selesai — tidak ada fitur yang diklaim live.

## Masalah

Website organisasi kampus/komunitas sering mati, pendaftaran anggota berserakan di form terpisah, preorder merch manual, dan data hilang setiap ganti pengurus.

## Untuk siapa

Organisasi kampus, himpunan, dan komunitas Indonesia dengan pengurus berganti tiap periode.

## Flow MVP

1. Website organisasi live dengan profil, pengurus, dan pengumuman.
2. Pengurus publish event sendiri dari admin portal.
3. Pendaftaran anggota/komite online dengan rekap otomatis.
4. Preorder merch dengan rekap pesanan dan pembayaran.

## Fitur & arah produk

- Admin portal yang bisa dipakai pengurus tanpa developer.
- Event, pendaftaran, dan preorder dalam satu rumah.
- Serah terima periode: data tetap ada meski pengurus berganti.

## Roadmap

- [ ] Satu organisasi pilot dari jaringan founder.
- [ ] Template portal yang bisa dipakai ulang antar-organisasi, batas fitur tegas.
- [ ] Referral antar-organisasi di kampus yang sama.

## Catatan stack produk ini

Belum ada kode. Target: template website + portal multi-organisasi, peran pengurus, rekap pendaftaran/preorder.

## Tech Stack & Architecture

> Status jujur: bagian ini adalah **arsitektur target / rencana integrasi**. Kode di repo ini belum tentu sudah memakai stack di bawah — lihat bagian Status untuk kondisi sebenarnya. Tidak ada klaim integrasi yang belum terjadi.

| Lapisan | Pilihan target | Catatan |
|---|---|---|
| Frontend | Next.js + TypeScript | App Router, server components bila cocok |
| UI | shadcn/ui + Tailwind CSS | Komponen dimiliki sendiri di repo, bukan black box |
| Autentikasi | Better Auth (pilihan utama) | Clerk dicatat sebagai alternatif bila kebutuhan berubah |
| Backend & data | Supabase (Postgres + Storage) | Row Level Security wajib aktif di semua tabel user |
| Deploy | Vercel dan/atau Cloudflare | Dipilih per produk berdasarkan kebutuhan edge/storage |
| Email transaksional | Resend (rencana) | Hanya setelah domain pengirim terverifikasi |

Kode integrasi Supabase sudah ada di repo ini dan siap dihubungkan nanti: `src/lib/supabase/client.ts` (browser client, anon key, aman mode demo tanpa env), `src/lib/supabase/server.ts` (server client, service role hanya di server), `src/lib/env.ts` (validasi env: demo vs production), dan `supabase/migrations/0001_init.sql` (tabel inti produk ini + `owner_id` + RLS default-deny + policy owner-only). Langkah menghubungkan project ada di [docs/SUPABASE.md](docs/SUPABASE.md). **Belum ada project Supabase live yang terhubung ke repo ini.**

Prinsip: rahasia hanya lewat environment variables (lihat `.env.example`, tanpa nilai), tidak ada secret di repo, dan setiap tabel Supabase yang menyimpan data user wajib RLS sebelum dipakai produksi.

## Brand

| Elemen | Detail |
|---|---|
| Nama | OrganisasiRapi (working title — menunggu cek brand/trademark final sebelum peluncuran komersial) |
| Tagline | Website dan portal pengurus, tanpa drama ganti periode. |
| Logo | `assets/logo.svg` — mark geometris original + wordmark, terbaca di ukuran kecil |
| Warna utama | `#0F766E` |
| Warna aksen | `#F59E0B` |
| Warna latar lembut | `#F0FDF9` |
| Tipografi | Headline: Plus Jakarta Sans tebal. Body: Inter. Kesan resmi tapi ramah kampus. |
| Voice/tone | Rapi, jelas, Bahasa Indonesia formal-santai. Menjual ketertiban dan kontinuitas, bukan fitur berlebih. |

## Founder

Dibangun oleh **Abdulloh Hafidz** (Hafidz Dev) — full-stack developer & SEO dari Indonesia.
Portfolio: [abdullohhafidz.web.id](https://abdullohhafidz.web.id)

Produk ini bagian dari portofolio 10 produk yang dibangun bertahap dengan prinsip:
produk benar-benar dipakai user nyata dulu, baru fitur dan credit menyusul.
Angka user/penjualan hanya dilaporkan apa adanya — nol disebut nol.

## Lisensi

All rights reserved — prototype, not open source. Kode dan brand di repo ini milik Abdulloh Hafidz; repo publik untuk transparansi build-in-public, bukan lisensi penggunaan.
