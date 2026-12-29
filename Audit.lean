import LeanWignerDerivation
import Lean.Util.CollectAxioms

open Lean Elab Command

run_cmd do
  let env ← getEnv
  for i in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if Name.isPrefixOf `LeanWignerDerivation mod then
      logInfo m!"AUDITED_MODULE {mod}"
      for decl in env.header.moduleData[i]!.constNames do
        let some info := env.find? decl | throwError "Missing declaration {decl}"
        if info.isUnsafe then throwError "Unsafe production declaration {decl}"
        for ax in ← Lean.collectAxioms decl do
          unless ax == ``propext || ax == ``Classical.choice || ax == ``Quot.sound do
            throwError "Unexpected axiom {ax} in {decl}"
  logInfo "C19_WIGNER_AUDIT_PASS"

#check C19SpeedLimit.packet_native_step
#check C19SpeedLimit.synthesis_parseval
#check LeanDirac.c19_spatial_remainder_bound
#check Ehrenfest.velocity_error
#print axioms C19Wigner.native_wigner_packet
#print axioms C19Wigner.wigner_closed_native_tick
#print axioms C19Wigner.wigner_site_kernel
#print axioms C19Wigner.wigner_conj
#print axioms C19Wigner.even_period_endpoint_alias
#print axioms C19Wigner.native_frequency_long_wave
#print axioms C19Wigner.wigner_streaming_multiplier
#print axioms C19Wigner.kineticCoefficient_small_step
#print axioms C19Wigner.ehrenfest_wigner_velocity_bound
#print axioms C19Wigner.native_beat_power
#print axioms C19Wigner.native_wigner_packet_converges
#print axioms C19Wigner.native_wigner_sampled_shear
#print axioms C19Wigner.phaseSpaceInner_wigner_spatial
#print axioms C19Wigner.phaseSpace_reversal
#print axioms C19Wigner.native_wigner_overlap_conserved
#print axioms C19Wigner.native_two_mode_negativity
#print axioms C19Wigner.period_three_negativity

/-! Exact accepted LeanPool #1750 submission statements.
These are checked here without relying on LeanPool imports or challenge infrastructure. -/
open C19Wigner C19SpeedLimit LeanDirac Complex ComplexConjugate Filter
open scoped Topology RCLike

/-- The exact one-tick Wigner update uses only the current phase-space readout. -/
example :
    ∀ (L : ℕ) [NeZero L] (_ : Odd L) (h : ℝ) (a : PacketMode L → ℂ) (n : ℕ) (j : Fin 2) (x k
      : Site L),
    wigner L (modeAt h (packetRates L) a (n + 1)) j x k =
      ∑ q, torusChar L (q + q) x *
        (beat L h k q * recoverBeat L (wigner L (modeAt h (packetRates L) a n) j) k q) :=
  C19Wigner.wigner_closed_native_tick

/-- A fixed finite band converges uniformly on bounded slow-time intervals at actual lattice
ticks. -/
example :
    ∀ {ι : Type*} [Fintype ι] {h : ℝ} (_ : StableBand h) (p : ι → IntegerMode) (a : ι → ℂ) (T
      : ℝ) {η : ℝ} (_ : 0 < η),
    ∃ N : ℕ, ∀ (L : ℕ) [NeZero L], N ≤ L → Odd L →
      ∀ (j : Fin 2) (x k : Site L) (τ : ℝ), 0 ≤ τ → τ ≤ T →
        ‖wigner L (modeAt h (packetRates L) (gridPacket L p a)
            (atTick h (gridSpacing L) τ)) j x k -
          phasePacket a (fun i l => channel L x k (gridLabel L (p i)) (gridLabel L (p l)))
            (fun i => limitRate h (realMode (p i))) τ‖ < η :=
  C19Wigner.native_wigner_packet_converges

/-- An alias-free channel is compared with the translated packet sampled in real coordinates. -/
example :
    ∀ {ι : Type*} [Fintype ι] (L : ℕ) [NeZero L] (ho : Odd L) {h : ℝ} (_ : StableBand h) (p :
      ι → IntegerMode) (a : ι → ℂ) (j : Fin 2) (x s : IntegerMode) (_ : ∀ i l d, |p i d + p l
      d - s d| < (L : ℤ)) {τ T : ℝ} (_ : 0 ≤ τ) (_ : τ ≤ T),
    ‖wigner L (modeAt h (packetRates L) (gridPacket L p a) (atTick h (gridSpacing L) τ))
        j (gridLabel L x) (halve L ho (gridLabel L s)) -
      (∑ i, ∑ l, continuumChannel (p i) (p l) s
        (fun d => gridSpacing L * realMode x d + τ * kineticCoefficient h * realMode s d) *
          (a i * star (a l)))‖ ≤
      T * bandError a (fun i => scaledRate h (gridSpacing L) (realMode (p i)))
          (fun i => limitRate h (realMode (p i))) +
        (h * gridSpacing L ^ 2) * bandTimeWeight a (fun i => limitRate h (realMode (p i))) :=
  C19Wigner.native_wigner_sampled_shear

/-- The normalized Wigner overlap equals the squared spatial overlap of the two matter-wave
components. -/
example :
    ∀ (L : ℕ) [NeZero L] (_ : Odd L) (a b : PacketMode L → ℂ) (j : Fin 2),
    phaseSpaceInner L (wigner L a j) (wigner L b j) =
      normSq ⟪synthesis L a j, synthesis L b j⟫ₙ_[ℂ] :=
  C19Wigner.phaseSpaceInner_wigner_spatial

/-- Conjugating the beat phase gives a two-sided inverse on synthesized readouts. -/
example :
    ∀ (L : ℕ) [NeZero L] (_ : Odd L) {h : ℝ} (_ : StableBand h) (B : Site L → Site L → ℂ),
    phaseSpaceStep L (fun k q => conj (beat L h k q))
        (phaseSpaceStep L (beat L h) (synthBeat L B)) = synthBeat L B ∧
      phaseSpaceStep L (beat L h)
        (phaseSpaceStep L (fun k q => conj (beat L h k q)) (synthBeat L B)) = synthBeat L B :=
  C19Wigner.phaseSpace_reversal

/-- The squared overlap is conserved during the native tick evolution. -/
example :
    ∀ (L : ℕ) [NeZero L] (_ : Odd L) {h : ℝ} (_ : StableBand h) (a b : PacketMode L → ℂ) (n
      : ℕ) (j : Fin 2),
    phaseSpaceInner L (wigner L (modeAt h (packetRates L) a n) j)
        (wigner L (modeAt h (packetRates L) b n) j) =
      normSq (modalInner L a b j) :=
  C19Wigner.native_wigner_overlap_conserved

/-- Two occupied modes force strictly negative Wigner values at every tick while both
marginals are nonnegative. -/
example :
    ∀ (L : ℕ) [NeZero L] (ho : Odd L) {h : ℝ} (_ : StableBand h) (p r : Site L) (_ : p ≠ r)
      (u v : ℂ) (_ : u ≠ 0) (_ : v ≠ 0) (n : ℕ) (j : Fin 2),
    let e := modeAt h (packetRates L) (twoMode L p r u v) n
    let k := halve L ho (p+r)
    (∑ x, wigner L e j x k) = 0 ∧
    (∃ x, (wigner L e j x k).re ≤ -(‖u‖ * ‖v‖) / 2 ∧ (wigner L e j x k).re < 0) ∧
    (∀ x, 0 ≤ (∑ k, wigner L e j x k).re) ∧
      (∀ k, 0 ≤ (∑ x, wigner L e j x k).re) :=
  C19Wigner.native_two_mode_negativity
