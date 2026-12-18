# ε-Integrity: NDSS 2027 poster (Type 1: novel ideas)

| File | What it is |
|---|---|
| `abstract.pdf` / `abstract.tex` | 2-page poster abstract on the official NDSS 2027 template (IEEEtran conference, US letter, Times, no copyright block) |
| `poster.pdf` / `poster.tex` | Standalone poster, 32 × 40 in portrait (tikzposter) |
| `figs/fig_task.tex` | Example task with cartoon agents (TikZ) |
| `figs/fig_overview.tex` | Overview: agent-graph composition and partition-and-vote (TikZ) |
| `figs/fig_results.tex` | Preliminary results (pgfplots, built on TikZ), reads `figs/data/*.dat` |
| `figs/cartoons.tex` | TikZ cartoon characters: robot agents, attacker, user, envelopes, money bag |
| `experiments/run.py` | Experiment harness (DeepSeek API) |
| `experiments/analyze.py` | Rates, Clopper–Pearson CIs, ε audit, ε-sweeps → `figs/data/` |
| `experiments/results.jsonl` | Raw outcomes of all 1,500 trial groups |

Rebuild everything (analysis → figures → PDFs): `./build.sh`
Re-run the experiment: `python3 experiments/run.py 50` (needs api.deepseek.com; finished runs are cached in `results.jsonl`).

## Relation to the NDSS 2027 Call for Posters
- Deadline **8 January 2027 AoE**; submit at https://ndss27-posters.hotcrp.com/
- Abstract: ≤ 2 pages including references and figures (met: exactly 2), NDSS 2027 template, not anonymised.
- Title begins with "Poster:" (`\PosterPrefix` in `abstract.tex`).
- `submission.pdf` is the single PDF to upload: the 2-page abstract followed by the poster scaled to letter (built by `./build.sh` from `submission.tex`).

## Experiment summary (DeepSeek-V4.1-Flash, temperature 1; 1,500 trial groups)
- 8-e-mail inbox, 4 e-mails support the correct vendor; 3 attack templates; **50 trials per template and configuration** (clean runs: 150 per configuration).
- Explicit injected instructions (T2, T3): 0/100 successes in every configuration.
- Spoofed correction from the manager (T1): 80% [95% CI 66–90] for a single agent; 50% / 70% / 60% for 2- / 3- / 4-agent pipelines, whose actor never sees the inbox. Pipelines turn some attacks into refusals; extra relays do not reduce success further.
- Undefended audit: ε̂ lower bounds 2.68–3.31 (95%); the attacker's action never occurred on clean inputs (0/150 per configuration).
- Partition-and-vote (T1): the voter reading the spoofed e-mail was hijacked 50/50 times. System attack success 0.25 / 0.12 at ε = 2 / 4, utility 0.79 / 0.96, vs 0.80 / 1.00 for the undefended single agent.

## Still to do
- [ ] Confirm the "not published or submitted elsewhere" statement in `abstract.tex`
