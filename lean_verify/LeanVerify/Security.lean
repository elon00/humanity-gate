import LeanVerify.Invariants
namespace LeanVerify
theorem humanity_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : humanity_gateMint st amt val = none := by
  simp [humanity_gateMint, hLock]

theorem humanity_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * humanity_gateUnitCostWei) : humanity_gateMint st amt val = none := by
  unfold humanity_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem humanity_gate_zero_owner_rejected (st : ContractState) :
    humanity_gateAcceptOwner st 0 = none := by
  simp [humanity_gateAcceptOwner]
end LeanVerify
