-- Grounded in falco-peregrine-flash-loan (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def falco_peregrine_flash_loanUnitCostWei : Nat := 100000
def falco_peregrine_flash_loanMaxCap : Nat := 10000
def falco_peregrine_flash_loanDecimals : Nat := 18
inductive FalcoPeregrineFlashLoanErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
