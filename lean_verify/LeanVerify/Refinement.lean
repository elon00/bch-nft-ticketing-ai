import LeanVerify.Correctness
namespace LeanVerify
def bch_nft_ticketing_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_nft_ticketing_aiMint bch_nft_ticketing_aiInit 2 (2 * bch_nft_ticketing_aiUnitCostWei)).isSome = true := by decide
example : bch_nft_ticketing_aiMint { bch_nft_ticketing_aiInit with locked := 2 } 1 bch_nft_ticketing_aiUnitCostWei = none := by decide
example : bch_nft_ticketing_aiAcceptOwner bch_nft_ticketing_aiInit 0 = none := by decide
end LeanVerify
