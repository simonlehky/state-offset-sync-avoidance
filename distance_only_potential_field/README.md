# Formations with a Distance-Only Potential Field

This folder contains the baseline for the comparison in the paper: the same straight-move formation of double-integrator agents under **state offset synchronization**, with **collision and obstacle avoidance** by a classical **distance-only potential field**. The field is the one from Chapter 9 of the master's thesis [Distributed Output Synchronization Control of UGV Formations](https://hdl.handle.net/10467/178440). Its follower exchange and its formation passing two obstacles are the dashed paths in Fig. 5 of the paper.

The code accompanies the paper *State Offset Synchronization with Velocity-Dependent Potentials for Collision-Aware Time-Varying Formations*, submitted to the 2027 European Control Conference (ECC) (see [Citation](#citation)). The method of the paper is in [`../velocity_based_potential_field`](../velocity_based_potential_field).

**Authors:**\
Šimon Lehký, *Czech Technical University in Prague, Czech Republic*\
Kristian Hengster-Movrić, *Czech Technical University in Prague, Czech Republic*\
Tomáš Haniš, *Czech Technical University in Prague, Czech Republic*

<p align="center">
  <img src="fig/preview/form2_str_form_iii_coa_2d.png" width="49%" alt="Follower exchange with the distance-only potential field">
  <img src="fig/preview/form3_str_form_iii_coa_3d.png" width="49%" alt="Formation passing two obstacles above the obstacle potential">
</p>
<p align="center"><em>Double-integrator agents with the distance-only potential field. Left: the followers exchange their places; the right panel enlarges the exchange. Right: a line formation passes two obstacles, drawn above the potential of the obstacles.</em></p>

## Contents

- [Overview](#overview)
- [Model](#model)
- [Scenarios](#scenarios)
- [Comparison with the velocity-dependent field](#comparison-with-the-velocity-dependent-field)
- [Folder structure](#folder-structure)
- [Requirements](#requirements)
- [Usage](#usage)
- [Defining a scenario](#defining-a-scenario)
- [Output](#output)
- [Citation](#citation)
- [License](#license)

## Overview

As in the velocity-based folder, a virtual leader, agent 0, and two followers drive straight ahead at 10 m/s and communicate over the directed chain 0 → 1 → 2. The followers synchronize their states, shifted by time-varying offsets, with the leader, so the offsets set the shape of the formation and the leader its motion. Every input component is saturated to ±5 m/s².

The avoidance forces here depend on distance only: they push the agents apart whenever they are close, whether they approach each other, move apart or drive side by side. A formation whose prescribed spacing lies within the range of the field is therefore permanently distorted, and the force acts only along the line between the two agents. In an exactly aligned head-on exchange this force only brakes the followers; a small white noise on the inputs breaks the symmetry and lets them pass each other.

## Model

The agents are planar double integrators with the position $`p_i = [x_i, y_i]^\top`$ and the velocity $`v_i`$. The formation control is the same state offset synchronization as in [`../velocity_based_potential_field`](../velocity_based_potential_field/README.md#state-offset-synchronization), with the feedback gain from the algebraic Riccati equation (`icare` in `str_ctrl_form.m`).

The avoidance potential is a Gaussian of the distance $r$ between follower $i$ and the other follower or an obstacle centre,

```math
U(r) = \eta \exp\Big( -\big( (r - R)/\rho \big)^{q} \Big), \qquad F_i = -\nabla_{p_i} U ,
```

centred on the circle of radius $R$: the safety distance between the followers, or the radius of the obstacle. The force $`F_i`$ acts along the line through the two positions. It is summed over the other follower and over all obstacles and enters the input of follower $i$ as an acceleration. The forces are computed in the MATLAB Function blocks `collision_avoidance1`, `collision_avoidance2`, `obstacle_avoidance1` and `obstacle_avoidance2` of `sim/str_form_iii.slx`.

The parameters are set per scenario in `str_run_sim.m`, and the safety distance in `str_init_form.m`:

| Avoidance | Scenario | $`\eta`$ (`eta`) | $`\rho`$ (`rho`) | $q$ (`q`) | $R$ |
| --- | :-: | :-: | :-: | :-: | --- |
| collisions | 2 | 5000 | 0.65 m | 2 | 3 m, the safety distance `safety_dist` |
| obstacles | 3 | 2200 | 5.4 m | 2 | 5 m, the radius of each obstacle |

They are tuned to the same safety limits as the velocity-dependent field: a clearance of 3 m between the followers and no entry into the obstacles.

**Offset changes.** With `goc = true` (gradual offset change), the offsets move linearly from the old to the new value at the rate `dVel` in m/s, so a change of the offset by $d$ metres takes $`d / \mathrm{dVel}`$ seconds. With `goc = false`, they change in a step.

## Scenarios

| Scenario | What happens | Avoidance | Saved run | Figure |
| :-: | --- | --- | --- | --- |
| 1 | formation reconfiguration: the column spreads into a line abreast and returns to a column | – | `form1_iii_goc.mat` | `fig/form1_str_form_iii.pdf` |
| 2 | follower exchange: the followers swap their places in the column | collisions | `form2_iii_coa_goc.mat` | `fig/form2_str_form_iii_coa_2d.pdf` |
| 3 | a line abreast passes two obstacles of radius 5 m | obstacles | `form3_iii_coa_goc.mat` | `fig/form3_str_form_iii_coa_3d.pdf` |

The obstacles are the same as in the velocity-based folder, centred at (40, −11) m and (120, 11) m. Note that the obstacle scenario is number 3 here but number 4 in [`../velocity_based_potential_field`](../velocity_based_potential_field/README.md#maneuvers).

<p align="center">
  <img src="fig/preview/form1_str_form_iii.png" width="60%" alt="Formation reconfiguration without avoidance">
</p>
<p align="center"><em>Scenario 1: the column spreads into a line abreast and returns to a column, without avoidance.</em></p>

## Comparison with the velocity-dependent field

<p align="center">
  <img src="../velocity_based_potential_field/fig/preview/compare_fields.png" width="75%" alt="Paths with the velocity-dependent and the distance-only potential field">
</p>
<p align="center"><em>Fig. 5 of the paper: paths of the followers with the velocity-dependent (solid) and the distance-only (dashed) potential field, in the follower exchange (left) and when passing the two obstacles (middle, right). The dashed exchange is shifted along x so that the followers pass each other at the same point.</em></p>

With the same safety limits, the distance-only field makes the followers deviate almost twice as far, and in the exchange they pass each other only after the noise has built up a lateral offset. Fig. 5 is plotted in the velocity-based folder by `str_plot_compare_ECC.m`, from copies of `mat/form2_iii_coa_goc.mat` and `mat/form3_iii_coa_goc.mat` saved there as `form2_dididi_coa_dist_only.mat` and `form4_dididi_coa_dist_only.mat`. After simulating scenarios 2 or 3 again, copy the new files there under these names to update Fig. 5.

## Folder structure

```
distance_only_potential_field/        # this folder
├── m/
│   ├── str_run_sim.m                 # settings and avoidance parameters; simulates a scenario and saves it to mat/
│   ├── str_run_plot.m                # plots, one section per figure
│   ├── str_run_visu.m                # animation of the formation, optionally saved as a video
│   ├── str_init_form.m               # simulation time, input limit, safety distance, disturbances
│   ├── str_get_form_scen.m           # initial states and offsets of each scenario
│   ├── str_ctrl_form.m               # agent dynamics and the feedback gain K
│   ├── str_obstacle_grid.m           # obstacles: centres and radii
│   ├── str_load_data.m               # loads a saved run for plotting
│   ├── visu_2d.m                     # 2D animation
│   ├── mat/                          # saved runs
│   └── plot/                         # plot scripts
├── sim/
│   ├── str_form_iii.slx              # Simulink model: formation of three double integrators with the distance-only field
│   └── lib_vehicle_dyn.slx           # library: vehicle model, input limits, disturbances
├── fig/                              # figures as PDF
│   └── preview/                      # PNG copies of the figures, for this README
└── README.md
velocity_based_potential_field/       # velocity-dependent potential field, the method of the paper
```

## Requirements

- MATLAB R2024b or newer; the Simulink models are saved in R2024b and do not open in older releases
- Simulink
- Control System Toolbox, for `icare` and the LTI System blocks

## Usage

All scripts use paths relative to the folder `m/`, so first change to it in MATLAB:

```matlab
cd distance_only_potential_field/m
```

**Simulation.** The settings are at the top of `str_run_sim.m`:

```matlab
save_mat = true;    % save the run to mat/
goc = true;         % gradual offset change

ang = 0;            % rotation of the whole scenario [rad]
dx = 10; dy = 0;    % initial velocity of the formation [m/s]

scenario = 2;       % 1: reconfiguration, 2: follower exchange, 3: obstacles

model = 'iii';      % double integrators
```

| Setting | Values | Meaning |
| --- | --- | --- |
| `save_mat` | `true`, `false` | save the run to `mat/form<scenario>_iii[_coa][_goc].mat`; `_coa` if the scenario uses avoidance, `_goc` with the gradual offset change |
| `goc` | `true`, `false` | offsets change linearly at the rate `dVel` or in a step; all saved runs use `true` |
| `ang` | angle in rad | rotates the initial positions, velocities and offsets of the whole scenario |
| `dx`, `dy` | speed in m/s | initial velocity of the formation; `dx` is also the spacing of the agents in metres |
| `scenario` | `1`, `2`, `3` | scenario from the table in [Scenarios](#scenarios); it also selects the avoidance and its parameters |
| `model` | `'iii'` | double-integrator agents, the only model of this folder |

Then run `str_run_sim`. It sets up the scenario (`str_init_form`, `str_ctrl_form`, `str_obstacle_grid`), simulates `sim/str_form_iii.slx` and saves the result. The simulation ends after `max_time` = 60 s, set in `str_init_form.m`, or earlier once the leader reaches its final position at x = 250 m.

**Plots.** `str_run_plot.m` is divided into sections, one per figure. Each section sets the scenario, whether avoidance is on (`coa`) and `goc`, then calls a script in `plot/`. Run a single section with *Run Section* (Ctrl+Enter, or Cmd+Enter on a Mac). With `save_fig = true`, the figure is also saved as a PDF to `fig/`; with `name_fig = true`, it gets a title.

**Animation.** `str_run_visu.m` replays a saved run as a 2D animation of the formation. With `save_vid = true`, the animation is saved as `form<scenario>_str_iii.mp4` to `videos/` in the repository root. That folder is not part of the repository, so create it first.

## Defining a scenario

The scenarios are the branches of `str_get_form_scen.m`. The follower exchange (scenario 2):

```matlab
elseif scenario == 2
    % double integrators initial conditions
    x00 =  0*dx; y00 =  0*dy; dx00 = dx; dy00 = 0;    % leader
    x10 = -1*dx; y10 = -1*dy; dx10 = dx; dy10 = 0;    % follower 1
    x20 = -2*dx; y20 =  1*dy; dx20 = dx; dy20 = 0;    % follower 2
    % time-varying offsets
    delta01_1 = [20; 0];
    delta12_1 = [-10; 0];
    delta01_2 = [20; 0];
    delta12_2 = [-10; 0];
    % offsets change time
    t_change1 = 2;
    t_change2 = 15;
    % velocity increase when formation changes
    dVel = 2.5;
```

| Field | Meaning |
| --- | --- |
| `xK0`, `yK0` | initial position of agent `K` (0 is the leader) in m; x points north, y east |
| `dxK0`, `dyK0` | initial velocity of agent `K` |
| `delta01_1`, `delta12_1` | position offsets from `t_change1` on: `delta01` is the offset between the leader and follower 1, $`p_0 - p_1`$, and `delta12` between the followers, $`p_1 - p_2`$ |
| `delta01_2`, `delta12_2` | position offsets from `t_change2` on |
| `t_change1`, `t_change2` | times of the two offset changes in s |
| `dVel` | rate of the gradual offset change in m/s |

Before the first change, the offsets are the initial distances between the agents. The obstacles are columns `[x; y; radius]` of the matrix `obstacles` in `str_obstacle_grid.m`.

## Output

**Data.** `str_run_sim` saves the Simulink output `out` to `mat/`. `str_load_data.m` reads it into variables such as `iii_veh1`:

| Signal | Columns | Content |
| --- | --- | --- |
| `out.form` | 12 | states of the leader and the two followers, 4 per agent: $x$, $y$, $`\dot{x}`$, $`\dot{y}`$ |
| `out.form_in` | 6 | inputs of the three agents, 2 per agent |
| `out.offset` | 4 | reference offsets `delta01` and `delta12`, 2 each |
| `out.tout` | 1 | time in s |

**Figures** are saved as PDF to `fig/` by the plot scripts with `save_fig = true`.

## Citation

If you use this code, please cite the paper

Š. Lehký, K. Hengster-Movrić and T. Haniš, "State Offset Synchronization with Velocity-Dependent Potentials for Collision-Aware Time-Varying Formations," submitted to the 2027 European Control Conference (ECC), 2026.

```bibtex
@unpublished{lehky2026state,
  author = {Lehk{\'y}, {\v{S}}imon and Hengster-Movri{\'c}, Kristian and Hani{\v{s}}, Tom{\'a}{\v{s}}},
  title  = {State Offset Synchronization with Velocity-Dependent Potentials for Collision-Aware Time-Varying Formations},
  note   = {Submitted to the 2027 European Control Conference (ECC)},
  year   = {2026}
}
```

The distance-only potential field is described in Chapter 9 of

Š. Lehký, "Distributed output synchronization control of UGV formations," M.S. thesis, Faculty of Electrical Engineering, Czech Technical University in Prague, Czech Republic, 2026. [Online]. Available: https://hdl.handle.net/10467/178440

## License

The code is released under the [BSD 3-Clause License](../LICENSE).

© 2026 Šimon Lehký / Czech Technical University in Prague
