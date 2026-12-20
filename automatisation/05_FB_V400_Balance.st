(* ============================================================================
   05. РАСЧЁТ МАТЕРИАЛЬНОГО БАЛАНСА V-400 (ST)
   ============================================================================ *)

FUNCTION_BLOCK FB_V400_Balance
VAR_INPUT
    ResetTotalsTrig     : BOOL;     (* Сброс сменных счётчиков TotalIn/TotalOut *)
    CalibVol_L          : REAL;     (* Ручная корректировка уровня оператором *)
    CalibVolTrig        : BOOL;     (* Импульс применения корректировки с HMI *)
END_VAR
VAR_IN_OUT
    Cfg                 : ST_V400_Config;
    Runtime             : ST_V400_Runtime;
END_VAR
VAR
    PrevFE401_PV        : DINT;
    PrevFE402_PV        : DINT;
    DeltaInPulses       : DINT;
    DeltaOutPulses      : DINT;
    DeltaIn_L           : REAL;
    DeltaOut_L          : REAL;
    FirstScanDone       : BOOL;
END_VAR

IF NOT FirstScanDone THEN
    PrevFE401_PV  := Runtime.FE401_Counter_PV;
    PrevFE402_PV  := Runtime.FE402_Counter_PV;
    FirstScanDone := TRUE;
END_IF;

(* 1. Ручная калибровка объёма / сброс сменных итогов *)
IF ResetTotalsTrig THEN
    Runtime.TotalIn_L  := 0.0;
    Runtime.TotalOut_L := 0.0;
END_IF;

IF CalibVolTrig THEN
    Runtime.EstVolume_L := CalibVol_L;
END_IF;

(* 2. Приращение объёма на входе (FE-401 / HC208) *)
DeltaInPulses := Runtime.FE401_Counter_PV - PrevFE401_PV;
PrevFE401_PV  := Runtime.FE401_Counter_PV;

IF (DeltaInPulses > 0) AND (Cfg.KFactor_FE401 > 0.0) THEN
    DeltaIn_L := DINT_TO_REAL(DeltaInPulses) / Cfg.KFactor_FE401;
    Runtime.TotalIn_L   := Runtime.TotalIn_L + DeltaIn_L;
    Runtime.EstVolume_L := Runtime.EstVolume_L + DeltaIn_L;
END_IF;

(* 3. Расход объёма на выходе в испаритель (FE-402 / HC212) *)
DeltaOutPulses := Runtime.FE402_Counter_PV - PrevFE402_PV;
PrevFE402_PV   := Runtime.FE402_Counter_PV;

IF (DeltaOutPulses > 0) AND (Cfg.KFactor_FE402 > 0.0) THEN
    DeltaOut_L := DINT_TO_REAL(DeltaOutPulses) / Cfg.KFactor_FE402;
    Runtime.TotalOut_L  := Runtime.TotalOut_L + DeltaOut_L;
    Runtime.EstVolume_L := Runtime.EstVolume_L - DeltaOut_L;
END_IF;

(* Ограничение расчётного объёма в физических пределах 0..VesselTotalVol_L *)
IF Runtime.EstVolume_L < 0.0 THEN
    Runtime.EstVolume_L := 0.0;
ELSIF Runtime.EstVolume_L > Cfg.VesselTotalVol_L THEN
    Runtime.EstVolume_L := Cfg.VesselTotalVol_L;
END_IF;

(* 4. Выбор активного источника уровня *)
IF Cfg.HasPhysicalLevel THEN
    Runtime.ActiveLevel_L := Runtime.PhysicalLevel_L;
ELSE
    Runtime.ActiveLevel_L := Runtime.EstVolume_L;
END_IF;

IF Cfg.VesselTotalVol_L > 0.0 THEN
    Runtime.EstFillPct := (Runtime.ActiveLevel_L / Cfg.VesselTotalVol_L) * 100.0;
ELSE
    Runtime.EstFillPct := 0.0;
END_IF;

(* 5. Сигналы состояния и предупреждение о вскипании/прорыве газа на FE-402 *)
Runtime.IsHighLevel     := (Runtime.ActiveLevel_L >= Cfg.MaxSafeVol_L);
Runtime.IsLowLevel      := (Runtime.ActiveLevel_L <= Cfg.MinLowVol_L);
Runtime.VaporOrGasAlert := (Runtime.FE402_Flow_LPM > Cfg.MaxFlow_FE402_LPM);
