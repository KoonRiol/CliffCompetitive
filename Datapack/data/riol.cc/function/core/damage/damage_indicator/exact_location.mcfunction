    execute store result storage riol_api: DamageAPI.Output.IndicatorPosX float 0.01 run random value -10..10
    execute store result storage riol_api: DamageAPI.Output.IndicatorPosZ float 0.01 run random value -10..10
    execute store result score $Temp Temporary run random value -10..10
    execute store result storage riol_api: DamageAPI.Output.IndicatorPosY float 0.01 run scoreboard players get $Temp Temporary
    scoreboard players reset $Temp Temporary