import LeanVerify.State
namespace LeanVerify
def falco_peregrine_flash_loanMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * falco_peregrine_flash_loanUnitCostWei then none
  else if st.totalSupply + amount > falco_peregrine_flash_loanMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def falco_peregrine_flash_loanAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
