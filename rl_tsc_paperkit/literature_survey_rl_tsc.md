# Literature Survey: RL-Based Traffic Signal Control in Mixed Traffic

## 1. Scope and Motivation
Adaptive traffic signal control has moved from rule-based timing plans to data-driven control policies due to non-stationary demand, spillback effects, and heterogeneous vehicle behavior. Reinforcement learning has become a major direction because it can optimize sequential decisions directly from interaction with a simulator.

This survey focuses on literature relevant to your project goals:
1. PPO vs Q-learning for traffic signal control.
2. Explainability for RL traffic policies.
3. Curriculum learning for mixed traffic (human + AV/CAV).
4. Emergency-priority handling and fairness trade-offs.

## 2. Classical and Value-Based RL Foundations
Early RL-TSC work commonly modeled single intersections using tabular Q-learning or DQN variants.

Key findings from this line:
1. Q-learning can outperform fixed-time under stationary demand and small state spaces.
2. Performance drops when state dimensionality, stochasticity, or heterogeneity increase.
3. Discretization choices strongly affect quality and transferability.

Practical implication for your paper:
- Q-learning is still a valid baseline and often strong in simple settings; it should not be treated as trivial.

Representative references:
1. Wiering, 2000. Multi-agent reinforcement learning for traffic light control.
2. Abdulhai et al., 2003. Reinforcement learning for true adaptive traffic signal control.
3. Van der Pol and Oliehoek, 2016. Coordinated deep RL for traffic lights.
4. Li et al., 2016. Traffic light control with deep policy-gradient methods.

## 3. Policy-Gradient and PPO in Traffic Control
Recent work shifted toward policy-gradient methods such as A2C/A3C/PPO due to stability and better handling of continuous or high-dimensional state abstractions.

Common findings:
1. PPO often provides smoother learning and lower variance than Q-style methods in complex settings.
2. PPO typically needs more careful tuning and larger training budgets.
3. Sample inefficiency remains a concern, especially with realistic networks.

Practical implication for your paper:
- PPO should be justified by scalability, stability, and modularity rather than assumed universal superiority.

Representative references:
1. Schulman et al., 2017. Proximal Policy Optimization Algorithms.
2. Ault and Sharon, 2021. Reinforcement learning benchmarks for traffic signal control.
3. Wei et al., 2019. PressLight and pressure-based signal control (deep RL family context).
4. Zheng et al., 2019. Diagnosing RL for traffic signal control.

## 4. Mixed-Traffic and Curriculum Learning
Mixed traffic (human-driven + AV/CAV) induces distribution shift and changing arrival/platoon behavior. Curriculum learning is used to stage complexity during training.

Common findings:
1. Staged training can improve convergence and robustness under demand shifts.
2. Curriculum design matters: progression schedule and regime balance affect final policy quality.
3. Policies trained only in one regime often fail to generalize to others.

Practical implication for your paper:
- Curriculum over AV ratio and demand is publishable when paired with controlled ablations.

Representative references:
1. Narvekar et al., 2020. Curriculum learning for RL (survey).
2. CAV-era mixed traffic studies using RL-TSC in SUMO/VISSIM settings.

## 5. Explainability and Trust in RL-TSC
Explainability is increasingly required for deployment-facing transportation AI.

Common techniques:
1. Feature attribution on policy logits or value estimates.
2. Counterfactual/perturbation analyses for policy sensitivity.
3. Regime-wise explanation consistency checks.

Practical implication for your paper:
- Explainability should be tied to operational variables (queue, phase age, emergency flag), not generic saliency images.

Representative references:
1. Explainable RL surveys (e.g., Puiutta and Veith, 2020).
2. Attribution methods adapted from integrated gradients and SHAP-style analyses.

## 6. Emergency Handling and Fairness
Many RL-TSC papers under-specify emergency handling. Hard overrides improve emergency delay but may induce starvation for non-priority approaches.

Common findings:
1. Bounded preemption and recovery phases reduce fairness collapse.
2. Reporting only mean delay is insufficient; max-wait/fairness metrics are needed.
3. Emergency metrics should include both response quality and collateral impact.

Practical implication for your paper:
- Your constrained preemption design is a meaningful contribution if paired with fairness reporting.

## 7. Current Gaps in Literature
Frequent weaknesses in published/working papers:
1. Weak reproducibility (single seed, no CIs).
2. Oversimplified benchmarks and no ablation.
3. Claims of superiority without robust statistical support.
4. Missing discussion of deployment constraints and safety/fairness trade-offs.

## 8. Positioning Statement for Your Paper
You can position your work as:
1. A reproducible PPO-based framework for mixed traffic signal control.
2. With explicit explainability and curriculum components.
3. With constrained emergency-preemption design and fairness-aware evaluation.
4. Benchmarked against fixed-time and legacy Q-learning under the same protocol.

## 9. Suggested Citation Set (Starter)
1. Schulman et al., 2017. Proximal Policy Optimization Algorithms.
2. Wiering, 2000. Multi-agent RL for traffic light control.
3. Abdulhai, Pringle, Karakoulas, 2003. RL for adaptive traffic signals.
4. Van der Pol and Oliehoek, 2016. Coordinated deep RL for traffic lights.
5. Wei et al., 2019. PressLight.
6. Zheng et al., 2019. Diagnosing RL for traffic signal control.
7. Ault and Sharon, 2021. RL benchmark perspectives for traffic signals.
8. Narvekar et al., 2020. Curriculum learning for RL.
9. Puiutta and Veith, 2020. Explainable reinforcement learning.

## 10. Direct Takeaway for Tomorrow's Presentation
1. Literature supports PPO as a scalable method for complex/non-stationary control.
2. Q-learning remains a strong baseline in low-dimensional stationary settings.
3. Your publishable angle is not only algorithm choice; it is rigor + explainability + curriculum + emergency trade-off analysis.
