# State Offset Synchronization with Collision and Obstacle Avoidance

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.23990691.svg)](https://doi.org/10.5281/zenodo.23990691)

This repository contains MATLAB/Simulink code for time-varying formations of planar vehicles. The formation is controlled by state offset synchronization, and a velocity-dependent potential field steers the vehicles around each other and around static obstacles. For comparison, the same formation is also simulated with a classical distance-only potential field.

The code accompanies the paper *State Offset Synchronization with Velocity-Dependent Potentials for Collision-Aware Time-Varying Formations*, submitted to the 2027 European Control Conference (ECC). The preprint is available on [Zenodo](https://doi.org/10.5281/zenodo.23990691).

**Authors:**\
Šimon Lehký, *Czech Technical University in Prague, Czech Republic*\
Kristian Hengster-Movrić, *Czech Technical University in Prague, Czech Republic*\
Tomáš Haniš, *Czech Technical University in Prague, Czech Republic*

<p align="center">
  <img src="velocity_based_potential_field/fig/preview/compare_fields.png" width="75%" alt="Paths of the two followers with the velocity-dependent and the distance-only potential field">
</p>
<p align="center"><em>Paths of the two followers with the velocity-dependent (solid) and the distance-only (dashed) potential field: follower exchange (left) and passing two obstacles (middle, right).</em></p>

## Contents

| Folder | Content |
| --- | --- |
| [`velocity_based_potential_field`](velocity_based_potential_field) | The method of the paper: rigid and parallel turns, a follower exchange and a formation passing two obstacles, with the velocity-dependent potential field (Figs. 1–5). |
| [`distance_only_potential_field`](distance_only_potential_field) | The baseline: the same follower exchange and obstacle passing with a distance-only potential field (dashed paths in Fig. 5). |
| `videos` | Videos saved by the animation scripts. |

## Getting started

The code needs MATLAB R2024b or newer with Simulink and the Control System Toolbox.

```bash
git clone https://github.com/simonlehky/state-offset-sync-avoidance.git
```

In MATLAB, run each script from its own folder, since all paths are relative:

```matlab
cd velocity_based_potential_field/m/straight_move
str_run_sim    % simulate a scenario and save it to mat/
str_run_plot   % plot the saved results, one section per figure
str_run_visu   % animate the formation
```

The runs shown in the paper are already saved in the `mat/` folders, so the figures can be plotted right away.

## Citation

If you use this code, please cite the paper

Š. Lehký, K. Hengster-Movrić and T. Haniš, "State Offset Synchronization with Velocity-Dependent Potentials for Collision-Aware Time-Varying Formations," submitted to the 2027 European Control Conference (ECC), 2026. Preprint: https://doi.org/10.5281/zenodo.23990691

```bibtex
@unpublished{lehky2026state,
  author = {Lehk{\'y}, {\v{S}}imon and Hengster-Movri{\'c}, Kristian and Hani{\v{s}}, Tom{\'a}{\v{s}}},
  title  = {State Offset Synchronization with Velocity-Dependent Potentials for Collision-Aware Time-Varying Formations},
  note   = {Submitted to the 2027 European Control Conference (ECC); preprint on Zenodo},
  year   = {2026},
  doi    = {10.5281/zenodo.23990691}
}
```

## Acknowledgment

This research was co-funded by the European Union under the project ROBOPROX (reg. no. CZ.02.01.01/00/22_008/0004590) and supported by the Grant Agency of the CTU (grant no. SGS25/144/OHK3/3T/13).

## License

The code is released under the [BSD 3-Clause License](LICENSE).

© 2026 Šimon Lehký / Czech Technical University in Prague
