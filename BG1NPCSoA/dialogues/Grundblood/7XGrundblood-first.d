EXTEND_BOTTOM ~7Xkaga~ %grundblood_shop_states%
  IF ~PartyHasItemIdentified("NWGRUND") Global("7XGrundblood", "GLOBAL", 0)~ THEN REPLY @1 DO ~SetGlobal("7XGrundblood", "GLOBAL", 1)~ GOTO GrundbloodInspect
  IF ~PartyHasItemIdentified("NWGRUND") Global("7XGrundblood", "GLOBAL", 1)~ THEN REPLY @19 GOTO GrundbloodFollowup
END
