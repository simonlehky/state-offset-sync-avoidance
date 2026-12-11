# Distance-Only Potential Field

This folder contains the baseline for the comparison in the paper: the straight-move formation of double integrators with collision and obstacle avoidance by a classical distance-only potential field, from Chapter 9 of the master's thesis [Distributed Output Synchronization Control of UGV Formations](https://hdl.handle.net/10467/178440). The repulsion depends only on the distance between the agents, so it also acts on agents that move apart or side by side, and it pushes only along the line between them. In the head-on follower exchange, a small input noise lets the followers pass each other.

<p align="center">
  <img src="fig/preview/form2_str_form_iii_coa_2d.png" width="49%" alt="Follower exchange with the distance-only potential field">
  <img src="fig/preview/form3_str_form_iii_coa.png" width="49%" alt="Formation passing two obstacles with the distance-only potential field">
</p>
<p align="center"><em>Double-integrator agents with the distance-only potential field: follower exchange (left) and a formation passing two obstacles (right).</em></p>

## Scenarios

| Scenario | What happens | Avoidance |
| :-: | --- | --- |
| 1 | reconfiguration: the column spreads into a line abreast and returns to a column | – |
| 2 | follower exchange | collisions |
| 3 | a line abreast passes two obstacles | obstacles |

The obstacle scenario is number 3 here and number 4 in [`../velocity_based_potential_field`](../velocity_based_potential_field).

## Usage

Run the scripts from the folder `m/`:

```matlab
cd distance_only_potential_field/m
str_run_sim    % simulate the chosen scenario and save it to mat/
str_run_plot   % plot the saved results, one section per figure
str_run_visu   % animate the formation
```

The parameters of the potential field are set for each scenario in `str_run_sim.m`. Figures are saved to `fig/`, videos to `videos/` in the repository root.

Fig. 5 of the paper uses the runs of scenarios 2 and 3, copied to `../velocity_based_potential_field/m/straight_move/mat/` as `form2_dididi_coa_dist_only.mat` and `form4_dididi_coa_dist_only.mat`. After simulating them again, copy them there once more.

For the citation and the license, see the [main README](../README.md).
