# Modrinth Scraper: Minecraft Mods, Modpacks and Downloads

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/modrinth-projects)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.0005%20per%20project-brightgreen)](#pricing)

**Export Minecraft mods, modpacks, resource packs, shaders, plugins and data packs from Modrinth with downloads, followers, categories, loaders, game versions, license, client and server side support, created and updated dates, source code, issues, wiki and Discord links.** Search by keyword, filter by type, loader or game version, or list the most downloaded projects. No API key.

Modrinth hosts 171,096 projects. Fabric API leads with 294 million downloads, and Sodium follows with 259 million.

**Try it now →** [apify.com/Turboextract/modrinth-projects](https://apify.com/Turboextract/modrinth-projects)

---

## Why this exists

- Modrinth shows one project page at a time.
- Comparing mods by downloads, loaders and game versions means a lot of clicking.
- There is no export for a search or a list of new projects.
- Mod authors and server owners need project data in one sheet.

---

## Who this is for

- **Mod and modpack authors** tracking their downloads against similar projects
- **Server owners** finding plugins and mods for a game version and loader
- **Minecraft creators and YouTubers** spotting trending mods before they blow up
- **Game studios and marketers** researching the Minecraft modding scene
- **Researchers** studying open source game communities

---

## What you get

```json
{
  "slug": "sodium",
  "title": "Sodium",
  "projectType": "mod",
  "description": "A high-performance rendering engine replacement for Minecraft, which greatly improves frame rates and reduces micro-stutter.",
  "downloads": 259174712,
  "followers": 43262,
  "categories": ["optimization"],
  "loaders": ["fabric", "neoforge", "quilt"],
  "latestGameVersion": "26.3",
  "gameVersionCount": 37,
  "clientSide": "required",
  "serverSide": "unsupported",
  "license": "LicenseRef-Polyform-Shield-1.0.0",
  "created": "2021-01-03",
  "updated": "2026-11-28",
  "sourceCode": "https://github.com/CaffeineMC/sodium",
  "url": "https://modrinth.com/mod/sodium"
}
```

The sample is shortened. Rows also include the author, organization, game version list, issues, wiki, Discord and icon links.

---

## How it works

```mermaid
flowchart LR
    A[Search, type, loader, version] --> B[Modrinth search API]
    B --> C[Matching projects]
    C --> D[Project details]
    D --> E[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Add **Search** words, like `shaders`, or leave it empty for the most downloaded projects.
3. Optional: pick **Project types**, like `modpack`, **Loaders**, like `fabric`, or **Game versions**, like `1.21.1`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~modrinth-projects/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"projectTypes": ["modpack"], "loaders": ["fabric"], "maxResults": 100}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/modrinth-projects").call(run_input={"searchQueries": ["minimap"], "gameVersions": ["1.21.1"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["title"], row["downloads"], row["loaders"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `searchQueries` | sodium | Words to search projects |
| `projectSlugs` | – | Exact slugs or Modrinth links |
| `projectTypes` | – | mod, modpack, resourcepack, shader, plugin or datapack |
| `loaders` | – | fabric, forge, neoforge, quilt, paper and more |
| `gameVersions` | – | Minecraft versions, like 1.21.1 |
| `categories` | – | optimization, adventure, technology and more |
| `sort` | downloads | Downloads, follows, newest, updated or relevance |
| `includeDetails` | true | Loaders and source, issues, wiki and Discord links |
| `minDownloads` | 0 | Skip projects with fewer downloads |
| `updatedWithinDays` | 0 | Only projects updated in the last N days |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.0005 per project delivered.** 1,000 projects cost $0.50.

| Option | 1,000 projects |
|---|---|
| **Modrinth Scraper** | **$0.50** |
| Writing your own API client | hours |
| Copying from modrinth.com by hand | days |

---

## Common use cases

- **Download tracking**: your mods and your rivals', every day
- **Server setup**: every plugin for Paper on a game version
- **Trend spotting**: newest projects with fast growing downloads
- **Version support checks**: which mods already support the latest Minecraft
- **Datasets**: Minecraft modding metadata for research or AI

---

## Tips for best results

- Set **Sort** to `Newest` and **Min downloads** to 1,000 to catch new hits early.
- Combine **Loaders** and **Game versions** to see what works on your exact setup.
- Turn off **Include details** for a faster list straight from search.

---

## Pairs well with

- [Steam Games and Prices](https://apify.com/Turboextract/steam-games-prices): games with prices and reviews
- [GitHub Trending Repos](https://apify.com/Turboextract/github-trending-repos): trending open source projects
- [Flathub Apps](https://apify.com/Turboextract/flathub-apps): Linux desktop apps

---

## FAQ

**Do I need a key?** No. The actor uses the public Modrinth API.

**Does it cover CurseForge?** No. It reads Modrinth only.

**Are downloads all time?** Yes. Modrinth counts every download since the project was published.

**Can I list one creator's projects?** Search by the project names you know, or filter the most downloaded list by author in your spreadsheet.

**How fresh is the data?** Live. New versions show up within minutes.

---

## SEO keywords

Modrinth scraper, Minecraft mods list, Modrinth API export, Minecraft modpack downloads, Fabric mods dataset, Minecraft plugin finder, Minecraft shader list, Modrinth download statistics

---

## Support

- Actor page: https://apify.com/Turboextract/modrinth-projects
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
