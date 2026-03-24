# Methods Section Template (Directly Expandable)

## 1. Problem Formulation
This study considers adaptive traffic signal control as a Markov Decision Process (MDP), defined by $\mathcal{M}=(\mathcal{S},\mathcal{A},\mathcal{P},\mathcal{R},\gamma)$.

- State space $\mathcal{S}$: detector-derived queue features, current phase indicator, phase age, AV penetration estimate, and emergency-event flags.
- Action space $\mathcal{A}$: binary action set {hold current phase, switch to next phase} under safety constraints.
- Transition model $\mathcal{P}$: simulator-driven stochastic vehicle arrivals/departures.
- Reward $\mathcal{R}$: weighted combination of queue minimization, max-wait regularization, and switching smoothness.
- Discount factor $\gamma$: [INSERT VALUE].

### 1.1 Control Constraints
- Minimum green duration: [INSERT].
- Maximum emergency preemption duration: [INSERT].
- Recovery cooldown steps after preemption: [INSERT].

## 2. Environment and Simulation Settings
### 2.1 Simulator Configuration
- Simulator: SUMO [VERSION] with TraCI.
- Network: [single intersection / 2x2 extension].
- Demand regimes: [light, medium, heavy] with arrival rates [INSERT].
- Episode length: [INSERT] steps.
- Number of episodes: [INSERT].

### 2.2 Mixed-Traffic Modeling
- Vehicle classes: human-driven and AV/CAV.
- AV penetration levels: [0%, 25%, 50%, 75%, 100%].
- Route generation protocol: [INSERT].

## 3. RL Algorithm
### 3.1 PPO Backbone
We use Proximal Policy Optimization with actor-critic parameterization.

Objective:
$$
L^{\text{CLIP}}(\theta)=\mathbb{E}_t\left[\min\left(r_t(\theta)\hat{A}_t,\text{clip}(r_t(\theta),1-\epsilon,1+\epsilon)\hat{A}_t\right)\right]
$$
where $r_t(\theta)=\frac{\pi_\theta(a_t|s_t)}{\pi_{\theta_{\text{old}}}(a_t|s_t)}$.

Critic loss:
$$
L_V(\phi)=\mathbb{E}_t\left[(V_\phi(s_t)-\hat{R}_t)^2\right]
$$

Entropy regularization:
$$
L_H(\theta)=\mathbb{E}_t\left[H\left(\pi_\theta(\cdot|s_t)\right)\right]
$$

Total objective:
$$
L = L^{\text{CLIP}} - c_1 L_V + c_2 L_H
$$

### 3.2 Hyperparameters
Provide a fixed table:
- actor learning rate
- critic learning rate
- clip ratio
- GAE lambda
- entropy coefficient
- rollout horizon
- minibatch size
- update epochs

## 4. Emergency Preemption Design
Unlike hard overrides, we model constrained preemption:
1. Trigger: emergency detection event within threshold zone.
2. Action override: temporary priority phase if not currently active.
3. Cap: preemption duration limited to [INSERT].
4. Recovery: forced balancing period to mitigate starvation.

Report both emergency benefit and collateral cost:
- emergency vehicle delay reduction
- average delay change for non-priority approaches
- fairness degradation (max wait / Gini / percentile gap)

## 5. Explainability Module
### 5.1 Attribution Method
Use feature attribution on policy logits (e.g., integrated gradients or perturbation importance).

For each evaluated state $s$, compute attribution vector $\alpha(s)$ over input features.

### 5.2 Explainability Evaluation
- Attribution stability across nearby states.
- Alignment with ablation effect (remove feature, measure policy/performance impact).
- Regime-wise analysis: low vs high congestion.

Deliverables:
- feature-importance heatmaps
- per-decision attribution examples
- aggregate ranking of state features

## 6. Curriculum Learning Protocol
Define curriculum variable $\kappa_t$ controlling difficulty over training.

- Stage 1: low AV ratio / low demand volatility.
- Stage 2: moderate AV ratio and demand.
- Stage 3: high AV ratio and higher volatility.

Compare against no-curriculum baseline under equal total training budget.

Primary curriculum metrics:
- convergence speed (episodes to threshold)
- final evaluation performance
- stability across seeds

## 7. Baselines and Comparators
Mandatory baselines:
1. Fixed-time control.
2. Legacy Q-learning implementation.
3. PPO without explainability/curriculum augmentations (ablation baseline).

Optional baseline:
4. Classical adaptive traffic policy [INSERT].

## 8. Evaluation Metrics
Core metrics:
- average vehicle delay (s/veh)
- throughput (veh/hour)
- mean and max queue length
- max wait time / fairness metric
- phase switching frequency
- emergency response latency

Statistical reporting:
- number of seeds: [>=5]
- 95% confidence intervals
- pairwise significance tests (e.g., Welch t-test / Mann-Whitney as appropriate)

## 9. Reproducibility Protocol
- Fixed seed list: [INSERT SEEDS].
- Config-controlled runs with versioned hyperparameters.
- Train/eval split and deterministic evaluation mode.
- Public artifact list: configs, logs, plotting scripts, checkpoints.

## 10. Threats to Validity
- Simulator realism limits.
- Single-network topology bias.
- Detector noise mismatch against real deployments.
- Generalization limits without multi-intersection transfer tests.

## 11. Ethical and Deployment Notes
- Safety constraints in emergency prioritization.
- Fairness implications for non-priority traffic.
- Requirement for human oversight before field deployment.

## 12. Implementation Notes (for your draft)
Fill the following immediately:
1. Exact state vector definition.
2. Final reward coefficients and rationale.
3. SUMO route-generation details.
4. Seed table and run budget.
5. Statistical test selection rule.
