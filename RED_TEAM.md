# Wigner transport proof review

| Risk | Check |
| --- | --- |
| Midpoints can alias on a periodic lattice | The finite identities use an explicit inverse of doubling, proved for odd periods. A period-two witness exhibits the collision when that restriction is removed. |
| The two marginals might use inconsistent normalizations | Fourier character orthogonality gives the lattice cardinality in the position sum. The momentum sum has no such factor and gives the literal squared site amplitude. |
| The update might rely on hidden amplitudes | Fourier extraction in position recovers each beat from Wigner data, yielding a closed update for the readout. Inverting the other Fourier variable recovers the literal two-site kernel. |
| A Schrödinger update could have been assumed | The paired first variation comes from the pinned C19 native centered update. The centered dispersion is retained at finite timestep, and its derivative gives the long-wave kinetic coefficient. |
| Sign could be reversed by the Fourier convention | The exact native root uses a positive time exponent. The conventional streaming result uses the conjugate sign. The native tick power theorem makes the exponent at integer steps explicit. |
| The limit could silently include nonlinear fields | The native theorem is for the free transverse first variation. The packet limit holds on a fixed finite band. A growing band or an interacting packet requires additional estimates. |
| A native interpretation could silently assume arbitrary paired layers or unstable time steps | The Wigner beat identity is algebraic on `modeAt`; the action-derived `native_wigner_packet` requires the positive-frequency preparation of two consecutive layers from the same mode amplitudes and `StableBand h` (`0 < h` and `425*h² < 4`). The inverse, conserved overlap, convergence and negativity claims retain their stated restrictions. |
| Refined time and long wavelength could be conflated | The long-wave theorem holds at a fixed stable timestep. A separate theorem takes the kinetic coefficient to its small-timestep limit. The Ehrenfest check uses the same native spatial symbol. |
| The continuum comparison could sample fractional native times | The native packet uses the floor of the slow-time tick count. The proof includes an explicit one-tick rounding term. |
| Signed integer labels could change the native dispersion when wrapped | The character proof uses the signed lift and exactly the same finite C19 neighbor symbol. The sampled real-coordinate shear has an explicit alias-free channel hypothesis. |
| An overlap identity might accidentally use different normalizations | The normalized phase-space inner product divides by spatial cardinality once. The independent provider's spatial Parseval identity identifies the result with the squared site overlap. Conjugating the native beat gives the inverse. |
| A negative witness could be a zero-marginal artifact | Fourier inversion certifies a nonzero off-diagonal beat in the empty channel. The zero mean and a norm inequality force a negative value of explicit size on every layer. Both marginals stay nonnegative. |

The owner audit covers every compiled declaration and checks all transitive
axioms against Lean's standard foundations. The verification script checks the
module coverage against the source tree.
