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
