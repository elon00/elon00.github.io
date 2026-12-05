import LeanVerify.Transitions
namespace LeanVerify
def elon00_github_ioSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= elon00_github_ioMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
