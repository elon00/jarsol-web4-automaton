-- Grounded in jarsol-web4-automaton (charms-pqc-shield/src/lib.rs, scripts/verify_automaton.py, tests/reality_check_harness.py, postcss.config.js)
namespace LeanVerify
def jarsol_web4_automatonQuotaCap : Nat := 10000
def jarsol_web4_automatonEpochUnit : Nat := 100000
inductive JarsolWeb4AutomatonStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
