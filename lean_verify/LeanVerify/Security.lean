import LeanVerify.Invariants
namespace LeanVerify
theorem tensorx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tensorx_gateMint st amt val = none := by
  simp [tensorx_gateMint, hLock]

theorem tensorx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tensorx_gateUnitCostWei) : tensorx_gateMint st amt val = none := by
  unfold tensorx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem tensorx_gate_zero_owner_rejected (st : ContractState) :
    tensorx_gateAcceptOwner st 0 = none := by
  simp [tensorx_gateAcceptOwner]
end LeanVerify
