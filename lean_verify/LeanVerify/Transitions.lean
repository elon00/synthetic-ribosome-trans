import LeanVerify.State
namespace LeanVerify
def synthetic_ribosome_transMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * synthetic_ribosome_transUnitCostWei then none
  else if st.totalSupply + amount > synthetic_ribosome_transMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def synthetic_ribosome_transAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
