# Velocity-Dependent Potential Field

This folder contains the simulations of the paper ([preprint](https://doi.org/10.5281/zenodo.23990691)). A virtual leader and two followers form a time-varying formation under state offset synchronization, and a velocity-dependent potential field handles collision and obstacle avoidance. The safety region of each pair of agents is an ellipse aligned with their relative velocity and stretched by their closing speed. The repulsion acts only while the agents approach each other, and its lateral component resolves head-on encounters.

<p align="center">
  <img src="fig/preview/str_form2_dididi_detail_coa.png" width="49%" alt="Follower exchange with collision avoidance">
  <img src="fig/preview/str_form4_dididi_2d_coa.png" width="49%" alt="Formation passing two obstacles">
</p>
<p align="center"><em>Double-integrator agents with the velocity-dependent potential field: follower exchange (left) and a formation passing two obstacles (right).</em></p>

## Maneuvers

| Folder in `m/` | Agents | Scenarios | Paper |
| --- | --- | --- | --- |
| `coordinated_turn` | harmonic oscillators | 1: rigid turn; 2: rigid turn past three obstacles | Fig. 1 |
| `independent_turn` | harmonic oscillators | 1: parallel turn | Fig. 2 |
| `straight_move` | double integrators | 1: reconfiguration; 2: follower exchange; 3: follower exchange via a diamond shape; 4: passing two obstacles | Figs. 3–5 |

<p align="center">
  <img src="fig/preview/cor_form1_hohoho.png" width="49%" alt="Rigid turn">
  <img src="fig/preview/ind_form_hohoho.png" width="49%" alt="Parallel turn">
</p>
<p align="center"><em>Harmonic-oscillator agents in the rigid turn (left) and the parallel turn (right).</em></p>

The Simulink models are in `sim/`. The avoidance forces are computed in the blocks `collision_avoidance` and `obstacle_avoidance` of the library `sim/lib_vehicle_dyn.slx`.

## Usage

Each maneuver has three scripts with their settings at the top. Run them from the maneuver's folder, e.g. `m/straight_move`:

- **`str_run_sim.m`** simulates the chosen `scenario` and saves the run to `mat/`. The avoidance parameters are in `str_init_form.m`, and the initial states and offsets in `str_get_form_scen.m`.
- **`str_run_plot.m`** has one section per figure; run a section with *Run Section*. With `save_fig = true`, the figure is saved as a PDF to `fig/straight_move/`.
- **`str_run_visu.m`** animates a saved run. With `save_vid = true`, the video is saved to `videos/` in the repository root.

The two turns have the same scripts with the prefixes `cor_` and `ind_`.

## Figures of the paper

| Figure | Plot script in `m/` |
| --- | --- |
| Fig. 1 | `coordinated_turn/plot/cor_plot_form_ECC.m` |
| Fig. 2 | `independent_turn/plot/ind_plot_form_ECC.m` |
| Fig. 3a | `straight_move/plot/str_plot_form_detail_ECC.m`, scenario 2 |
| Fig. 3b | `straight_move/plot/str_plot_form_ECC.m`, scenario 4 |
| Fig. 4 | `straight_move/plot/str_plot_safety_dist_ECC.m` |
| Fig. 5 | `straight_move/plot/str_plot_compare_ECC.m` |

Fig. 5 uses the distance-only runs from [`../distance_only_potential_field`](../distance_only_potential_field), copied to `m/straight_move/mat/` as `form2_dididi_coa_dist_only.mat` and `form4_dididi_coa_dist_only.mat`.

For the citation and the license, see the [main README](../README.md).
