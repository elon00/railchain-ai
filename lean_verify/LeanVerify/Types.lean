-- Grounded in railchain-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def railchain_aiQuotaCap : Nat := 10000
def railchain_aiEpochUnit : Nat := 100000
inductive RailchainAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
