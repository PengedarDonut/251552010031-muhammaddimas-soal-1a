# SOAL 1A — Personalisasi Halaman Profil Mahasiswa saat Build

> **Mata Kuliah:** Networking and Cloud Computing
> **Tipe:** Praktik

---

## Pengumpulan

> Simpan semua file dan screenshot dalam **repo GitHub** dengan format nama:
> **`nim-nama-soal-1a`**
> Contoh: `2024SI001-azkakayyzka-soal-1a`

- File `Dockerfile` dan `docker-compose.yml` buatanmu
- Screenshot output `cat index.html` di dalam container (semua placeholder sudah terganti)
- Screenshot halaman di browser menampilkan data pribadimu dengan tampilan CSS yang rapi

---

## Deskripsi Soal

File `html/index.html` dan `html/style.css` sudah disediakan. Di dalam `index.html` terdapat teks-teks **PLACEHOLDER** yang harus diganti secara otomatis dengan data pribadimu **pada saat proses build image Docker** — bukan diubah secara manual di file HTML.

**Tugasmu:**
Buat `Dockerfile` dan `docker-compose.yml` dari nol sehingga ketika perintah build dijalankan, seluruh teks placeholder pada halaman HTML terganti dengan data aslimu secara otomatis.

---

## File yang Sudah Tersedia (jangan diubah)

### `html/index.html`

```html
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Profil NAMA_PLACEHOLDER</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>

  <div class="bg-blur bg-blur--1"></div>
  <div class="bg-blur bg-blur--2"></div>
  <div class="bg-blur bg-blur--3"></div>

  <main class="container">

    <div class="card profile-card">
      <div class="avatar-ring">
        <div class="avatar">
          <span class="avatar-emoji">👨‍💻</span>
        </div>
      </div>
      <div class="badge">
        <span class="badge-dot"></span>
        Mahasiswa Aktif
      </div>
      <h1 class="name">NAMA_PLACEHOLDER</h1>
      <p class="nim">NIM: NIM_PLACEHOLDER</p>
      <div class="divider"></div>
      <div class="info-row">
        <span class="info-icon">🎓</span>
        <span class="info-text">PRODI_PLACEHOLDER</span>
      </div>
      <div class="info-row">
        <span class="info-icon">🏛️</span>
        <span class="info-text">KAMPUS_PLACEHOLDER</span>
      </div>
    </div>

    <div class="grid">
      <div class="card">
        <div class="card-icon">💡</div>
        <h2 class="card-title">Minat di IT</h2>
        <p class="card-body">MINAT_PLACEHOLDER</p>
      </div>
      <div class="card">
        <div class="card-icon">🚀</div>
        <h2 class="card-title">Alasan Memilih IT</h2>
        <p class="card-body">ALASAN_PLACEHOLDER</p>
      </div>
      <div class="card">
        <div class="card-icon">🎯</div>
        <h2 class="card-title">Cita-cita Karir</h2>
        <p class="card-body">CITA_PLACEHOLDER</p>
      </div>
      <div class="card">
        <div class="card-icon">🛠️</div>
        <h2 class="card-title">Tech Stack</h2>
        <div class="tags">
          <span class="tag">Docker</span>
          <span class="tag">Linux</span>
          <span class="tag">Nginx</span>
          <span class="tag">HTML</span>
          <span class="tag">CSS</span>
          <span class="tag">Git</span>
        </div>
      </div>
    </div>

    <footer class="footer">
      <p>Dibangun dengan <span class="heart">♥</span> menggunakan Docker &amp; Nginx</p>
      <p class="footer-sub">Networking and Cloud Computing · UAS Praktik 2026</p>
    </footer>

  </main>
</body>
</html>
```

### `html/style.css`

```css
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

:root {
  --primary:       #6c63ff;
  --primary-light: #a29bfe;
  --secondary:     #fd79a8;
  --accent:        #00cec9;
  --dark:          #0f0f1a;
  --dark-card:     #1a1a2e;
  --text:          #e0e0e0;
  --text-muted:    #8888aa;
  --border:        rgba(255, 255, 255, 0.07);
  --shadow:        0 8px 32px rgba(0, 0, 0, 0.5);
  --radius:        18px;
}

html { font-size: 16px; }

body {
  min-height: 100vh;
  background-color: var(--dark);
  font-family: 'Segoe UI', system-ui, sans-serif;
  color: var(--text);
  line-height: 1.6;
  overflow-x: hidden;
  padding: 40px 20px 60px;
}

/* ── Animated Background Blobs ── */
.bg-blur {
  position: fixed; border-radius: 50%;
  filter: blur(80px); opacity: 0.18;
  pointer-events: none; z-index: 0;
  animation: float 10s ease-in-out infinite alternate;
}
.bg-blur--1 { width:500px; height:500px; background:var(--primary);   top:-100px;  left:-150px; animation-duration:12s; }
.bg-blur--2 { width:400px; height:400px; background:var(--secondary); bottom:-80px; right:-100px; animation-duration:9s; animation-delay:-3s; }
.bg-blur--3 { width:300px; height:300px; background:var(--accent);    top:50%; left:50%; transform:translate(-50%,-50%); animation-duration:15s; animation-delay:-6s; }
@keyframes float {
  from { transform: translate(0,0) scale(1); }
  to   { transform: translate(30px,20px) scale(1.08); }
}

/* ── Layout ── */
.container {
  position: relative; z-index: 1;
  max-width: 860px; margin: 0 auto;
  display: flex; flex-direction: column; gap: 24px;
}

/* ── Glass Card ── */
.card {
  background: linear-gradient(135deg, rgba(255,255,255,0.05) 0%, rgba(255,255,255,0.02) 100%);
  border: 1px solid var(--border);
  border-radius: var(--radius);
  padding: 32px;
  backdrop-filter: blur(12px);
  box-shadow: var(--shadow);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}
.card:hover { transform: translateY(-4px); box-shadow: 0 16px 48px rgba(0,0,0,0.6); }

/* ── Profile Card ── */
.profile-card {
  text-align: center;
  padding: 48px 32px 36px;
  background: linear-gradient(145deg,
    rgba(108,99,255,0.12) 0%,
    rgba(253,121,168,0.08) 50%,
    rgba(0,206,201,0.06) 100%);
  border-color: rgba(108,99,255,0.25);
}

.avatar-ring {
  display: inline-flex; align-items: center; justify-content: center;
  width: 110px; height: 110px; border-radius: 50%;
  background: linear-gradient(135deg, var(--primary), var(--secondary));
  padding: 3px; margin-bottom: 20px;
  animation: pulse-ring 2.5s ease-in-out infinite;
}
@keyframes pulse-ring {
  0%,100% { box-shadow: 0 0 0 0 rgba(108,99,255,0.5); }
  50%      { box-shadow: 0 0 0 12px rgba(108,99,255,0); }
}
.avatar {
  width:100%; height:100%; border-radius:50%;
  background: var(--dark-card);
  display:flex; align-items:center; justify-content:center;
}
.avatar-emoji { font-size: 3rem; line-height: 1; }

.badge {
  display: inline-flex; align-items: center; gap: 6px;
  background: rgba(0,206,201,0.12); border: 1px solid rgba(0,206,201,0.3);
  color: var(--accent); font-size: 0.78rem; font-weight: 600;
  letter-spacing: 0.05em; text-transform: uppercase;
  padding: 4px 14px; border-radius: 999px; margin-bottom: 16px;
}
.badge-dot {
  width:7px; height:7px; border-radius:50%; background:var(--accent);
  animation: blink 1.5s ease-in-out infinite;
}
@keyframes blink { 0%,100%{opacity:1} 50%{opacity:0.3} }

.name {
  font-size: 2rem; font-weight: 700; letter-spacing: -0.02em;
  background: linear-gradient(90deg, #fff 0%, var(--primary-light) 60%, var(--secondary) 100%);
  -webkit-background-clip: text; -webkit-text-fill-color: transparent;
  background-clip: text; margin-bottom: 6px;
}
.nim {
  font-size: 0.9rem; color: var(--text-muted);
  font-family: 'Courier New', monospace;
  letter-spacing: 0.08em; margin-bottom: 24px;
}
.divider {
  width:48px; height:2px;
  background: linear-gradient(90deg, var(--primary), var(--secondary));
  border-radius:99px; margin: 0 auto 24px;
}
.info-row { display:flex; align-items:center; justify-content:center; gap:10px; margin-bottom:10px; }
.info-icon { font-size:1.1rem; }
.info-text  { font-size:0.92rem; color:var(--text-muted); }

/* ── Grid ── */
.grid { display:grid; grid-template-columns:repeat(2,1fr); gap:20px; }

/* ── Info Cards ── */
.card-icon  { font-size:1.8rem; margin-bottom:12px; }
.card-title {
  font-size:0.8rem; font-weight:700; letter-spacing:0.1em;
  text-transform:uppercase; color:var(--primary-light); margin-bottom:10px;
}
.card-body { font-size:0.92rem; color:var(--text-muted); line-height:1.7; }

/* ── Tags ── */
.tags { display:flex; flex-wrap:wrap; gap:8px; margin-top:4px; }
.tag {
  font-size:0.75rem; font-weight:600; padding:4px 12px;
  border-radius:999px; border:1px solid rgba(108,99,255,0.4);
  background:rgba(108,99,255,0.1); color:var(--primary-light);
  letter-spacing:0.04em; transition:background 0.2s, border-color 0.2s;
}
.tag:hover { background:rgba(108,99,255,0.25); border-color:var(--primary); }

/* ── Footer ── */
.footer { text-align:center; padding-top:8px; font-size:0.82rem; color:var(--text-muted); line-height:1.8; }
.heart  { color:var(--secondary); }
.footer-sub { font-size:0.75rem; opacity:0.6; }

/* ── Responsive ── */
@media (max-width: 600px) {
  body { padding:24px 14px 48px; }
  .grid { grid-template-columns:1fr; }
  .name { font-size:1.6rem; }
  .card { padding:24px 20px; }
  .profile-card { padding:36px 20px 28px; }
}
```

---

## Yang Harus Kamu Buat

### 1. `Dockerfile`
Buat Dockerfile yang menggunakan `nginx:alpine` sebagai base image, menyalin file HTML/CSS ke dalam image, dan memastikan semua teks placeholder berikut terganti otomatis dengan data pribadimu **saat proses build** — tanpa menyentuh file HTML secara langsung.

| Placeholder | Data yang Harus Menggantikan |
|-------------|------------------------------|
| `NAMA_PLACEHOLDER` | Nama lengkapmu |
| `NIM_PLACEHOLDER` | NIM-mu |
| `PRODI_PLACEHOLDER` | Program studimu |
| `KAMPUS_PLACEHOLDER` | Nama kampusmu |
| `MINAT_PLACEHOLDER` | Minat IT-mu |
| `ALASAN_PLACEHOLDER` | Alasanmu memilih IT (kalimat lengkap) |
| `CITA_PLACEHOLDER` | Cita-cita karirmu (kalimat lengkap) |

### 2. `docker-compose.yml`
Buat file docker-compose yang:
- Menjalankan image hasil build pada port yang berbeda dengan anggota kelompokmu
- Memungkinkan semua nilai personal di atas diteruskan ke proses build dari file konfigurasi ini

---

## Hasil yang Diharapkan

Setelah menjalankan:
```bash
docker-compose up -d --build
```

- Buka browser di `http://ip_address_kamu:<port_kamu>` → halaman menampilkan **nama dan data aslimu**, bukan teks `PLACEHOLDER`
- Jalankan perintah berikut dan pastikan tidak ada satu pun teks `_PLACEHOLDER` yang tersisa:
  ```bash
  docker-compose exec web cat /usr/share/nginx/html/index.html
  ```

---

## Bukti Pengerjaan

**Mahasiswa:** Azka Kayyizka · NIM: 2024SI001  
**Port:** `8101` | **Tanggal:** 03 Juli 2026

### Perintah yang Dijalankan

```bash
docker compose up -d --build
```

### Verifikasi Placeholder

```bash
$ docker compose exec web grep "PLACEHOLDER" /usr/share/nginx/html/index.html
# (tidak ada output) → PASSED: semua placeholder sudah terganti
```

### Screenshot `cat /usr/share/nginx/html/index.html`

```html
<title>Profil Azka kayyzka</title>
...
<h1 class="name">Azka kayyzka</h1>
<p class="nim">NIM: 2024SI001</p>
...
<span class="info-text">Sistem Informasi</span>
<span class="info-text">STMIK Tazkia</span>
...
<p class="card-body">Cloud Computing dan DevOps</p>
<p class="card-body">Teknologi adalah kunci perubahan dunia. Saya ingin menjadi bagian dari inovasi yang memberikan dampak nyata bagi masyarakat.</p>
<p class="card-body">Menjadi profesional teknologi yang handal dan terus berkembang mengikuti kebutuhan industri digital masa depan.</p>
```

### Screenshot Browser

![Soal 1A — Tampilan Browser](screenshot.png)