import Conditions
import Appeal
import Cadre
open MACorr
example : programs32 {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 0} = false := by decide
example : programs39E {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 0} = false := by decide
example : reentry32 {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 0} = true := by decide
example : reentry39F {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 0} = true := by decide
example : programs32 {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 5} = false := by decide
example : programs39E {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 5} = false := by decide
example : reentry32 {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 5} = true := by decide
example : reentry39F {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 5} = true := by decide
example : programs32 {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 119} = false := by decide
example : programs39E {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 119} = false := by decide
example : reentry32 {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 119} = true := by decide
example : reentry39F {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 119} = true := by decide
example : programs32 {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 120} = false := by decide
example : programs39E {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 120} = false := by decide
example : reentry32 {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 120} = true := by decide
example : reentry39F {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 120} = true := by decide
example : programs32 {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 179} = false := by decide
example : programs39E {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 179} = false := by decide
example : reentry32 {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 179} = true := by decide
example : reentry39F {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 179} = true := by decide
example : programs32 {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 180} = false := by decide
example : programs39E {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 180} = false := by decide
example : reentry32 {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 180} = false := by decide
example : reentry39F {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 180} = false := by decide
example : programs32 {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 181} = false := by decide
example : programs39E {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 181} = false := by decide
example : reentry32 {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 181} = false := by decide
example : reentry39F {dduDays := 0,restrictiveDays := 0,mandatoryRemaining := some 181} = false := by decide
example : programs32 {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 0} = false := by decide
example : programs39E {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 0} = false := by decide
example : reentry32 {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 0} = true := by decide
example : reentry39F {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 0} = true := by decide
example : programs32 {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 5} = false := by decide
example : programs39E {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 5} = false := by decide
example : reentry32 {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 5} = true := by decide
example : reentry39F {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 5} = true := by decide
example : programs32 {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 119} = false := by decide
example : programs39E {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 119} = false := by decide
example : reentry32 {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 119} = true := by decide
example : reentry39F {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 119} = true := by decide
example : programs32 {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 120} = false := by decide
example : programs39E {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 120} = false := by decide
example : reentry32 {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 120} = true := by decide
example : reentry39F {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 120} = true := by decide
example : programs32 {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 179} = false := by decide
example : programs39E {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 179} = false := by decide
example : reentry32 {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 179} = true := by decide
example : reentry39F {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 179} = true := by decide
example : programs32 {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 180} = false := by decide
example : programs39E {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 180} = false := by decide
example : reentry32 {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 180} = false := by decide
example : reentry39F {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 180} = false := by decide
example : programs32 {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 181} = false := by decide
example : programs39E {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 181} = false := by decide
example : reentry32 {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 181} = false := by decide
example : reentry39F {dduDays := 1,restrictiveDays := 1,mandatoryRemaining := some 181} = false := by decide
example : programs32 {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 0} = false := by decide
example : programs39E {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 0} = false := by decide
example : reentry32 {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 0} = true := by decide
example : reentry39F {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 0} = true := by decide
example : programs32 {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 5} = false := by decide
example : programs39E {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 5} = false := by decide
example : reentry32 {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 5} = true := by decide
example : reentry39F {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 5} = true := by decide
example : programs32 {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 119} = false := by decide
example : programs39E {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 119} = false := by decide
example : reentry32 {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 119} = true := by decide
example : reentry39F {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 119} = true := by decide
example : programs32 {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 120} = false := by decide
example : programs39E {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 120} = false := by decide
example : reentry32 {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 120} = true := by decide
example : reentry39F {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 120} = true := by decide
example : programs32 {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 179} = false := by decide
example : programs39E {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 179} = false := by decide
example : reentry32 {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 179} = true := by decide
example : reentry39F {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 179} = true := by decide
example : programs32 {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 180} = false := by decide
example : programs39E {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 180} = false := by decide
example : reentry32 {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 180} = false := by decide
example : reentry39F {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 180} = false := by decide
example : programs32 {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 181} = false := by decide
example : programs39E {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 181} = false := by decide
example : reentry32 {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 181} = false := by decide
example : reentry39F {dduDays := 29,restrictiveDays := 29,mandatoryRemaining := some 181} = false := by decide
example : programs32 {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 0} = false := by decide
example : programs39E {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 0} = false := by decide
example : reentry32 {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 0} = true := by decide
example : reentry39F {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 0} = true := by decide
example : programs32 {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 5} = false := by decide
example : programs39E {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 5} = false := by decide
example : reentry32 {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 5} = true := by decide
example : reentry39F {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 5} = true := by decide
example : programs32 {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 119} = false := by decide
example : programs39E {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 119} = false := by decide
example : reentry32 {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 119} = true := by decide
example : reentry39F {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 119} = true := by decide
example : programs32 {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 120} = false := by decide
example : programs39E {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 120} = false := by decide
example : reentry32 {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 120} = true := by decide
example : reentry39F {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 120} = true := by decide
example : programs32 {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 179} = false := by decide
example : programs39E {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 179} = false := by decide
example : reentry32 {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 179} = true := by decide
example : reentry39F {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 179} = true := by decide
example : programs32 {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 180} = false := by decide
example : programs39E {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 180} = false := by decide
example : reentry32 {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 180} = false := by decide
example : reentry39F {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 180} = false := by decide
example : programs32 {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 181} = false := by decide
example : programs39E {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 181} = false := by decide
example : reentry32 {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 181} = false := by decide
example : reentry39F {dduDays := 30,restrictiveDays := 30,mandatoryRemaining := some 181} = false := by decide
example : programs32 {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 0} = true := by decide
example : programs39E {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 0} = false := by decide
example : reentry32 {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 0} = true := by decide
example : reentry39F {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 0} = true := by decide
example : programs32 {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 5} = true := by decide
example : programs39E {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 5} = false := by decide
example : reentry32 {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 5} = true := by decide
example : reentry39F {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 5} = true := by decide
example : programs32 {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 119} = true := by decide
example : programs39E {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 119} = false := by decide
example : reentry32 {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 119} = true := by decide
example : reentry39F {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 119} = true := by decide
example : programs32 {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 120} = true := by decide
example : programs39E {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 120} = false := by decide
example : reentry32 {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 120} = true := by decide
example : reentry39F {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 120} = true := by decide
example : programs32 {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 179} = true := by decide
example : programs39E {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 179} = false := by decide
example : reentry32 {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 179} = true := by decide
example : reentry39F {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 179} = true := by decide
example : programs32 {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 180} = true := by decide
example : programs39E {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 180} = false := by decide
example : reentry32 {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 180} = false := by decide
example : reentry39F {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 180} = false := by decide
example : programs32 {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 181} = true := by decide
example : programs39E {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 181} = false := by decide
example : reentry32 {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 181} = false := by decide
example : reentry39F {dduDays := 31,restrictiveDays := 31,mandatoryRemaining := some 181} = false := by decide
example : programs32 {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 0} = true := by decide
example : programs39E {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 0} = false := by decide
example : reentry32 {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 0} = true := by decide
example : reentry39F {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 0} = true := by decide
example : programs32 {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 5} = true := by decide
example : programs39E {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 5} = false := by decide
example : reentry32 {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 5} = true := by decide
example : reentry39F {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 5} = true := by decide
example : programs32 {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 119} = true := by decide
example : programs39E {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 119} = false := by decide
example : reentry32 {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 119} = true := by decide
example : reentry39F {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 119} = true := by decide
example : programs32 {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 120} = true := by decide
example : programs39E {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 120} = false := by decide
example : reentry32 {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 120} = true := by decide
example : reentry39F {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 120} = true := by decide
example : programs32 {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 179} = true := by decide
example : programs39E {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 179} = false := by decide
example : reentry32 {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 179} = true := by decide
example : reentry39F {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 179} = true := by decide
example : programs32 {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 180} = true := by decide
example : programs39E {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 180} = false := by decide
example : reentry32 {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 180} = false := by decide
example : reentry39F {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 180} = false := by decide
example : programs32 {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 181} = true := by decide
example : programs39E {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 181} = false := by decide
example : reentry32 {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 181} = false := by decide
example : reentry39F {dduDays := 60,restrictiveDays := 60,mandatoryRemaining := some 181} = false := by decide
example : programs32 {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 0} = true := by decide
example : programs39E {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 0} = true := by decide
example : reentry32 {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 0} = true := by decide
example : reentry39F {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 0} = true := by decide
example : programs32 {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 5} = true := by decide
example : programs39E {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 5} = true := by decide
example : reentry32 {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 5} = true := by decide
example : reentry39F {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 5} = true := by decide
example : programs32 {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 119} = true := by decide
example : programs39E {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 119} = true := by decide
example : reentry32 {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 119} = true := by decide
example : reentry39F {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 119} = true := by decide
example : programs32 {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 120} = true := by decide
example : programs39E {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 120} = true := by decide
example : reentry32 {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 120} = true := by decide
example : reentry39F {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 120} = true := by decide
example : programs32 {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 179} = true := by decide
example : programs39E {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 179} = true := by decide
example : reentry32 {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 179} = true := by decide
example : reentry39F {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 179} = true := by decide
example : programs32 {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 180} = true := by decide
example : programs39E {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 180} = true := by decide
example : reentry32 {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 180} = false := by decide
example : reentry39F {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 180} = false := by decide
example : programs32 {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 181} = true := by decide
example : programs39E {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 181} = true := by decide
example : reentry32 {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 181} = false := by decide
example : reentry39F {dduDays := 61,restrictiveDays := 61,mandatoryRemaining := some 181} = false := by decide
example : programs32 {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 0} = true := by decide
example : programs39E {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 0} = true := by decide
example : reentry32 {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 0} = true := by decide
example : reentry39F {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 0} = true := by decide
example : programs32 {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 5} = true := by decide
example : programs39E {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 5} = true := by decide
example : reentry32 {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 5} = true := by decide
example : reentry39F {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 5} = true := by decide
example : programs32 {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 119} = true := by decide
example : programs39E {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 119} = true := by decide
example : reentry32 {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 119} = true := by decide
example : reentry39F {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 119} = true := by decide
example : programs32 {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 120} = true := by decide
example : programs39E {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 120} = true := by decide
example : reentry32 {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 120} = true := by decide
example : reentry39F {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 120} = true := by decide
example : programs32 {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 179} = true := by decide
example : programs39E {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 179} = true := by decide
example : reentry32 {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 179} = true := by decide
example : reentry39F {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 179} = true := by decide
example : programs32 {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 180} = true := by decide
example : programs39E {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 180} = true := by decide
example : reentry32 {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 180} = false := by decide
example : reentry39F {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 180} = false := by decide
example : programs32 {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 181} = true := by decide
example : programs39E {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 181} = true := by decide
example : reentry32 {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 181} = false := by decide
example : reentry39F {dduDays := 90,restrictiveDays := 90,mandatoryRemaining := some 181} = false := by decide
example : route10 {workingDays := 0,days := 5,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 5,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 5,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 5,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 5,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 5,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 5,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 5,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 5,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 5,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 5,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 5,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 5,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 5,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 5,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 5,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 5,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 5,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 5,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 5,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 5,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 5,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 5,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 5,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 6,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 6,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 6,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 6,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 6,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 6,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 6,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 6,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 6,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 6,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 6,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 6,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 6,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 6,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 6,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 6,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 6,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 6,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 6,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 6,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 6,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 6,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 6,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 6,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 6,days := 6,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 6,days := 6,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 6,days := 6,causeShown := true,validWaiver13 := false} = some .discretionary := by decide
example : route10 {workingDays := 6,days := 6,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 0,days := 7,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 7,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 7,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 7,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 7,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 7,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 7,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 7,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 7,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 7,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 7,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 7,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 7,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 7,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 7,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 7,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 7,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 7,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 7,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 7,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 7,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 7,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 7,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 7,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 6,days := 7,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 6,days := 7,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 6,days := 7,causeShown := true,validWaiver13 := false} = some .discretionary := by decide
example : route10 {workingDays := 6,days := 7,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 7,days := 7,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 7,days := 7,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 7,days := 7,causeShown := true,validWaiver13 := false} = some .discretionary := by decide
example : route10 {workingDays := 7,days := 7,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 0,days := 14,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 14,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 14,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 14,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 14,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 14,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 14,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 14,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 14,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 14,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 14,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 14,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 14,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 14,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 14,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 14,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 14,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 14,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 14,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 14,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 14,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 14,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 14,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 14,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 6,days := 14,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 6,days := 14,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 6,days := 14,causeShown := true,validWaiver13 := false} = some .discretionary := by decide
example : route10 {workingDays := 6,days := 14,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 7,days := 14,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 7,days := 14,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 7,days := 14,causeShown := true,validWaiver13 := false} = some .discretionary := by decide
example : route10 {workingDays := 7,days := 14,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 8,days := 14,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 8,days := 14,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 8,days := 14,causeShown := true,validWaiver13 := false} = some .discretionary := by decide
example : route10 {workingDays := 8,days := 14,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 9,days := 14,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 9,days := 14,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 9,days := 14,causeShown := true,validWaiver13 := false} = some .discretionary := by decide
example : route10 {workingDays := 9,days := 14,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 10,days := 14,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 10,days := 14,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 10,days := 14,causeShown := true,validWaiver13 := false} = some .discretionary := by decide
example : route10 {workingDays := 10,days := 14,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 0,days := 15,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 15,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 15,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 15,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 15,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 15,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 15,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 15,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 15,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 15,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 15,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 15,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 15,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 15,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 15,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 15,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 15,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 15,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 15,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 15,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 15,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 15,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 15,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 15,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 6,days := 15,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 6,days := 15,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 6,days := 15,causeShown := true,validWaiver13 := false} = some .discretionary := by decide
example : route10 {workingDays := 6,days := 15,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 7,days := 15,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 7,days := 15,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 7,days := 15,causeShown := true,validWaiver13 := false} = some .discretionary := by decide
example : route10 {workingDays := 7,days := 15,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 8,days := 15,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 8,days := 15,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 8,days := 15,causeShown := true,validWaiver13 := false} = some .discretionary := by decide
example : route10 {workingDays := 8,days := 15,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 9,days := 15,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 9,days := 15,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 9,days := 15,causeShown := true,validWaiver13 := false} = some .discretionary := by decide
example : route10 {workingDays := 9,days := 15,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 10,days := 15,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 10,days := 15,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 10,days := 15,causeShown := true,validWaiver13 := false} = some .discretionary := by decide
example : route10 {workingDays := 10,days := 15,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 0,days := 16,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 16,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 16,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 16,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 16,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 16,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 16,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 16,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 16,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 16,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 16,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 16,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 16,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 16,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 16,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 16,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 16,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 16,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 16,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 16,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 16,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 16,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 16,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 16,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 6,days := 16,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 6,days := 16,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 6,days := 16,causeShown := true,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 6,days := 16,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 7,days := 16,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 7,days := 16,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 7,days := 16,causeShown := true,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 7,days := 16,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 8,days := 16,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 8,days := 16,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 8,days := 16,causeShown := true,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 8,days := 16,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 9,days := 16,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 9,days := 16,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 9,days := 16,causeShown := true,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 9,days := 16,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 10,days := 16,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 10,days := 16,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 10,days := 16,causeShown := true,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 10,days := 16,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 0,days := 30,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 30,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 30,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 0,days := 30,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 30,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 30,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 30,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 1,days := 30,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 30,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 30,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 30,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 2,days := 30,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 30,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 30,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 30,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 3,days := 30,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 30,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 30,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 30,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 4,days := 30,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 30,causeShown := false,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 30,causeShown := false,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 30,causeShown := true,validWaiver13 := false} = some .ordinary := by decide
example : route10 {workingDays := 5,days := 30,causeShown := true,validWaiver13 := true} = some .ordinary := by decide
example : route10 {workingDays := 6,days := 30,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 6,days := 30,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 6,days := 30,causeShown := true,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 6,days := 30,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 7,days := 30,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 7,days := 30,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 7,days := 30,causeShown := true,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 7,days := 30,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 8,days := 30,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 8,days := 30,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 8,days := 30,causeShown := true,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 8,days := 30,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 9,days := 30,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 9,days := 30,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 9,days := 30,causeShown := true,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 9,days := 30,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 10,days := 30,causeShown := false,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 10,days := 30,causeShown := false,validWaiver13 := true} = some .waiverReview := by decide
example : route10 {workingDays := 10,days := 30,causeShown := true,validWaiver13 := false} = some .late := by decide
example : route10 {workingDays := 10,days := 30,causeShown := true,validWaiver13 := true} = some .waiverReview := by decide
example : simultaneousTest {} {daysPerOffense := [0,0]} 0 = true := by decide
example : simultaneousTest {} {daysPerOffense := [0,1]} 1 = true := by decide
example : simultaneousTest {} {daysPerOffense := [0,8]} 8 = true := by decide
example : simultaneousTest {} {daysPerOffense := [0,10]} 10 = true := by decide
example : simultaneousTest {} {daysPerOffense := [0,11]} 11 = true := by decide
example : simultaneousTest {} {daysPerOffense := [0,15]} 15 = true := by decide
example : simultaneousTest {} {daysPerOffense := [0,16]} 16 = false := by decide
example : simultaneousTest {} {daysPerOffense := [1,0]} 1 = true := by decide
example : simultaneousTest {} {daysPerOffense := [1,1]} 2 = true := by decide
example : simultaneousTest {} {daysPerOffense := [1,8]} 9 = true := by decide
example : simultaneousTest {} {daysPerOffense := [1,10]} 11 = true := by decide
example : simultaneousTest {} {daysPerOffense := [1,11]} 12 = true := by decide
example : simultaneousTest {} {daysPerOffense := [1,15]} 16 = false := by decide
example : simultaneousTest {} {daysPerOffense := [1,16]} 17 = false := by decide
example : simultaneousTest {} {daysPerOffense := [8,0]} 8 = true := by decide
example : simultaneousTest {} {daysPerOffense := [8,1]} 9 = true := by decide
example : simultaneousTest {} {daysPerOffense := [8,8]} 16 = false := by decide
example : simultaneousTest {} {daysPerOffense := [8,10]} 18 = false := by decide
example : simultaneousTest {} {daysPerOffense := [8,11]} 19 = false := by decide
example : simultaneousTest {} {daysPerOffense := [8,15]} 23 = false := by decide
example : simultaneousTest {} {daysPerOffense := [8,16]} 24 = false := by decide
example : simultaneousTest {} {daysPerOffense := [10,0]} 10 = true := by decide
example : simultaneousTest {} {daysPerOffense := [10,1]} 11 = true := by decide
example : simultaneousTest {} {daysPerOffense := [10,8]} 18 = false := by decide
example : simultaneousTest {} {daysPerOffense := [10,10]} 20 = false := by decide
example : simultaneousTest {} {daysPerOffense := [10,11]} 21 = false := by decide
example : simultaneousTest {} {daysPerOffense := [10,15]} 25 = false := by decide
example : simultaneousTest {} {daysPerOffense := [10,16]} 26 = false := by decide
example : simultaneousTest {} {daysPerOffense := [11,0]} 11 = true := by decide
example : simultaneousTest {} {daysPerOffense := [11,1]} 12 = true := by decide
example : simultaneousTest {} {daysPerOffense := [11,8]} 19 = false := by decide
example : simultaneousTest {} {daysPerOffense := [11,10]} 21 = false := by decide
example : simultaneousTest {} {daysPerOffense := [11,11]} 22 = false := by decide
example : simultaneousTest {} {daysPerOffense := [11,15]} 26 = false := by decide
example : simultaneousTest {} {daysPerOffense := [11,16]} 27 = false := by decide
example : simultaneousTest {} {daysPerOffense := [15,0]} 15 = true := by decide
example : simultaneousTest {} {daysPerOffense := [15,1]} 16 = false := by decide
example : simultaneousTest {} {daysPerOffense := [15,8]} 23 = false := by decide
example : simultaneousTest {} {daysPerOffense := [15,10]} 25 = false := by decide
example : simultaneousTest {} {daysPerOffense := [15,11]} 26 = false := by decide
example : simultaneousTest {} {daysPerOffense := [15,15]} 30 = false := by decide
example : simultaneousTest {} {daysPerOffense := [15,16]} 31 = false := by decide
example : simultaneousTest {} {daysPerOffense := [16,0]} 16 = false := by decide
example : simultaneousTest {} {daysPerOffense := [16,1]} 17 = false := by decide
example : simultaneousTest {} {daysPerOffense := [16,8]} 24 = false := by decide
example : simultaneousTest {} {daysPerOffense := [16,10]} 26 = false := by decide
example : simultaneousTest {} {daysPerOffense := [16,11]} 27 = false := by decide
example : simultaneousTest {} {daysPerOffense := [16,15]} 31 = false := by decide
example : simultaneousTest {} {daysPerOffense := [16,16]} 32 = false := by decide
