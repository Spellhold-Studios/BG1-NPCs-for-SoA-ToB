APPEND ~%grundblood_dialog%~

IF ~IsGabber(Player1) InParty(Myself) PartyHasItemIdentified("NWGRUND") GlobalLT("7XGrundblood", "GLOBAL", 2)~ THEN BEGIN GrundbloodPID
  SAY @18
  IF ~Global("7XGrundblood", "GLOBAL", 0)~ THEN REPLY @1 DO ~SetGlobal("7XGrundblood", "GLOBAL", 1)~ GOTO GrundbloodInspect
  IF ~Global("7XGrundblood", "GLOBAL", 1)~ THEN REPLY @19 GOTO GrundbloodFollowup
  IF ~~ THEN REPLY @20 EXIT
END

END
