# Example plans

Load any of these in Daily Coach: **History & settings → Your plan → Choose plan file**. Your progress is kept when you switch plans.

| File | Shape | What it shows |
|---|---|---|
| `daily-routine.yaml` | Daily routine | `rhythm.daily`, `weekdays` and `weekend` shortcuts, two habits, no tracks |
| `weekly-plan.yaml` | Weekly plan | `weeklyGoals` that reset every week, a different task each day, one-off `dates` |
| `fitness-and-reading.yaml` | Small program | A 4-week track, day-by-day subtasks (`days`), a habit with logged items, custom heatmap levels, YAML anchors |
| `spring-ledger-17-weeks.json` | Large program | 17 weeks, custom week fields used in templates (`{week.dsa}`, `{week.learn}`), study weekends via `dates`, two habits, four heatmaps with palettes |
| `six-month-backend-and-after-effects.json` | Large program, two tracks | 26 + 24 weeks with checklists and key questions; tasks without pre-filled subtasks (you add your own each day) |

## Adapting one

- Change `meta.title`, add `meta.owner` (your first name, for the coach) and optionally `meta.startDate`.
- In `spring-ledger-17-weeks.json`, the study weekends are listed under `dates` for Feb–May 2027: move them to your own dates, or put the weekend tasks in `rhythm.sat` / `rhythm.sun` to have them every week.
- Keep track ids stable once you've started, so your progress lines up when you load a revised plan.

The full format is in [GUIDELINE.md](../GUIDELINE.md) and [app/plan.schema.json](../app/plan.schema.json).
