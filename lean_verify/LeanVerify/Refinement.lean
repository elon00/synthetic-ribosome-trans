import LeanVerify.Correctness
namespace LeanVerify
def synthetic_ribosome_transInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (synthetic_ribosome_transMint synthetic_ribosome_transInit 2 (2 * synthetic_ribosome_transUnitCostWei)).isSome = true := by decide
example : synthetic_ribosome_transMint { synthetic_ribosome_transInit with locked := 2 } 1 synthetic_ribosome_transUnitCostWei = none := by decide
example : synthetic_ribosome_transAcceptOwner synthetic_ribosome_transInit 0 = none := by decide
end LeanVerify
