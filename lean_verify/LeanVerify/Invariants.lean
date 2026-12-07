import LeanVerify.Transitions
namespace LeanVerify
def falco_peregrine_flash_loanSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= falco_peregrine_flash_loanMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
