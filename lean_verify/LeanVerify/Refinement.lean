import LeanVerify.Correctness
namespace LeanVerify
def falco_peregrine_flash_loanInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (falco_peregrine_flash_loanMint falco_peregrine_flash_loanInit 2 (2 * falco_peregrine_flash_loanUnitCostWei)).isSome = true := by decide
example : falco_peregrine_flash_loanMint { falco_peregrine_flash_loanInit with locked := 2 } 1 falco_peregrine_flash_loanUnitCostWei = none := by decide
example : falco_peregrine_flash_loanAcceptOwner falco_peregrine_flash_loanInit 0 = none := by decide
end LeanVerify
