import LeanVerify.Invariants
namespace LeanVerify
theorem jarsol_web4_automaton_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : jarsol_web4_automatonExecute st n c sig = none := by
  simp [jarsol_web4_automatonExecute, hP]

theorem jarsol_web4_automaton_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    jarsol_web4_automatonExecute st n c false = none := by
  simp [jarsol_web4_automatonExecute]

theorem jarsol_web4_automaton_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : jarsol_web4_automatonExecute st n c sig = none := by
  unfold jarsol_web4_automatonExecute
  rw [hSeen]
  simp
end LeanVerify
