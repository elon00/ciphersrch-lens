import LeanVerify.Transitions
namespace LeanVerify
def ciphersrch_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ciphersrch_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
