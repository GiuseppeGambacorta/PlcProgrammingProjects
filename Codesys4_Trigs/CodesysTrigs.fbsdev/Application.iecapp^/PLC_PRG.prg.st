PROGRAM PLC_PRG
VAR
    counter : int ;

    state : StateOfMachine;


    boxCount :int;
    TrigCount : Standard.R_TRIG;
    sensor : bool;

    TrigStart : Standard.R_TRIG;

    stateString : STRING;


    countRegisters : ARRAY [0..100] of INT;
    savedTimes : int;


    trigForCount : Standard.R_TRIG;

    index : Dint;
    maxValue : int;


END_VAR

counter := counter + 1;

sensor := not modbus.sensor;

TrigCount(CLK:= sensor and state = StateOfMachine.Running);
TrigStart(CLK:= modbus.button);



CASE state of
    
  StateOfMachine.WaitForStart:

        if TrigStart.Q then
            state := StateOfMachine.Running;
        END_IF

  StateOfMachine.Running:

    if TrigCount.Q then
        boxCount := boxCount + 1;
    END_IF


    if TrigStart.Q then
            state := StateOfMachine.WaitForStart;
    END_IF



END_CASE


modbus.motor := state = StateOfMachine.Running;

stateString := TO_STRING(state);


trigForCount(CLK := state = StateOfMachine.Running);

if TrigCount.Q then
    countRegisters[savedTimes] := boxCount;
    savedTimes := savedTimes + 1;
END_IF


maxValue := 0;
for index := LOWER_BOUND(countRegisters, 1) to UPPER_BOUND(countRegisters ,1) do
    
    if countRegisters[index] > maxValue then
        maxValue := countRegisters[index];
    END_IF
END_FOR

END_PROGRAM
