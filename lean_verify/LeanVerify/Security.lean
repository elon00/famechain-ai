import LeanVerify.Invariants
namespace LeanVerify
theorem famechain_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : famechain_aiExecute st n c sig = none := by
  simp [famechain_aiExecute, hP]

theorem famechain_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    famechain_aiExecute st n c false = none := by
  simp [famechain_aiExecute]

theorem famechain_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : famechain_aiExecute st n c sig = none := by
  unfold famechain_aiExecute
  rw [hSeen]
  simp
end LeanVerify
