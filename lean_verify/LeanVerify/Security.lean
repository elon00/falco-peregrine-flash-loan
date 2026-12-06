import LeanVerify.Invariants
namespace LeanVerify
theorem falco_peregrine_flash_loan_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : falco_peregrine_flash_loanMint st amt val = none := by
  simp [falco_peregrine_flash_loanMint, hLock]

theorem falco_peregrine_flash_loan_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * falco_peregrine_flash_loanUnitCostWei) : falco_peregrine_flash_loanMint st amt val = none := by
  unfold falco_peregrine_flash_loanMint
  simp [Nat.not_le_of_lt hUnder]

theorem falco_peregrine_flash_loan_zero_owner_rejected (st : ContractState) :
    falco_peregrine_flash_loanAcceptOwner st 0 = none := by
  simp [falco_peregrine_flash_loanAcceptOwner]
end LeanVerify
