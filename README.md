<div align="center">

# 🎬 CineMatch — AI Movie Recommendation System

**Discover your next favourite film.** A stylish, content-based movie recommender that matches films by genre, cast, director and themes — with real posters and trailers.

![HTML5](https://img.shields.io/badge/HTML5-E34F26?logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?logo=javascript&logoColor=black)
![No Frameworks](https://img.shields.io/badge/dependencies-none-success)
![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)

</div>

---

## ✨ Overview

CineMatch helps users find movies they'll love. It analyses a curated library of **138 acclaimed films** and recommends similar titles using a **content-based filtering** engine (cosine similarity over genres, cast, director, themes and era) — all running entirely in the browser with **zero backend and no build step**.

> Built as a single, self-contained `index.html`: open it and it just works.

## 🚀 Features

- **Smart recommendations** — content-based filtering with cosine similarity; every film links to "More like this" with a live match score.
- **Personalised "For You"** — rate films with ⭐ and get tailored picks that update instantly.
- **Real posters & trailers** — pulls official artwork and YouTube trailers from TMDB (with a graceful gradient-art fallback so it never looks broken).
- **Instant search** — live suggestions across titles, directors, genres and cast.
- **Browse & filter** — genre chips, sort by rating / year / title, and a 🎲 *Surprise Me* pick.
- **Cinematic UI** — dark glassmorphism theme, animated gradients, smooth transitions, fully responsive.
- **Private by design** — ratings and settings are stored locally in your browser; no data leaves the device.

## 🧠 How the recommendation engine works

Each film is converted into a weighted "feature soup" — genres (×3), themes (×2), director (×2), cast and decade. These tokens form a term-frequency vector, and similarity between two films is the **cosine** of the angle between their vectors:

```
similarity(A, B) = (A · B) / (‖A‖ × ‖B‖)
```

For the personalised feed, every rated film contributes a signed weight (liked films pull similar titles up, disliked ones push them down), and the unrated catalogue is ranked by the aggregate score.

## 🛠️ Tech stack

- **HTML5 / CSS3 / vanilla JavaScript** — no frameworks, no bundler.
- **TMDB API** — posters and trailer metadata (optional; keyless Apple iTunes fallback for posters).
- **YouTube embed** — in-app trailer playback.

## ▶️ Run it locally

**Option 1 — just open it:** double-click `index.html`. (Posters show as styled gradient art unless served over http — see below.)

**Option 2 — with real posters/trailers (recommended):** double-click **`serve.bat`** (needs Python or Node). It serves the folder at `http://localhost:8000` so posters load automatically and trailers play inline.

Or manually:

```bash
# from the project folder
python -m http.server 8000
# then open http://localhost:8000
```

## 🔑 Configuration (optional)

For TMDB-quality posters on every title plus **inline** trailers, click the **🖼️ Posters** button in the app and paste a free **TMDB API key** (v3) from [themoviedb.org](https://www.themoviedb.org/settings/api). The key is saved in your browser only. Without a key, posters still load over http via Apple's iTunes API.

## ☁️ Deployment

This is a static site — host it anywhere:

- **GitHub Pages** — repo **Settings → Pages → Source: `main` / root**. Live at `https://<username>.github.io/<repo>/` with free HTTPS.
- **AWS** — Amplify Hosting (drag-and-drop) or S3 + CloudFront. Full instructions in [`DEPLOY-AWS.md`](./DEPLOY-AWS.md).
- **Netlify / Vercel / Cloudflare Pages** — drag the folder in.

> Serving over **HTTPS** is recommended so posters and inline trailers work for all visitors.

## 📁 Project structure

```
.
├── index.html        # the entire app (UI + data + recommendation engine)
├── serve.bat         # one-click local server (Windows)
├── deploy.sh         # one-command AWS S3 deploy
├── DEPLOY-AWS.md     # AWS deployment guide
└── README.md
```

## 📄 License

Released under the [MIT License](./LICENSE).

---

<div align="center">
Made with 🍿 by <b>vardan</b>
</div>
