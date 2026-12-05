import LeanVerify.Invariants
namespace LeanVerify
theorem microtip_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : microtip_kitMint st amt val = none := by
  simp [microtip_kitMint, hLock]

theorem microtip_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * microtip_kitUnitCostWei) : microtip_kitMint st amt val = none := by
  unfold microtip_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem microtip_kit_zero_owner_rejected (st : ContractState) :
    microtip_kitAcceptOwner st 0 = none := by
  simp [microtip_kitAcceptOwner]
end LeanVerify
