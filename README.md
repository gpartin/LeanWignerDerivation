# Wigner transport from the C19 centered update

This project derives a discrete Wigner equation for the free transverse
matter sector of the unchanged V3.7 C19 action. It uses odd-sided periodic
cubic lattices and the stable Fourier branch of the native two-layer update.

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

At a fixed stable step `h`, the long-wave kinetic coefficient is
$D_h=6/(19\sqrt{1-361h^2/4})$. In the conventional negative-exponent time
phase the limiting streaming velocity is $2D_h k$, which approaches
$(12/19)k$ as $h$ tends to zero. These are results for individual
streaming multipliers. The exact finite-lattice identities apply to the
whole free packet, while the continuum claim concerns its symbol.

The continuum comparison uses the standard free-particle Wigner equation.
[Daniel F. Styer, Phase Space Formulation](https://online.kitp.ucsb.edu/download/utheory03/styer/pdf/Styer.pdf#page=5).

The native anchor is the full action's first variation about its free
reference. The two transverse Ψ components follow the centered evolution,
and χ has zero first variation on that prepared branch. Wigner data are
derived from Ψ. The proofs use no simulations.

Run `python -X utf8 verify.py` with Lean 4.36.0 to build and audit the
owned modules. See [STAGES.md](STAGES.md) and [RED_TEAM.md](RED_TEAM.md).

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
