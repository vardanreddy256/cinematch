<div align="center">

# 🎬 CineMatch — AI Movie Recommendation System

**Discover your next favourite film.** A stylish, content-based movie recommender that matches films by genre, cast, director and themes — with real posters and trailers.

[![Live Demo](https://img.shields.io/badge/▶_Live_Demo-CineMatch-a855f7?style=for-the-badge)](https://vardanreddy256.github.io/cinematch/)

![HTML5](https://img.shields.io/badge/HTML5-E34F26?logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?logo=javascript&logoColor=black)
![No Frameworks](https://img.shields.io/badge/dependencies-none-success)
![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)

### 🔗 [**Open the live app →**](https://vardanreddy256.github.io/cinematch/)

</div>

---

## ✨ Overview

CineMatch helps users find movies they'll love. It analyses a curated library of **138 acclaimed films** and recommends similar titles using a **content-based filtering** engine (cosine similarity over genres, cast, director, themes and era) — all running entirely in the browser with **zero backend and no build step**.

> Built as a single, self-contained `index.html`: open it and it just works.

This repository contains **both** the deployed web app **and** a [machine-learning notebook](./ml/movie_recommender.ipynb) that implements and evaluates content-based and collaborative-filtering recommenders.

## 🚀 Features

- **Smart recommendations** — content-based filtering with cosine similarity; every film links to "More like this" with a live match score.
- **Personalised "For You"** — rate films with ⭐ and get tailored picks that update instantly.
- **Real posters & trailers — automatic** — official artwork and YouTube trailers load on their own via a built-in TMDB integration, with a keyless Apple iTunes fallback and generated gradient art as a last resort, so it never looks broken.
- **Instant search** — live suggestions across titles, directors, genres and cast.
- **Browse & filter** — genre chips, sort by rating / year / title, and a 🎲 *Surprise Me* pick.
- **Cinematic UI** — dark glassmorphism theme, animated gradients, smooth transitions, fully responsive.
- **Private by design** — ratings are stored locally in your browser; no data leaves the device.

## 📸 Screenshots

| Home / Browse | Movie details + recommendations |
| :---: | :---: |
| ![Home](screenshots/home.png) | ![Details](screenshots/detail.png) |

> _Add your own images to a `screenshots/` folder in the repo (matching the paths above), or update the links._

## 🧠 How the recommendation engine works

Each film is converted into a weighted "feature soup" — genres (×3), themes (×2), director (×2), cast and decade. These tokens form a term-frequency vector, and similarity between two films is the **cosine** of the angle between their vectors:

```
similarity(A, B) = (A · B) / (‖A‖ × ‖B‖)
```

For the personalised feed, every rated film contributes a signed weight (liked films pull similar titles up, disliked ones push them down), and the unrated catalogue is ranked by the aggregate score.

## 🤖 Machine-learning notebook

A complete ML study lives in [`ml/movie_recommender.ipynb`](./ml/movie_recommender.ipynb) — implementing and **evaluating** both major recommender approaches with scikit-learn:

- **Content-based filtering** — TF-IDF vectorisation of film metadata + cosine similarity.
- **Collaborative filtering** — SVD matrix factorisation over a user–ratings matrix to learn latent taste factors.
- **Evaluation** — train/test split with RMSE vs. a user-mean baseline, precision@k, and a latent-factor sweep.
- **Visualisations** — genre & rating distributions, a content-similarity heatmap, and prediction-error plots.

```bash
cd ml
pip install -r requirements.txt
jupyter notebook movie_recommender.ipynb
```

## 🛠️ Tech stack

- **HTML5 / CSS3 / vanilla JavaScript** — the web app (no frameworks, no bundler).
- **Python · pandas · scikit-learn · matplotlib / seaborn** — the machine-learning notebook.
- **TMDB API** — posters and official trailer metadata.
- **Apple iTunes Search API** — keyless poster fallback.
- **YouTube embed** — in-app trailer playback.

## ▶️ Run it locally

**Just open it:** download or clone the repo and double-click `index.html`.

**With guaranteed posters/trailers:** double-click **`serve.bat`** (needs Python or Node) — it serves the folder at `http://localhost:8000`. Serving over http/https avoids the browser restriction that blocks external requests on `file://` pages.

```bash
# or manually, from the project folder
python -m http.server 8000
# then open http://localhost:8000
```

## 🔑 Configuration

**None required.** Posters and trailers load automatically through a built-in TMDB integration. If TMDB is ever unreachable, the app automatically falls back to Apple's keyless iTunes artwork, and then to generated gradient art — with a request timeout so it never hangs.

> _Advanced:_ to use your own TMDB key, replace the `TMDB_DEFAULT_KEY` value near the top of the `<script>` in `index.html` with a free key from [themoviedb.org](https://www.themoviedb.org/settings/api).

## ☁️ Deployment

Live on **GitHub Pages** at **https://vardanreddy256.github.io/cinematch/**.

To deploy your own copy, push the project to a GitHub repository, then open **Settings → Pages → Source: `main` / `root`** and save. GitHub serves it over HTTPS in about a minute and automatically re-deploys on every push.

## 📁 Project structure

```
.
├── index.html        # the web app (UI + data + recommendation engine)
├── serve.bat         # one-click local server (Windows)
├── ml/                           # machine-learning project
│   ├── movie_recommender.ipynb   # TF-IDF content-based + SVD collaborative filtering + evaluation
│   ├── movies.csv                # 138-film dataset
│   ├── ratings.csv               # user ratings (collaborative filtering)
│   └── requirements.txt
├── screenshots/      # add your screenshots here
├── LICENSE
└── README.md
```

## 👤 Author

**Vardan Reddy**

- GitHub: [@vardanreddy256](https://github.com/vardanreddy256)
- Email: vardanreddydevalapalli@gmail.com

## 📄 License

Released under the [MIT License](./LICENSE).

---

<div align="center">
Made with 🍿 by <b>Vardan Reddy</b>
</div>
