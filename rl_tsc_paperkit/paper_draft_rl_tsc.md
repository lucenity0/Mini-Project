# Draft Paper Manuscript

## Title
Interpretable PPO-Based Adaptive Traffic Signal Control in Mixed Traffic with Curriculum Learning and Constrained Emergency Preemption

## Abstract
Traffic signal control in mixed traffic remains challenging due to non-stationary demand, heterogeneous vehicle behavior, and emergency-priority requirements. This study presents a reinforcement learning framework centered on Proximal Policy Optimization (PPO) for adaptive signal control, with two methodological extensions: curriculum learning over traffic-composition complexity and feature-attribution analysis for explainability. We benchmark PPO against fixed-time control and a legacy Q-learning baseline under a controlled, multi-seed protocol. The proposed pipeline uses a consistent state design (lane-queue proxies, phase index, phase age, mixed-fleet signal, and emergency flags), constrained action semantics (hold/switch), and bounded emergency preemption with post-preemption recovery to prevent starvation effects. Experimental results from three seeds show that PPO improves over fixed-time control on queue-related objectives, while legacy Q-learning remains competitive in the current lightweight benchmark. These findings support two conclusions: first, PPO is a viable and extensible policy-gradient backbone for complex traffic control settings; second, strong publication claims require controlled tuning and ablation to separate algorithmic merit from environment simplicity. The framework is designed for extension to headless SUMO experiments and reproducible comparative evaluation.

## 1. Introduction
Adaptive traffic signal control is a sequential decision problem under uncertainty. Classical fixed-time controllers are robust but cannot adapt to demand surges, while value-based RL methods such as Q-learning can adapt but may struggle with scalability and representation limitations. Policy-gradient methods, especially PPO, offer a practical alternative by directly optimizing stochastic policies with clipped updates.

This paper focuses on a publishable framing of an existing prototype by prioritizing:
1. Reproducible comparisons.
2. Interpretable policy behavior.
3. Mixed-traffic curriculum training.
4. Explicit emergency-preemption constraints.

## 2. Related Work
Early traffic RL studies used tabular or shallow value-based methods, showing gains over fixed-time in simple settings. More recent work adopts deep RL and policy-gradient algorithms for better scalability and stability. Parallel literature on explainable RL and curriculum learning provides tools for policy trust and generalization under distribution shift.

Research gap addressed here:
1. Many studies claim gains without robust statistical reporting.
2. Emergency handling is often hard-coded rather than analyzed as a constrained control trade-off.
3. Explainability is rarely integrated into routine RL-TSC evaluation.

## 3. Methodology
### 3.1 Problem Formulation
We model control as an MDP with:
1. State: queue features, phase, phase age, mixed-traffic proxy, emergency flag.
2. Action: binary hold/switch phase.
3. Reward: queue and wait penalties, switching penalties, emergency terms.

### 3.2 PPO Agent
The controller uses actor-critic PPO with clipped objective and entropy regularization. GAE is used for variance-reduced advantage estimation. Hyperparameters are fixed by configuration to support reproducibility.

### 3.3 Legacy Q-Learning Baseline
Legacy Q-learning discretizes aggregated queue and phase features into bins and learns a tabular action-value function with epsilon-greedy exploration.

### 3.4 Curriculum Learning
Training complexity is staged over episodes through a progression of AV ratio and demand difficulty. This is intended to improve robustness when moving from easier to harder traffic regimes.

### 3.5 Emergency Preemption
Emergency handling is constrained by:
1. Bounded preemption duration.
2. Controlled override logic.
3. Post-preemption recovery period.

This design enables evaluation of emergency benefit vs non-priority fairness impact.

## 4. Experimental Setup
### 4.1 Protocol
1. Seeds: 42, 43, 44.
2. Training episodes: 160.
3. Evaluation episodes: 12.
4. Steps per episode: 180.

### 4.2 Compared Methods
1. Fixed-time.
2. Legacy Q-learning.
3. PPO.

### 4.3 Metrics
1. Mean reward.
2. Mean queue.
3. Mean maximum wait.
4. Emergency served rate.
5. 95% confidence intervals across seeds.

## 5. Results
### 5.1 Quantitative Comparison
Using the current benchmark outputs in [outputs/comparison_summary.json](outputs/comparison_summary.json):

| Method | Mean Reward (95% CI) | Mean Queue (95% CI) | Max Wait (95% CI) | Emergency Served Rate (95% CI) |
|---|---:|---:|---:|---:|
| Fixed-time | -0.847 ± 0.008 | 243.528 ± 0.980 | 90.472 ± 0.054 | 0.938 ± 0.062 |
| Legacy QL | -0.814 ± 0.017 | 230.696 ± 5.820 | 90.445 ± 0.054 | 0.972 ± 0.054 |
| PPO | -0.835 ± 0.023 | 238.992 ± 3.726 | 90.500 ± 0.000 | 1.000 ± 0.000 |

### 5.2 Interpretation
1. PPO outperforms fixed-time on mean queue (about 1.86% reduction).
2. Legacy QL currently outperforms PPO on reward and queue in this simplified benchmark.
3. PPO achieves best emergency served rate in this run.

### 5.3 Paper-Safe Claim
A defensible claim from current evidence is:
- PPO is competitive and operationally promising, but not yet superior to legacy QL in the present lightweight environment.

## 6. Discussion: Why PPO Is Still the Main Research Direction
Even when not best in the current simplified benchmark, PPO remains a strong primary method for final publication because:
1. Better scalability to larger/continuous state abstractions.
2. Better integration with explainability tooling.
3. Better compatibility with non-stationary and multi-scenario training.
4. Easier extension to multi-intersection and SUMO-based realistic environments.

## 7. Limitations and Threats to Validity
1. Current benchmark environment is lightweight and may favor discretized Q-learning.
2. Three seeds are acceptable for pilot evidence but not exhaustive.
3. Additional SUMO headless experiments are needed for stronger external validity.

## 8. Conclusion
This work establishes a reproducible RL-TSC pipeline with PPO, curriculum learning, explainability, and constrained emergency preemption. Current results show PPO improving over fixed-time and delivering strong emergency-serving behavior, while legacy Q-learning remains stronger on queue and reward in the present benchmark. The immediate research priority is rigorous PPO tuning and broader SUMO-headless validation to support a stronger claim of PPO superiority under realistic mixed-traffic complexity.

## 9. Next-Step Plan for Final Submission
1. Run a larger seed set (at least 5).
2. Add PPO ablations (entropy, clip ratio, curriculum on/off).
3. Add one realistic SUMO headless scenario using the same metric protocol.
4. Report significance tests and confidence intervals in final tables.

## Appendix A. Reproducibility Artifacts
1. Training summary: [outputs/training_summary.json](outputs/training_summary.json)
2. Raw comparison rows: [outputs/comparison_raw.csv](outputs/comparison_raw.csv)
3. Summary stats: [outputs/comparison_summary.json](outputs/comparison_summary.json)
4. Auto table: [outputs/professor_results_table.md](outputs/professor_results_table.md)
