# Daily Coach

A desktop accountability app for anyone working through a plan: a morning check-in, a daily checklist, weekly goals with full-screen fireworks, habit counters, GitHub-style 365-day heatmaps, a backlog for unfinished work, and a local API so Claude Code can cheer you on (or scold you).

Phones already have plenty of habit trackers. Daily Coach lives on the laptop where the work actually happens: it starts with your computer, sits in the tray, and celebrates on top of whatever you're doing.

**Everything it tracks comes from one plan file** (YAML or JSON) that an AI can write for you. No code changes, ever.

## Download (Windows)

Go to **[Releases](https://github.com/ENAMINE1/daily-coach/releases/latest)** and download one:

| File | Size | Use it if |
|---|---|---|
| `DailyCoach-Setup-Windows.zip` | ~160 MB | You want it to just work |
| `DailyCoach-Lite-Windows.zip` | <1 MB | You have Node.js installed (the installer fetches the rest with npm) |

1. Wait for the download to finish, then right-click the zip → **Properties** → tick **Unblock** if you see it → OK.
2. Right-click → **Extract All**, open the folder, and double-click **Install.cmd**.
3. If Windows says "Windows protected your PC", click **More info → Run anyway** (the app isn't code-signed yet).

Daily Coach opens and lives in the system tray. It starts with your computer and updates itself from this repo, keeping your data.

## Make it yours in 5 minutes

The app starts with a small **Getting started** plan. To replace it:

1. Open **[GUIDELINE.md](GUIDELINE.md)**, copy the prompt in section 2, and fill in your goal and daily time.
2. Paste it into Claude (or any AI) together with GUIDELINE.md. Save the answer as `my-plan.yaml`.
3. In the app: **History & settings → Your plan → Choose plan file**. If anything's wrong, the app lists exactly what to fix.

Or start from an example and edit it:

| Example | What it is |
|---|---|
| [daily-routine.yaml](examples/daily-routine.yaml) | The same checklist every day, plus water and steps habits |
| [weekly-plan.yaml](examples/weekly-plan.yaml) | Weekly goals that reset each week, a different focus each day, one-off dated tasks |
| [fitness-and-reading.yaml](examples/fitness-and-reading.yaml) | A small 4-week program with day-by-day subtasks |
| [spring-ledger-17-weeks.json](examples/spring-ledger-17-weeks.json) | 17 weeks of Spring internals by building a payments ledger, DSA patterns, study weekends |
| [six-month-backend-and-after-effects.json](examples/six-month-backend-and-after-effects.json) | 26 weeks of backend + 24 weeks of After Effects, plus a daily DSA habit |

More in [examples/README.md](examples/README.md). Day-to-day changes need no file at all: the **Plan** tab lets you add, edit or remove tasks for any day.

## What's inside

- **Today:** your tasks with subtasks (add your own inline), habit counters, a coach line, and the week's key question
- **Heatmaps:** one per area of your plan, each in its own colour; flip through them with scroll, swipe or ← →
- **Backlog:** anything left unfinished on earlier days, to finish (counts today) or skip
- **Plan:** plan today, tomorrow or any day in the next month
- **This week / Journey:** weekly goals, checklists, and every week of a multi-week program
- **Morning check-in and 9 pm nudge**, with confetti, fireworks or a scolding on top of your screen
- **Light and dark themes**
- **Claude Code skill** (installed automatically): say "check on me", "plan tomorrow" or "I solved LRU Cache" in Claude Code

## For developers

Electron, plain JavaScript, no build step. Files in `app/` ship as-is.

```bash
# change files in app/, then:
node tools/release.mjs patch "One line describing the change"   # or minor / major / x.y.z
git add -A && git commit -m "Release x.y.z" && git push
```

Pushing a new version to `main` does two things automatically:

1. **Installed apps update themselves.** They check `app/manifest.json` on `main` at startup and every 4 hours, download only the changed files, verify their SHA-256 checksums, back up the old files, and restart.
2. **New installers are published.** The [Build installers](.github/workflows/release.yml) workflow validates the plans, builds both Windows zips (`tools/build-installers.sh`) and publishes a GitHub release for the new version. Run it by hand from the Actions tab if needed.

Forking? Change `UPDATE_BASE` in `app/main.js` to your own repo.

| Path | What |
|---|---|
| `app/main.js` | Main process: plan engine, storage, tray, overlays, local API, auto-updater |
| `app/plan.js`, `app/plan.schema.json` | Plan parsing (JSON/YAML), validation, defaults, and the JSON Schema |
| `app/plan.default.json` | The starter plan new users see |
| `app/renderer.js`, `index.html`, `app.css` | The UI |
| `app/SKILL.md` | Claude Code skill, synced to `~/.claude/skills/daily-coach/` on launch |
| `installer/` | Windows install / update / uninstall scripts |
| `examples/` | Example plans |

Local API (127.0.0.1:47820 only, browser requests refused): `GET /status`, `/log`, `/backlog`, `/plan`, `/plan-day`; `POST /complete`, `/habit`, `/week-item`, `/week-goal`, `/backlog`, `/plan-day`, `/plan`, `/celebrate`, `/boost`, `/scold`, `/message`, `/update`.
