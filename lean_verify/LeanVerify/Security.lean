import LeanVerify.Invariants
namespace LeanVerify
theorem synthetic_ribosome_trans_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : synthetic_ribosome_transMint st amt val = none := by
  simp [synthetic_ribosome_transMint, hLock]

theorem synthetic_ribosome_trans_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * synthetic_ribosome_transUnitCostWei) : synthetic_ribosome_transMint st amt val = none := by
  unfold synthetic_ribosome_transMint
  simp [Nat.not_le_of_lt hUnder]

theorem synthetic_ribosome_trans_zero_owner_rejected (st : ContractState) :
    synthetic_ribosome_transAcceptOwner st 0 = none := by
  simp [synthetic_ribosome_transAcceptOwner]
end LeanVerify
