import LeanVerify.Invariants
namespace LeanVerify
theorem myanmar_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : myanmar_sovereign_aiExecute st n c sig = none := by
  simp [myanmar_sovereign_aiExecute, hP]

theorem myanmar_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    myanmar_sovereign_aiExecute st n c false = none := by
  simp [myanmar_sovereign_aiExecute]

theorem myanmar_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : myanmar_sovereign_aiExecute st n c sig = none := by
  unfold myanmar_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
