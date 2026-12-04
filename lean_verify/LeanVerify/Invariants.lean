import LeanVerify.Transitions
namespace LeanVerify
def primezSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= primezMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
