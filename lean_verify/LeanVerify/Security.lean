import LeanVerify.Invariants
namespace LeanVerify
theorem bch_nft_ticketing_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_nft_ticketing_aiMint st amt val = none := by
  simp [bch_nft_ticketing_aiMint, hLock]

theorem bch_nft_ticketing_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_nft_ticketing_aiUnitCostWei) : bch_nft_ticketing_aiMint st amt val = none := by
  unfold bch_nft_ticketing_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_nft_ticketing_ai_zero_owner_rejected (st : ContractState) :
    bch_nft_ticketing_aiAcceptOwner st 0 = none := by
  simp [bch_nft_ticketing_aiAcceptOwner]
end LeanVerify
