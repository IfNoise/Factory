(* ============================================================================
   03. ФУНКЦИОНАЛЬНЫЕ БЛОКИ АНАЛОГОВЫХ ВХОДОВ: AS04AD-A И AS04RTD-A (ST)
   ============================================================================ *)

FUNCTION_BLOCK FB_ScalePressure_4_20mA
VAR_INPUT
    RawAI           : INT;      (* Значение из регистра D28xxx модуля AS04AD-A *)
    RawMin          : INT;      (* Обычно 0 для 4 мА *)
    RawMax          : INT;      (* Обычно 32000 для 20 мА *)
    EngMin_Bar      : REAL;     (* Нижний предел датчика, бар *)
    EngMax_Bar      : REAL;     (* Верхний предел датчика, бар *)
    ModuleErrFlag   : BOOL;     (* Ошибка/обрыв канала из статуса модуля *)
END_VAR
VAR_IN_OUT
    Ctrl            : ST_PressureCtrl;
END_VAR
VAR_OUTPUT
    SensorBreak     : BOOL;
END_VAR
VAR
    SpanRaw         : REAL;
    NormVal         : REAL;
END_VAR

Ctrl.RawAI := RawAI;

(* Контроль обрыва 4-20 мА: при выходе ниже -384 или ошибке модуля *)
SensorBreak := ModuleErrFlag OR (RawAI < -384);

SpanRaw := INT_TO_REAL(RawMax - RawMin);
IF (SpanRaw > 0.0) AND (NOT SensorBreak) THEN
    NormVal := INT_TO_REAL(RawAI - RawMin) / SpanRaw;
    Ctrl.Pressure_Bar := EngMin_Bar + NormVal * (EngMax_Bar - EngMin_Bar);
ELSE
    Ctrl.Pressure_Bar := 0.0;
END_IF;

(* Проверка коридора и аварийных уставок *)
Ctrl.Alarm_HH := (Ctrl.Pressure_Bar >= Ctrl.Limit_HH_Bar) OR SensorBreak;
Ctrl.Alarm_LL := (Ctrl.Pressure_Bar < Ctrl.Limit_LL_Bar) AND (NOT SensorBreak);
Ctrl.PressureInWindow := (Ctrl.Pressure_Bar >= (Ctrl.SetPoint_Bar - Ctrl.Hysteresis_Bar))
                     AND (Ctrl.Pressure_Bar <= (Ctrl.SetPoint_Bar + Ctrl.Hysteresis_Bar))
                     AND (NOT SensorBreak);


FUNCTION_BLOCK FB_TempRTD_Pt100
VAR_INPUT
    RawRTD          : INT;      (* Сырое значение из регистра AS04RTD-A *)
    ChannelErrCode  : WORD;     (* Код ошибки модуля для контроля 16#1808..16#180B *)
    FaultMask       : WORD;     (* Ожидаемый код ошибки канала, напр. 16#1808 для CH1 *)
END_VAR
VAR_IN_OUT
    Temp            : ST_TempCtrl;
END_VAR

Temp.RawRTD := RawRTD;

(* Проверка обрыва Pt100 или выхода за диапазон (-180..+800 C) *)
Temp.SensorFault := (ChannelErrCode = FaultMask)
                    OR (RawRTD < -1800)
                    OR (RawRTD > 8000);

IF NOT Temp.SensorFault THEN
    Temp.Temp_C := INT_TO_REAL(RawRTD) * 0.1;
ELSE
    Temp.Temp_C := 0.0;
END_IF;

Temp.Alarm_HH := (Temp.Temp_C >= Temp.Limit_HH_C) OR Temp.SensorFault;
Temp.TempInWindow := (Temp.Temp_C >= Temp.Limit_LL_C)
                  AND (Temp.Temp_C < Temp.Limit_HH_C)
                  AND (NOT Temp.SensorFault);
