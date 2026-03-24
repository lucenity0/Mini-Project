# Professor-Ready Results Table (Auto-Filled)

| Method | Mean Reward (95% CI) | Mean Queue (95% CI) | Max Wait (95% CI) | Emergency Served Rate (95% CI) |
|---|---:|---:|---:|---:|
| fixed_time | -0.847 +/- 0.008 | 243.528 +/- 0.980 | 90.472 +/- 0.054 | 0.938 +/- 0.062 |
| legacy_ql | -0.814 +/- 0.017 | 230.696 +/- 5.820 | 90.445 +/- 0.054 | 0.972 +/- 0.054 |
| ppo | -0.835 +/- 0.023 | 238.992 +/- 3.726 | 90.500 +/- 0.000 | 1.000 +/- 0.000 |

## Headline Delta vs Fixed-Time
- PPO queue reduction: 1.86%
- PPO max-wait reduction: -0.03%

## Notes
- Lower queue and max-wait are better.
- Higher emergency served rate is better.
- Use this table directly in meeting slides and replace with SUMO-linked runs next.