# Wigner transport from the C19 centered update

This project derives a discrete Wigner equation for the free transverse
matter sector of the unchanged V3.7 C19 action. The native interpretation
uses **positive-frequency packets** on odd-sided periodic cubic lattices, a
strictly stable native timestep (`0 < h` and `425 * h^2 < 4`), and two
consecutive input layers prepared from the same mode amplitudes. The exact
Wigner update acts on the readout of this prepared branch; no arbitrary
interacting or nonlinear packet evolution is asserted.

For mean momentum `k` and half-separation `q`, the Wigner beat is the
amplitude of mode `k+q` times the conjugate amplitude of mode `k−q`.
During one native tick it acquires the phase of the first mode minus the
phase of the second. The proof inverts the spatial Fourier transform to
recover all these beats from the Wigner readout itself.

Summing over momentum gives the literal site intensity for the same packet.
Averaging over position gives the conserved power of each Fourier mode.
The full inverse momentum transform gives the two-site matter kernel.

| Result | Lean declaration |
| --- | --- |
| Both marginals on the action-derived packet | `C19Wigner.native_wigner_packet` |
| Closed native tick in Wigner coordinates | `C19Wigner.wigner_closed_native_tick` |
| Exact native phase at integer ticks | `C19Wigner.native_beat_power` |
| Reconstruction of the two-site kernel | `C19Wigner.wigner_site_kernel` |
| Even-period aliasing witness for this midpoint chart | `C19Wigner.even_period_endpoint_alias` |
| Long-wave Wigner streaming multiplier | `C19Wigner.wigner_streaming_multiplier` |
| Small-timestep limit of the kinetic coefficient | `C19Wigner.kineticCoefficient_small_step` |
| Cross-check with the native Ehrenfest velocity | `C19Wigner.ehrenfest_wigner_velocity_bound` |
| Uniform convergence on actual ticks for a fixed finite band | `C19Wigner.native_wigner_packet_converges` |
| Comparison with the sampled real-coordinate shear | `C19Wigner.native_wigner_sampled_shear` |
| Normalized Wigner overlap equals squared site overlap | `C19Wigner.phaseSpaceInner_wigner_spatial` |
| Reversal and overlap preservation | `C19Wigner.phaseSpace_reversal`, `C19Wigner.native_wigner_overlap_conserved` |
| A strictly negative Wigner value at every tick | `C19Wigner.native_two_mode_negativity` |

At a fixed stable step `h`, the long-wave kinetic coefficient is
$D_h=6/(19\sqrt{1-361h^2/4})$. In the conventional negative-exponent time
phase the limiting streaming velocity is $2D_h k$, which approaches
$(12/19)k$ as $h$ tends to zero. The finite-band convergence proof compares
the whole native Wigner readout with the translated continuum packet
sampled at grid points. The bound is uniform in sites, channels, and
bounded nonnegative slow times. It accounts for floor-to-tick rounding
and retains the fixed-step coefficient. The real-coordinate comparison
uses an alias-free window for the doubled mean labels.

The overlap and inverse apply at finite lattice spacing. A two-mode
packet also has a negative site in its empty mean-momentum channel on
every tick at a stable timestep. Its magnitude is at least half the product of the two mode
magnitudes, with both marginals still nonnegative. The negative site
can change as the packet evolves.

The continuum comparison uses the standard free-particle Wigner equation.
[Daniel F. Styer, Phase Space Formulation](https://online.kitp.ucsb.edu/download/utheory03/styer/pdf/Styer.pdf#page=5).

The native anchor is the full action's first variation about its free
reference. The two transverse Ψ components follow the centered evolution,
and χ has zero first variation on that prepared branch. Wigner data are
derived from Ψ. The proofs use no simulations.

The original owner source was accepted in [LeanPool PR #1750](https://github.com/LeanPool/lean-pool/pull/1750).
This repository incorporates the exact accepted review refactors and claim
qualifications, with standalone owner import paths. See
[LEANPOOL_PARITY.md](LEANPOOL_PARITY.md) for the source receipt.

Run `python -X utf8 verify.py` with Lean 4.36.0 to build and audit the
owned modules and the seven exact accepted submission statements. See
[STAGES.md](STAGES.md) and [RED_TEAM.md](RED_TEAM.md).

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)

## Research preprint

[Wigner Transport and Interference from a Reciprocal Two-Field Lattice Action: Closed finite-grid evolution, exact marginals, interference negativity and a controlled slow-time limit in Lean 4](https://doi.org/10.5281/zenodo.25756895) (v1.0, [concept DOI](https://doi.org/10.5281/zenodo.25756894)); [paper archive](paper/README.md) includes the exact PDF, LaTeX source and checksums.
