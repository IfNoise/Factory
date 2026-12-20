(* ============================================================================
   02. ФУНКЦИОНАЛЬНЫЙ БЛОК РАСЧЁТА ДОЗЫ И КОРРЕКЦИИ ВЫБЕГА (ST)
   ============================================================================ *)

FUNCTION_BLOCK FB_DosingMath
VAR_INPUT
    CalcTargetTrigger : BOOL;  (* Импульс перед открытием слива *)
    UpdateOverrunTrig : BOOL;  (* Импульс после затухания потока в ST_CUTOFF_WAIT *)
END_VAR
VAR_IN_OUT
    Cfg     : ST_DosingConfig;
    Runtime : ST_DosingRuntime;
END_VAR
VAR_OUTPUT
    TargetPulses : DINT;       (* Полная расчётная доза в импульсах *)
    OverrunFault : BOOL;       (* Превышен допуск перелива *)
END_VAR
VAR
    CalcTemp     : DINT;
    ActualError  : DINT;
    SumHist      : DINT;
END_VAR

(* 1. Расчёт уставки отсечки для DHSCS перед началом дозирования *)
TargetPulses := REAL_TO_DINT(Cfg.TargetVolume_L * Cfg.KFactor_Base);

IF CalcTargetTrigger THEN
    CalcTemp := TargetPulses - Cfg.PreAct_Pulses;
    IF CalcTemp < 1 THEN
        CalcTemp := 1; (* Защита от нулевой/отрицательной уставки *)
    END_IF;
    Runtime.CutoffTarget_Pulses := CalcTemp;
    Runtime.CutoffInterruptHit  := FALSE;
    OverrunFault := FALSE;
END_IF;

(* 2. Расчёт фактического объёма в реальном времени *)
IF Cfg.KFactor_Base > 0.0 THEN
    Runtime.DosedVolume_L := DINT_TO_REAL(Runtime.OutCounter_PV) / Cfg.KFactor_Base;
END_IF;

(* 3. Автокоррекция выбега после полной остановки потока *)
IF UpdateOverrunTrig THEN
    (* Фактический выбег = сколько импульсов набежало после точки отсечки *)
    ActualError := Runtime.OutCounter_PV - Runtime.CutoffTarget_Pulses;
    IF ActualError < 0 THEN
        ActualError := 0;
    END_IF;

    (* Проверка допуска перелива относительно заданной дозы *)
    IF (Runtime.OutCounter_PV - TargetPulses) > Cfg.MaxOverrun_Pulses THEN
        OverrunFault := TRUE;
    END_IF;

    (* Запись в кольцевой буфер последних 3 циклов *)
    Cfg.OverrunHist_Pulses[Cfg.HistIndex] := ActualError;
    Cfg.HistIndex := (Cfg.HistIndex + 1) MOD 3;

    (* Скользящее среднее для следующего цикла *)
    SumHist := Cfg.OverrunHist_Pulses[0]
             + Cfg.OverrunHist_Pulses[1]
             + Cfg.OverrunHist_Pulses[2];
    Cfg.PreAct_Pulses := SumHist / 3;
END_IF;
