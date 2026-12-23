import Majda
import Lean.Util.CollectAxioms

#check Majda.majda_counterexample
#check Majda.not_universalNoCatastrophe331
#check Majda.problem10_1
#print axioms Majda.majda_counterexample
#print axioms Majda.not_universalNoCatastrophe331
#print axioms Majda.problem10_1
#print axioms Majda.exists_flux
#print axioms Majda.smooth_root_near_compact
#print axioms Majda.vertical_bijective_surface
#print axioms Majda.Frame.Certificate.systemOn
#print axioms Majda.Frame.Certificate.directional_charpoly_rootMultiplicity
#print axioms Majda.profile_residual
#print axioms Majda.profile_mem_bookH2
#print axioms Majda.profile_slabRegularity
#print axioms Majda.norm_spaceDerivative_profile_center
#print axioms Majda.norm_timeDerivative_profile_center
#print axioms Majda.profile_catastrophe
#print axioms Majda.profile_not_extendsPast

open Lean in
run_cmd do
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  let mut count : Nat := 0
  let env ← getEnv
  for (name, _) in env.constants.toList do
    if (`Majda).isPrefixOf name then
      for ax in ← collectAxioms name do
        unless allowed.contains ax do
          throwError "{name} depends on disallowed axiom {ax}"
      count := count + 1
  if count = 0 then throwError "No Majda declarations found"
  logInfo m!"Checked transitive axiom dependencies of {count} Majda declarations."
