# Derivation stages

1. Reuse the periodic native packet, centered roots and character synthesis in
   LeanQuantumSpeedLimitDerivation at b1d48f215dc5f649bb2c41dc993bbb6c33948c09.
   Construct the Weyl midpoint and relative-momentum coordinates on odd tori.
2. Derive the exact beat-mode multiplier for one native tick. Link the same
   solution to the paired native Ψ and χ first variations via the provider's
   packet_native_step.
3. Prove the position and momentum marginals by exact finite Fourier identities.
   Check the Fourier sign, normalization, reality and restriction to odd periods.
4. Use the C19 spatial-symbol expansion and centered dispersion to derive the
   long-wave limit of each beat coefficient and its free streaming symbol.
   Distinguish this claim from a uniform continuum limit of arbitrary states.

The source action is C19Core c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7.
Framework and lock SHA-256 values are
57b5efb0c7a2121d3c7c0f8bdf1db5f8d5d82b0e47b166c90dded42c4a61cb33 and
aa0c54a4adb7a4cc34732a7f4ed6f0c84dc24c1792cdfc629b66cb1da963bc76.
The result is a readout of the linearized free transverse sector. No simulations
or additional action terms enter the proof.

## Reused proof interfaces

- The pinned speed-limit project supplies `packet_native_step`,
  `stable_packet_modes` and the periodic character synthesis. Its packet
  theorem concerns native first variations through the two-field update.
- C19Core supplies `c19_symbol_exact_quadratic_plus_remainder` and
  `c19_spatial_remainder_bound`. These are used to take the long-wave limit
  before comparing with free Schrödinger streaming.
- LeanEhrenfestDerivation at 049346ea26f5c6586df445a10e1ab30d898239d9 supplies
  `spatial_on_lift`, `velocity_error` and `momentum_calibration`.
  That provider uses an infinite-lattice momentum chart. The bridge compares
  the common dispersion and velocity slope without importing its position
  theorem as a finite-period result.

## Finite-band and interference strengthening

The baseline is the published owner commit
5becc55034a356b094f99387268048a51bd42f89. Proof discovery reviewed 43 local
checkouts. Its public snapshot was unavailable. The two unregistered local
checkouts were included in the discovery process as local entries, without a
registry change.

1. Reuse `native_frequency_long_wave`, the stable native periodic modes and
   the C19 Fourier-character identities. Establish the bound for a whole
   fixed finite band, including floor-to-tick error. Check signed integer
   modes, squared-scale time, and the range in which midpoint sums are
   unaliased. Compare with the sampled real-coordinate streaming packet.
2. Reuse `character_sum`, `recoverBeat_wigner`, and the midpoint
   equivalence to prove the normalized overlap identity. The unit-modulus
   native multipliers should give preservation and inverse evolution.
3. Reuse the zero-momentum-marginal test and beat extraction to certify a
   strictly negative site in the empty midpoint channel of a two-mode packet
   at every native tick. Realness, persistence of the off-diagonal beat,
   and nonnegative position and momentum marginals are separate checks.

All three targets concern the same unchanged, free V3.7 transverse branch.
The convergence target is a fixed finite band and bounded slow-time window.
