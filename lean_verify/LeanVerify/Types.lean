-- Grounded in bch-nft-ticketing-ai (contracts/BCHTICKProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_nft_ticketing_aiUnitCostWei : Nat := 100000
def bch_nft_ticketing_aiMaxCap : Nat := 10000
def bch_nft_ticketing_aiDecimals : Nat := 9
inductive BchNftTicketingAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
