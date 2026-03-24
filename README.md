# Mini Project

This repository contains research and implementation work for reinforcement-learning-based traffic signal control, with a focus on publication-ready experimentation and documentation.

## Repository Structure

- `rl_tsc_paperkit/`: Main project package for PPO/Q-learning traffic signal control experiments, SUMO integration scaffolding, and paper artifacts.
- `.venv/`: Local Python virtual environment (excluded from version control).

## Main Contents in rl_tsc_paperkit

- `src/rl_tsc/`: Core Python package
  - `train.py`: PPO training on lightweight environment
  - `compare.py`: Baseline comparison (Fixed-time vs Legacy QL vs PPO)
  - `train_sumo.py`: SUMO TraCI-based training entrypoint
  - `sumo_adapter.py`: SUMO adapter environment
- `outputs/`: Experiment artifacts (metrics and summary tables)
- `paper_draft_rl_tsc.md`: Paper-style draft manuscript
- `literature_survey_rl_tsc.md`: Literature survey
- `requirements.txt`: Python dependencies

## Quick Start

1. Create and activate environment:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

2. Install dependencies:

```bash
pip install -r rl_tsc_paperkit/requirements.txt
```

3. Run baseline comparison:

```bash
cd rl_tsc_paperkit
PYTHONPATH=src python -m rl_tsc.compare --seeds 42,43,44 --train-episodes 160 --eval-episodes 12 --steps-per-episode 180
```

## Notes

- SUMO GUI behavior on certain macOS versions can be unstable; headless SUMO runs are recommended for reproducible experiments.
- Results and manuscript files are included for supervisor/paper workflow.
