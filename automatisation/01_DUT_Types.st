(* ============================================================================
   01. ПОЛЬЗОВАТЕЛЬСКИЕ ТИПЫ ДАННЫХ (DUT: ENUM & STRUCT)
   Платформа: Delta AS228T-A / DIADesigner 1.14.0
   ============================================================================ *)

TYPE E_BatchState :
(
    ST_IDLE := 0,
    ST_PRE_PRESSURIZE := 1,
    ST_STABILIZE := 2,
    ST_DOSING := 3,
    ST_CUTOFF_WAIT := 4,
    ST_VENTING := 5,
    ST_DONE := 6,
    ST_FAULT := 7
);
END_TYPE

TYPE E_FaultCode :
(
    FLT_NONE := 0,
    FLT_ESD_ACTIVE := 1,
    FLT_PRESSURE_HH := 2,
    FLT_PRESSURE_LL := 3,
    FLT_NO_FLOW := 4,
    FLT_LEAKAGE := 5,
    FLT_OVERFLOW := 6,
    FLT_TANK_LOW := 7,
    FLT_TEMP_HH := 8,
    FLT_SENSOR_BREAK := 9
);
END_TYPE

TYPE E_V300_State :
(
    V300_IDLE := 0,
    V300_VACUUM_PULL := 1,
    V300_FILLING := 2,
    V300_PRESSURIZE := 3,
    V300_TRANSFER_CRC := 4,
    V300_EMPTY_DETECT := 5,
    V300_VENTING := 6,
    V300_FAULT := 7
);
END_TYPE

(* --- Контур дозирования V-100 (FE-102 / XV-102) --- *)
TYPE ST_DosingConfig :
STRUCT
    TargetVolume_L      : REAL;                 (* Заданная доза, л *)
    KFactor_Base        : REAL;                 (* Базовый K-фактор, имп/л *)
    PreAct_Pulses       : DINT;                 (* Текущее упреждение выбега, имп *)
    MaxOverrun_Pulses   : DINT;                 (* Допустимый перелив, имп *)
    NoFlowTimeout_ms    : DINT;                 (* Тайм-аут отсутствия потока, мс *)
    Curve_FreqHz        : ARRAY[0..7] OF REAL;  (* Таблица частот для DSCLM *)
    Curve_KFactor       : ARRAY[0..7] OF REAL;  (* Таблица K-фактора для DSCLM *)
    OverrunHist_Pulses  : ARRAY[0..2] OF DINT;  (* Кольцевой буфер выбега *)
    HistIndex           : INT;                  (* Текущий индекс буфера 0..2 *)
END_STRUCT
END_TYPE

TYPE ST_DosingRuntime :
STRUCT
    State               : E_BatchState;
    CutoffTarget_Pulses : DINT;                 (* Расчётная уставка для DHSCS *)
    OutCounter_PV       : DINT;                 (* Текущее значение выходного HC *)
    InCounter_PV        : DINT;                 (* Текущее значение входного HC *)
    PulseFreq_Hz        : DINT;                 (* Частота импульсов с DSPD *)
    CurrentFlow_LPM     : REAL;                 (* Мгновенный расход, л/мин *)
    DosedVolume_L       : REAL;                 (* Отпущено за цикл, л *)
    TankBalance_L       : REAL;                 (* Расчётный остаток в ёмкости, л *)
    CutoffInterruptHit  : BOOL;                 (* Флаг срабатывания прерывания I2xx *)
    CycleBusy           : BOOL;                 (* Идёт цикл дозирования *)
END_STRUCT
END_TYPE

(* --- Контуры давления (PIT-101, PIT-201) и температуры (TE-201) --- *)
TYPE ST_PressureCtrl :
STRUCT
    RawAI               : INT;                  (* Сырое значение с модуля 4-20 мА *)
    Pressure_Bar        : REAL;                 (* Текущее давление, бар *)
    SetPoint_Bar        : REAL;                 (* Рабочая уставка наддува *)
    Hysteresis_Bar      : REAL;                 (* Коридор удержания *)
    Limit_HH_Bar        : REAL;                 (* Аварийный верхний порог *)
    Limit_LL_Bar        : REAL;                 (* Нижний рабочий порог *)
    PressureInWindow    : BOOL;                 (* Разрешение на открытие слива *)
    Alarm_HH            : BOOL;
    Alarm_LL            : BOOL;
END_STRUCT
END_TYPE

TYPE ST_TempCtrl :
STRUCT
    RawRTD              : INT;                  (* Сырое значение с AS04RTD-A, в 0.1 град. C *)
    Temp_C              : REAL;                 (* Температура, град. C *)
    Limit_HH_C          : REAL;                 (* Верхний предел перед CE-200, град. C *)
    Limit_LL_C          : REAL;                 (* Нижний предел, град. C *)
    TempInWindow        : BOOL;                 (* Температура в норме для пуска *)
    Alarm_HH            : BOOL;                 (* Перегрев после E-101 *)
    SensorFault         : BOOL;                 (* Обрыв / выход за диапазон Pt100 *)
END_STRUCT
END_TYPE

(* --- Арматура и безопасность --- *)
TYPE ST_ValveCtrl :
STRUCT
    CmdOpen             : BOOL;                 (* Команда от SFC/ST *)
    InterlockAllow      : BOOL;                 (* Разрешение от LD-блокировок *)
    OutCoil             : BOOL;                 (* Итоговое состояние выхода *)
    OpenTime_ms         : DINT;                 (* Наработка/время открытия *)
    Fault               : BOOL;                 (* Ошибка/тайм-аут привода *)
END_STRUCT
END_TYPE

TYPE ST_SafetyStatus :
STRUCT
    PermissiveOK        : BOOL;                 (* Все условия пуска выполнены *)
    ESD_Pressed         : BOOL;                 (* Аварийный стоп *)
    NoFlowFault         : BOOL;                 (* Давление есть — потока нет *)
    LeakageFault        : BOOL;                 (* Клапан закрыт — поток есть *)
    ActiveFault         : E_FaultCode;
END_STRUCT
END_TYPE

(* --- Буферная ёмкость V-300 --- *)
TYPE ST_V300_Config :
STRUCT
    VesselTotalVol_L    : REAL;                 (* Полный объём V-300, л *)
    MaxSafeVol_L        : REAL;                 (* Порог верхнего заполнения, напр. 80% объёма *)
    MinResidualVol_L    : REAL;                 (* Неснижаемый остаток, л *)
    ExpectedBatchIn_L   : REAL;                 (* Ожидаемый приход мисцеллы за 1 цикл CE-200, л *)
    VacTarget_Bar       : REAL;                 (* Целевой вакуум приёма, напр. -0.4 бар *)
    PressTarget_Bar     : REAL;                 (* Давление выдавливания N2, напр. 1.5 бар *)
    PressHyst_Bar       : REAL;                 (* Гистерезис удержания давления, бар *)
    VentDone_Bar        : REAL;                 (* Порог сброса давления, напр. 0.05 бар *)
    KFactor_FE401       : REAL;                 (* K-фактор FE-401 (HC208), имп/л *)
    MaxLiquidFlow_LPM   : REAL;                 (* Порог скачка частоты при прорыве газа, л/мин *)
    MaxFillTime_ms      : DINT;                 (* Предельное время приёма *)
    MaxTransferTime_ms  : DINT;                 (* Предельное время выдавливания *)
    UseVentOnFill       : BOOL;                 (* FALSE = вакуум (XV-201b), TRUE = дыхание (XV-201a) *)
    HasPhysicalLevel    : BOOL;                 (* FALSE = программный уровень, TRUE = физический LIT *)
END_STRUCT
END_TYPE

TYPE ST_V300_Runtime :
STRUCT
    State               : E_V300_State;
    EstVolume_L         : REAL;                 (* Программная оценка объёма, л (Retain) *)
    PhysicalLevel_L     : REAL;                 (* Резерв под будущий датчик уровня, л *)
    ActiveLevel_L       : REAL;                 (* Рабочий уровень для SFC и HMI, л *)
    EstFillPct          : REAL;                 (* Заполнение, 0..100 % *)
    FE401_Counter_PV    : DINT;                 (* Текущее значение HC208 *)
    FE401_Flow_LPM      : REAL;                 (* Мгновенный расход на FE-401, л/мин *)
    TransferredBatch_L  : REAL;                 (* Выдавлено за текущий цикл, л *)
    GasBreakthrough     : BOOL;                 (* Обнаружен прорыв газа в FE-401 *)
    IsFull              : BOOL;                 (* Достигнут MaxSafeVol_L *)
    IsEmpty             : BOOL;                 (* Достигнут MinResidualVol_L или прорыв газа *)
END_STRUCT
END_TYPE

(* --- Накопитель мисцеллы V-400 --- *)
TYPE ST_V400_Config :
STRUCT
    VesselTotalVol_L    : REAL;                 (* Полный объём V-400, л — Retain *)
    MaxSafeVol_L        : REAL;                 (* Верхний порог блокировки приёма из V-300, л *)
    MinLowVol_L         : REAL;                 (* Нижний предупредительный порог для выпарки, л *)
    KFactor_FE401       : REAL;                 (* K-фактор входного FE-401 (HC208), имп/л *)
    KFactor_FE402       : REAL;                 (* K-фактор выходного FE-402 (HC212), имп/л *)
    MaxFlow_FE402_LPM   : REAL;                 (* Порог скачка расхода при вскипании/прорыве газа *)
    HasPhysicalLevel    : BOOL;                 (* Задел под будущий уровнемер LIT *)
END_STRUCT
END_TYPE

TYPE ST_V400_Runtime :
STRUCT
    EstVolume_L         : REAL;                 (* Расчётный объём мисцеллы в V-400, л — Retain *)
    PhysicalLevel_L     : REAL;                 (* Резерв под физический датчик, л *)
    ActiveLevel_L       : REAL;                 (* Рабочий уровень для блокировок и HMI, л *)
    EstFillPct          : REAL;                 (* Заполнение, 0..100 % *)
    FE401_Counter_PV    : DINT;                 (* Счётчик HC208 (вход) *)
    FE402_Counter_PV    : DINT;                 (* Счётчик HC212 (выход) *)
    FE401_Flow_LPM      : REAL;                 (* Мгновенный приход, л/мин *)
    FE402_Flow_LPM      : REAL;                 (* Мгновенный расход на испаритель, л/мин *)
    TotalIn_L           : REAL;                 (* Накопленный приход за смену/партию, л *)
    TotalOut_L          : REAL;                 (* Накопленный уход на выпарку, л *)
    IsHighLevel         : BOOL;                 (* Запрет выдавливания из V-300 *)
    IsLowLevel          : BOOL;                 (* Предупреждение: ёмкость почти пуста *)
    VaporOrGasAlert     : BOOL;                 (* Аномальный скачок частоты FE-402 *)
END_STRUCT
END_TYPE
