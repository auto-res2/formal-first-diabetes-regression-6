import Spec
import Values
open Spec Values
open Lean Elab Term in
elab "proved% " theoremName:ident : term => do
  let name ← realizeGlobalConstNoOverloadWithInfo theoremName
  if (← collectAxioms name).contains ``sorryAx then throwError "{name} は証明されていない"
  return mkConst name
/-! 各命題の判定。parse_claims.py が生成する。手で編集しない。 -/
axiom R01_axiom : R01 artifact
axiom R02_axiom : R02 artifact verifiedCommit
axiom R04_axiom : R04 C03.value
axiom R05_axiom : R05 artifact
axiom R06_axiom : R06 artifact downloaded downloadedFileColumnChecksums
axiom R10_axiom : R10 artifact
axiom R11_axiom : R11 artifact loadCall loadedFileChecksum loadedShape loadedColumnChecksums observedFeatureColumns observedTargetColumn
axiom R12_axiom : R12 C04.value
axiom R18_axiom : R18 artifact
axiom R19_axiom : R19 artifact splitCall splitInputColumnChecksums splitInputSampleCount observedTrainIndex observedTestIndex splitSeed splitTrainChecksums splitTestFeatureChecksum splitTestTargetChecksum
axiom R20_axiom : R20 C05.value
axiom R27_axiom : R27
axiom R29_axiom : R29 C05.value
axiom R30_axiom : R30 artifact
axiom R31_axiom : R31 artifact fitCall fitModel fitInputChecksums fitInputIndex fittedModelChecksum
axiom R32_axiom : R32 C06.value
axiom R37_axiom : R37 artifact
axiom R38_axiom : R38 artifact predictCall predictModelChecksum predictInputChecksum predictInputColumnChecksums predictOutputChecksum
axiom R39_axiom : R39 C07.value
axiom R44_axiom : R44 artifact
axiom R45_axiom : R45 artifact metricCall metricPredictionChecksum metricTargetChecksum metricTargetSampleCount metricPredictionSampleCount verifiedTestMse outputTestMse
axiom R46_axiom : R46 C08.value
axiom R52_axiom : R52 artifact
axiom R53_axiom : R53 artifact
axiom R54_axiom : R54 artifact
axiom R55_axiom : R55 artifact
axiom R56_axiom : R56 artifact observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes
axiom R62_axiom : R62 artifact
axiom R63_axiom : R63 artifact
axiom R64_axiom : R64 artifact observedLanguage observedDependencies observedSetupCommand observedCommand observedEnvironmentVariables
theorem R03_holds : R03 C10.value verifiedCommit := by decide +kernel
theorem R07_holds : R07 C03.value downloaded := by decide +kernel
theorem R08_holds : R08 C03.value downloaded := by decide +kernel
theorem R09_holds : R09 C03.value downloaded := by decide +kernel
theorem R13_holds : R13 C04.value loadCall := by decide +kernel
theorem R14_holds : R14 downloaded loadedFileChecksum := by decide +kernel
theorem R15_holds : R15 downloaded loadedShape := by decide +kernel
theorem R16_holds : R16 downloadedFileColumnChecksums loadedColumnChecksums := by decide +kernel
theorem R17_holds : R17 C04.value observedFeatureColumns observedTargetColumn := by decide +kernel
theorem R21_holds : R21 C05.value splitCall := by decide +kernel
theorem R22_holds : R22 loadedColumnChecksums splitInputColumnChecksums := by decide +kernel
theorem R23_holds : R23 splitInputSampleCount observedTrainIndex observedTestIndex := by decide +kernel
theorem R24_holds : R24 observedTrainIndex observedTestIndex := by decide +kernel
theorem R25_holds : R25 splitInputSampleCount observedTrainIndex observedTestIndex := by decide +kernel
theorem R26_holds : R26 C05.value splitInputSampleCount observedTestIndex := by decide +kernel
theorem R28_holds : R28 C05.value splitSeed := by decide +kernel
theorem R33_holds : R33 C06.value fitCall := by decide +kernel
theorem R34_holds : R34 C06.model fitModel := by decide +kernel
theorem R35_holds : R35 splitTrainChecksums fitInputChecksums := by decide +kernel
theorem R36_holds : R36 fitInputIndex observedTestIndex := by decide +kernel
theorem R40_holds : R40 C07.value predictCall := by decide +kernel
theorem R41_holds : R41 fittedModelChecksum predictModelChecksum := by decide +kernel
theorem R42_holds : R42 splitTestFeatureChecksum predictInputChecksum := by decide +kernel
theorem R43_holds : R43 splitTestTargetChecksum predictInputColumnChecksums := by decide +kernel
theorem R47_holds : R47 C08.value metricCall := by decide +kernel
theorem R48_holds : R48 predictOutputChecksum metricPredictionChecksum := by decide +kernel
theorem R49_holds : R49 splitTestTargetChecksum metricTargetChecksum := by decide +kernel
theorem R50_holds : R50 metricTargetSampleCount metricPredictionSampleCount := by decide +kernel
theorem R51_holds : R51 verifiedTestMse outputTestMse := by decide +kernel
theorem R57_holds : R57 C09.value observedEnvironment := by decide +kernel
theorem R58_holds : R58 C09.value configuredParallelism := by decide +kernel
theorem R59_holds : R59 sampledUsage configuredParallelism := by decide +kernel
theorem R60_holds : R60 sampledUsage finalMaxMemoryMebibytes := by decide +kernel
theorem R61_holds : R61 C09.value finalMaxMemoryMebibytes := by decide +kernel
theorem R65_holds : R65 C10.value observedLanguage observedDependencies := by decide +kernel
theorem R66_holds : R66 C10.value observedSetupCommand observedCommand observedEnvironmentVariables := by decide +kernel
theorem L01_holds : L01 C10.value artifact verifiedCommit := ⟨R01_axiom, R02_axiom, R03_holds⟩
theorem C03_holds : C03 artifact verifiedCommit downloaded downloadedFileColumnChecksums := ⟨L01_holds, R04_axiom, R05_axiom, R06_axiom, R07_holds, R08_holds, R09_holds⟩
theorem C04_holds : C04 artifact verifiedCommit loadCall loadedFileChecksum loadedShape loadedColumnChecksums observedFeatureColumns observedTargetColumn downloadedFileColumnChecksums downloaded := ⟨L01_holds, R10_axiom, R11_axiom, R12_axiom, R13_holds, R14_holds, R15_holds, R16_holds, R17_holds⟩
theorem C05_holds : C05 artifact verifiedCommit splitCall splitInputColumnChecksums splitInputSampleCount observedTrainIndex observedTestIndex splitSeed splitTrainChecksums splitTestFeatureChecksum splitTestTargetChecksum loadedColumnChecksums := ⟨L01_holds, R18_axiom, R19_axiom, R20_axiom, R21_holds, R22_holds, R23_holds, R24_holds, R25_holds, R26_holds, R27_axiom, R28_holds, R29_axiom⟩
theorem C06_holds : C06 artifact verifiedCommit fitCall fitModel fitInputChecksums fitInputIndex fittedModelChecksum observedTestIndex splitTrainChecksums := ⟨L01_holds, R30_axiom, R31_axiom, R32_axiom, R33_holds, R34_holds, R35_holds, R36_holds⟩
theorem C07_holds : C07 artifact verifiedCommit predictCall predictModelChecksum predictInputChecksum predictInputColumnChecksums predictOutputChecksum splitTestTargetChecksum fittedModelChecksum splitTestFeatureChecksum := ⟨L01_holds, R37_axiom, R38_axiom, R39_axiom, R40_holds, R41_holds, R42_holds, R43_holds⟩
theorem C08_holds : C08 artifact verifiedCommit metricCall metricPredictionChecksum metricTargetChecksum metricTargetSampleCount metricPredictionSampleCount verifiedTestMse outputTestMse predictOutputChecksum splitTestTargetChecksum := ⟨L01_holds, R44_axiom, R45_axiom, R46_axiom, R47_holds, R48_holds, R49_holds, R50_holds, R51_holds⟩
theorem C09_holds : C09 artifact verifiedCommit observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes := ⟨L01_holds, R52_axiom, R53_axiom, R54_axiom, R55_axiom, R56_axiom, R57_holds, R58_holds, R59_holds, R60_holds, R61_holds⟩
theorem C10_holds : C10 artifact verifiedCommit observedLanguage observedDependencies observedSetupCommand observedCommand observedEnvironmentVariables := ⟨L01_holds, R62_axiom, R63_axiom, R64_axiom, R65_holds, R66_holds⟩
theorem C01_fails : ¬ (C01 artifact verifiedCommit downloaded downloadedFileColumnChecksums loadCall loadedFileChecksum loadedShape loadedColumnChecksums observedFeatureColumns observedTargetColumn splitCall splitInputColumnChecksums splitInputSampleCount observedTrainIndex observedTestIndex splitSeed splitTrainChecksums splitTestFeatureChecksum splitTestTargetChecksum fitCall fitModel fitInputChecksums fitInputIndex fittedModelChecksum predictCall predictModelChecksum predictInputChecksum predictInputColumnChecksums predictOutputChecksum metricCall metricPredictionChecksum metricTargetChecksum metricTargetSampleCount metricPredictionSampleCount verifiedTestMse outputTestMse observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes observedLanguage observedDependencies observedSetupCommand observedCommand observedEnvironmentVariables) := fun h => by first | exact (proved% C03_fails) h.1 | exact (proved% C04_fails) h.2.1 | exact (proved% C05_fails) h.2.2.1 | exact (proved% C06_fails) h.2.2.2.1 | exact (proved% C07_fails) h.2.2.2.2.1 | exact (proved% C08_fails) h.2.2.2.2.2.1 | exact (proved% C09_fails) h.2.2.2.2.2.2.1 | exact (proved% C10_fails) h.2.2.2.2.2.2.2.1 | exact absurd h.2.2.2.2.2.2.2.2 (by decide +kernel)
theorem main_claim : ¬ (C01 artifact verifiedCommit downloaded downloadedFileColumnChecksums loadCall loadedFileChecksum loadedShape loadedColumnChecksums observedFeatureColumns observedTargetColumn splitCall splitInputColumnChecksums splitInputSampleCount observedTrainIndex observedTestIndex splitSeed splitTrainChecksums splitTestFeatureChecksum splitTestTargetChecksum fitCall fitModel fitInputChecksums fitInputIndex fittedModelChecksum predictCall predictModelChecksum predictInputChecksum predictInputColumnChecksums predictOutputChecksum metricCall metricPredictionChecksum metricTargetChecksum metricTargetSampleCount metricPredictionSampleCount verifiedTestMse outputTestMse observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes observedLanguage observedDependencies observedSetupCommand observedCommand observedEnvironmentVariables) := C01_fails
