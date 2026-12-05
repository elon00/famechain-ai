-- Grounded in famechain-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def famechain_aiQuotaCap : Nat := 10000
def famechain_aiEpochUnit : Nat := 100000
inductive FamechainAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
