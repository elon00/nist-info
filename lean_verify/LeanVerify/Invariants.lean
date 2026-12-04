import LeanVerify.Transitions
namespace LeanVerify
def nist_infoSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nist_infoMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
