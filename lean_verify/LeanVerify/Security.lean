import LeanVerify.Invariants
namespace LeanVerify
theorem railchain_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : railchain_aiExecute st n c sig = none := by
  simp [railchain_aiExecute, hP]

theorem railchain_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    railchain_aiExecute st n c false = none := by
  simp [railchain_aiExecute]

theorem railchain_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : railchain_aiExecute st n c sig = none := by
  unfold railchain_aiExecute
  rw [hSeen]
  simp
end LeanVerify
