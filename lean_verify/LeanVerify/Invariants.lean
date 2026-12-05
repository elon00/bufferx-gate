import LeanVerify.Transitions
namespace LeanVerify
def bufferx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bufferx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
