FUNCTION_BLOCK wewe
  VAR_OUTPUT
    motor : BOOL;
  END_VAR
  VAR_INPUT
    button : BOOL;
  END_VAR

  motor := button OR motor;
END_FUNCTION_BLOCK

PROGRAM main
  VAR
    localvar2 : INT;
    ciao : wewe;
  END_VAR
  VAR
    LocalVar AT %IW0 : INT;
    ANOTHERVAR AT %MW0 : INT;
  END_VAR

  LocalVar := LocalVar + 1;


  LocalVar2 := LocalVar2 + 1;


  ciao(true);
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
