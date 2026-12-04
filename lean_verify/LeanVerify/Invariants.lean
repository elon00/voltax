import LeanVerify.Transitions
namespace LeanVerify
def voltaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= voltaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
