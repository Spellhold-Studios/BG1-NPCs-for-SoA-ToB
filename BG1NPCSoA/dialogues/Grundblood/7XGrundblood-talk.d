APPEND ~%grundblood_dialog%~

IF ~~ THEN BEGIN GrundbloodInspect
  SAY @2 = @3
  IF ~~ THEN REPLY @4 GOTO GrundbloodUrgency
END

IF ~~ THEN BEGIN GrundbloodUrgency
  SAY @5
  IF ~~ THEN REPLY @6 GOTO GrundbloodDecision
END

IF ~~ THEN BEGIN GrundbloodDecision
  SAY @7
  IF ~~ THEN REPLY @8 GOTO GrundbloodWait
  IF ~~ THEN REPLY @10 GOTO GrundbloodDecline
  IF ~~ THEN REPLY @12 GOTO GrundbloodDrink
END

IF ~~ THEN BEGIN GrundbloodFollowup
  SAY @17
  IF ~~ THEN REPLY @8 GOTO GrundbloodWait
  IF ~~ THEN REPLY @10 GOTO GrundbloodDecline
  IF ~~ THEN REPLY @12 GOTO GrundbloodDrink
END

IF ~~ THEN BEGIN GrundbloodWait
  SAY @9
  %grundblood_finish%
END

IF ~~ THEN BEGIN GrundbloodDecline
  SAY @11
  %grundblood_finish%
END

IF ~~ THEN BEGIN GrundbloodDrink
  SAY @13 = @14
  %grundblood_finish%
  IF ~PartyHasItemIdentified("NWGRUND") Global("7XGrundblood", "GLOBAL", 1)~ THEN DO ~
    CreateCreatureObjectOffScreen("7XITMDES", Player1, 0, 0, 0)
    ActionOverride("7XITMDES", TakePartyItem("NWGRUND"))
    ActionOverride("7XITMDES", DestroySelf())
    ApplySpellRES("7XGRUND", Myself)
    SetGlobal("7XGrundblood", "GLOBAL", 2)
  ~ GOTO GrundbloodAfterDrink
END

IF ~~ THEN BEGIN GrundbloodAfterDrink
  SAY @21
  IF ~~ THEN REPLY @15 GOTO GrundbloodResult
END

IF ~~ THEN BEGIN GrundbloodResult
  SAY @16
  %grundblood_finish%
END

END
