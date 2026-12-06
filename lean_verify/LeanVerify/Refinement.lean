import LeanVerify.Correctness
namespace LeanVerify
def jarsol_web4_automatonInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (jarsol_web4_automatonExecute jarsol_web4_automatonInitNode 101 5 true).isSome = true := by decide
example : jarsol_web4_automatonExecute jarsol_web4_automatonInitNode 101 5 false = none := by decide
example : jarsol_web4_automatonExecute { jarsol_web4_automatonInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
