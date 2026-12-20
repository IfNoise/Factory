(* ============================================================================
   04. ПРОГРАММНОЕ ОТСЛЕЖИВАНИЕ УРОВНЯ V-300 (ST)
   ============================================================================ *)

FUNCTION_BLOCK FB_V300_SoftLevel
VAR_INPUT
    ResetBalanceTrig    : BOOL;     (* Ручной сброс оценки уровня оператором *)
    ManualCalibVol_L    : REAL;     (* Ручная корректировка объёма с HMI *)
    ManualCalibTrig     : BOOL;     (* Импульс применения ручной корректировки *)
    AddInflowBatchTrig  : BOOL;     (* Импульс завершения слива порции из CE-200 *)
    GasSpikeConfirmed   : BOOL;     (* Таймер подтверждения прорыва газа: Flow > MaxLiquidFlow_LPM *)
END_VAR
VAR_IN_OUT
    Cfg                 : ST_V300_Config;
    Runtime             : ST_V300_Runtime;
END_VAR
VAR
    PrevFE401_PV        : DINT;
    DeltaPulses         : DINT;
    DeltaVol_L          : REAL;
    FirstScanDone       : BOOL;
END_VAR

(* Инициализация буфера счётчика на первом скане *)
IF NOT FirstScanDone THEN
    PrevFE401_PV  := Runtime.FE401_Counter_PV;
    FirstScanDone := TRUE;
END_IF;

(* 1. Ручной сброс или калибровка оператором с HMI *)
IF ResetBalanceTrig THEN
    Runtime.EstVolume_L     := 0.0;
    Runtime.GasBreakthrough := FALSE;
ELSIF ManualCalibTrig THEN
    Runtime.EstVolume_L     := ManualCalibVol_L;
END_IF;

(* 2. Приход мисцеллы в V-300 (по завершении цикла слива из CE-200) *)
IF AddInflowBatchTrig THEN
    Runtime.EstVolume_L := Runtime.EstVolume_L + Cfg.ExpectedBatchIn_L;
    IF Runtime.EstVolume_L > Cfg.VesselTotalVol_L THEN
        Runtime.EstVolume_L := Cfg.VesselTotalVol_L;
    END_IF;
END_IF;

(* 3. Расход из V-300 по реальным импульсам FE-401 (HC208) *)
DeltaPulses  := Runtime.FE401_Counter_PV - PrevFE401_PV;
PrevFE401_PV := Runtime.FE401_Counter_PV;

IF (DeltaPulses > 0) AND (Cfg.KFactor_FE401 > 0.0) THEN
    DeltaVol_L := DINT_TO_REAL(DeltaPulses) / Cfg.KFactor_FE401;
    Runtime.TransferredBatch_L := Runtime.TransferredBatch_L + DeltaVol_L;
    Runtime.EstVolume_L        := Runtime.EstVolume_L - DeltaVol_L;
    IF Runtime.EstVolume_L < 0.0 THEN
        Runtime.EstVolume_L := 0.0;
    END_IF;
END_IF;

(* Сброс счётчика текущей выгрузки вне фазы выдавливания *)
IF Runtime.State = V300_IDLE THEN
    Runtime.TransferredBatch_L := 0.0;
    Runtime.GasBreakthrough    := FALSE;
END_IF;

(* 4. Автокалибровка нуля при детектировании прорыва газа на FE-401 *)
IF (Runtime.State = V300_TRANSFER_CRC) AND GasSpikeConfirmed THEN
    Runtime.GasBreakthrough := TRUE;
    Runtime.EstVolume_L     := Cfg.MinResidualVol_L;
END_IF;

(* 5. Единая точка выбора источника уровня (программный / будущий физический) *)
IF Cfg.HasPhysicalLevel THEN
    Runtime.ActiveLevel_L := Runtime.PhysicalLevel_L;
ELSE
    Runtime.ActiveLevel_L := Runtime.EstVolume_L;
END_IF;

(* 6. Процент заполнения и флаги пределов для SFC *)
IF Cfg.VesselTotalVol_L > 0.0 THEN
    Runtime.EstFillPct := (Runtime.ActiveLevel_L / Cfg.VesselTotalVol_L) * 100.0;
ELSE
    Runtime.EstFillPct := 0.0;
END_IF;

Runtime.IsFull  := (Runtime.ActiveLevel_L >= Cfg.MaxSafeVol_L);
Runtime.IsEmpty := (Runtime.ActiveLevel_L <= Cfg.MinResidualVol_L) OR Runtime.GasBreakthrough;
