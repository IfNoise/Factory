(* ============================================================================
   06. ЛОГИКА ПРОГРАММЫ БЛОКИРОВОК (PRG_SafetyInterlocks — ST-эквивалент)
   Примечание: таймеры T_NoFlow / T_Leak и физические выходы Y рекомендуется
   размещать в LD-обвязке.
   ============================================================================ *)

(* 1. Вход ESD (NC-контакт: TRUE = норма, FALSE = нажата кнопка) *)
Safety.ESD_Pressed := NOT DI_ESD_Healthy;
IF Safety.ESD_Pressed THEN
    Safety.ActiveFault := FLT_ESD_ACTIVE;
END_IF;

(* 2. Контроль давления HH / LL *)
IF Pressure.Pressure_Bar >= Pressure.Limit_HH_Bar THEN
    Pressure.Alarm_HH := TRUE;
    IF Safety.ActiveFault = FLT_NONE THEN
        Safety.ActiveFault := FLT_PRESSURE_HH;
    END_IF;
END_IF;

(* 3. Контроль отсутствия потока (No-Flow) в шаге ST_DOSING *)
NoFlowCondition := (Runtime.State = ST_DOSING)
                   AND Valve_Drain.OutCoil
                   AND (Runtime.OutCounter_PV = PrevCounter_PV);

(* Таймер T_NoFlow (100 мс) отрабатывается в LD или через экземпляр TON *)
IF T_NoFlow_Done THEN
    Safety.NoFlowFault := TRUE;
    IF Safety.ActiveFault = FLT_NONE THEN
        Safety.ActiveFault := FLT_NO_FLOW;
    END_IF;
END_IF;

(* 4. Контроль утечки (Leakage) при закрытом сливе *)
LeakCondition := (NOT Valve_Drain.OutCoil)
                 AND (Runtime.State <> ST_CUTOFF_WAIT)
                 AND (Runtime.OutCounter_PV > PrevCounter_PV);

IF T_Leak_Done THEN
    Safety.LeakageFault := TRUE;
    IF Safety.ActiveFault = FLT_NONE THEN
        Safety.ActiveFault := FLT_LEAKAGE;
    END_IF;
END_IF;

(* Обновление буфера импульсов для следующего скана *)
PrevCounter_PV := Runtime.OutCounter_PV;

(* 5. Разрешение пуска *)
Safety.PermissiveOK := (NOT Safety.ESD_Pressed)
                       AND (Safety.ActiveFault = FLT_NONE)
                       AND (Pressure.Pressure_Bar < Pressure.Limit_HH_Bar)
                       AND (Runtime.TankBalance_L >= Cfg.TargetVolume_L);

(* 6. Сброс аварий *)
IF FaultReset_OneShot AND (NOT Safety.ESD_Pressed) THEN
    Safety.NoFlowFault  := FALSE;
    Safety.LeakageFault := FALSE;
    Pressure.Alarm_HH   := FALSE;
    Pressure.Alarm_LL   := FALSE;
    Safety.ActiveFault  := FLT_NONE;
END_IF;

(* 7. Матрица разрешений на клапаны *)
Valve_N2_In.InterlockAllow := (Safety.ActiveFault = FLT_NONE) AND (NOT Safety.ESD_Pressed);
Valve_Drain.InterlockAllow := (Safety.ActiveFault = FLT_NONE) AND (NOT Safety.ESD_Pressed);
Valve_Vent.InterlockAllow  := NOT Safety.ESD_Pressed;

Valve_N2_In.OutCoil := Valve_N2_In.CmdOpen AND Valve_N2_In.InterlockAllow;
Valve_Drain.OutCoil := Valve_Drain.CmdOpen AND Valve_Drain.InterlockAllow;
Valve_Vent.OutCoil  := Valve_Vent.CmdOpen  AND Valve_Vent.InterlockAllow;
