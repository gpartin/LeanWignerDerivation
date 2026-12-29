# LeanPool parity receipt

The original owner revision `85913c3715a2ef8f3e4dcc72bae81f32d5b13ca2` was accepted in [LeanPool PR #1750](https://github.com/LeanPool/lean-pool/pull/1750), merged at [`cd998d25c19ed77188e022a62fb3b3efdfd31294`](https://github.com/LeanPool/lean-pool/commit/cd998d25c19ed77188e022a62fb3b3efdfd31294). The exact reviewed head was `75a566f8fc702158a3765cefe0c017ea1b43da33`.

The reviewer `Vilin97` (Vasily Ilin) preserved the upstream MIT notice in `516cee8c33f54204d9b19f18b4fc689480f503e7`, qualified stable timestep scope in `248e3c95d2a82fe4379cb83445b2bdd026ba1cc9`, and refactored/reused Fourier proofs in `75a566f8fc702158a3765cefe0c017ea1b43da33`. The downstream card declares MIT. The owner license and source/dependency pins remain unchanged.

All 13 production files incorporate the reviewed Lean module bodies after translating downstream imports into the existing standalone owner module names and omitting catalog-specific license/provenance headers. At the unchanged older owner dependency pins, the provider `stable_packet_modes` retains `NeZero L`; the standalone adapters therefore retain the original required instance on `root_eq_exp`, `beat_eq_exp`, `beat_norm_one`, `native_endpoint_power`, `native_beat_power`, `beat_mul_conj`, `root_norm_one` and `modeAt_norm`. All seven accepted submission statements themselves already require `NeZero L` where needed. The pinned Ehrenfest `Continuum` is a non-module, so the owner entry and Ehrenfest bridge retain their ordinary import wrappers. The accepted import graph and proof refactors remain intact; no dependency pins were advanced. The accepted seven `Submission.lean` signatures are independently compiled as anonymous examples in `Audit.lean`; the challenge stubs and LeanPool-specific generated metadata/import linter infrastructure are not dependencies of the owner repository.

The source review reuses the Fourier synthesis (`synthBeat`), doubling injectivity, two-site kernel, phase-space step, and native endpoint-power identity instead of duplicating them or relying on unnecessary imports/instances. The paired source action and theorem scopes are unchanged: native positive-frequency packets on odd periodic cubic grids with the strict stable timestep, finite fixed-band convergence at actual rounded ticks over bounded slow-time windows, alias-free sampled shear, exact marginals and normalized overlap, reversible synthesized readouts, and persistent strictly negative Wigner values for a two-mode family with nonnegative marginals. The general one-tick identity on `modeAt` is algebraic; the stable physical native meaning is supplied by `native_wigner_packet`. No arbitrary interacting/nonlinear convergence or detector probability is asserted.

## Exact downstream Git blob receipt

| File in the accepted Wigner project | Git blob SHA-1 |
| --- | --- |
| `Challenge.lean` | `33dccdd79902213f89ee6d23a32c32f5d9076fb6` |
| `Closure.lean` | `c908b3bfd7e69e3562634259c3698e34887e02ab` |
| `Controls.lean` | `2718ac4c77814db9baf734c45a42030254800763` |
| `EhrenfestBridge.lean` | `7d9aade52d94cd2d67279ed2848fd0e41a1c057a` |
| `Geometry.lean` | `4dad8949784557a31140cad1b0ddd92ecc0240b4` |
| `Imports.lean` | `d4e756447b092312d5727fc8a48fd665df6fcc39` |
| `LongWave.lean` | `7a598583368bb57005b1a5d3f1ae90db33b4e26b` |
| `NativeTick.lean` | `617dde1184357fe63a5ba55302593bc00d79e557` |
| `Negativity.lean` | `7f137d40a6348bf8cd276615d793faa7cf307497` |
| `Overlap.lean` | `cca0711b8a44ce31b57a322afd47243eede81e71` |
| `PacketGrid.lean` | `f0362125cc387f8d20157c94592f6ab2cf91f026` |
| `PacketLimit.lean` | `f308040d3b4b9d47abf6ed296ebff4658d73dfe3` |
| `Readout.lean` | `5eb757838f93c7e6c488135124f49d2b798a9dfd` |
| `Streaming.lean` | `fd0236497c79a77ce50299cba10254879d54c02b` |
| `Submission.lean` | `3f8fe66fc8e789dd769f146dae57b1ab0e52f5a6` |
| `TickStreaming.lean` | `d351f57024a74f93fa5bf770f42e3218d8a445e5` |
| `../C19Wigner.lean` | `096484b4d076d848a27a302f2da5f86a594b0b11` |
| `formalization.yaml` | `036dcc646d2787285ea4f6baa1931596c934ec85` |
| `../projects/periodic-wigner-transport.yaml` | `20e6c2f42e491699342e27956d1254202e13b879` |
