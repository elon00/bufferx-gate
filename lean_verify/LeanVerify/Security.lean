import LeanVerify.Invariants
namespace LeanVerify
theorem bufferx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bufferx_gateMint st amt val = none := by
  simp [bufferx_gateMint, hLock]

theorem bufferx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bufferx_gateUnitCostWei) : bufferx_gateMint st amt val = none := by
  unfold bufferx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem bufferx_gate_zero_owner_rejected (st : ContractState) :
    bufferx_gateAcceptOwner st 0 = none := by
  simp [bufferx_gateAcceptOwner]
end LeanVerify
