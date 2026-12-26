#> riol.cc:core/damage/damage_indicator/_
#
#
#
#

### ダメージを表示します。

    #追加ダメージを先にやっておく
    execute if score $addDamage_holder Temporary matches 0.. run function riol.assets:api/add_damage/damage_indicator

    #召喚位置をランダムに決定
    execute store result storage riol_api: DamageAPI.Output.IndicatorPosX float 0.01 run random value -50..50
    execute store result storage riol_api: DamageAPI.Output.IndicatorPosZ float 0.01 run random value -50..50
    execute store result score $Temp Temporary run random value -50..50
    scoreboard players add $Temp Temporary 120
    execute store result storage riol_api: DamageAPI.Output.IndicatorPosY float 0.01 run scoreboard players get $Temp Temporary
    scoreboard players reset $Temp Temporary

    #正確な設置の場合、相対座標0,0,0に設置
    execute if data storage riol_api: DamageAPI.Argument{ExactLocation:1b} run function riol.cc:core/damage/damage_indicator/exact_location

    #特殊な確定ダメージ(旋風ダメージ)のダメージ表示
    execute if data storage riol_api: DamageAPI.Argument{DamageType:"TrueDamage"} if data storage riol_api: DamageAPI.Argument{ElementType:"Wind"} run return run function riol.cc:core/damage/damage_indicator/type/whirlwind with storage riol_api: DamageAPI.Output

    #ダメージの表示
    execute if data storage riol_api: DamageAPI.Argument{ElementType:"Wind"} run return run function riol.cc:core/damage/damage_indicator/type/wind with storage riol_api: DamageAPI.Output
    execute if data storage riol_api: DamageAPI.Argument{ElementType:"Water"} run return run function riol.cc:core/damage/damage_indicator/type/water with storage riol_api: DamageAPI.Output

    #例外
    function riol.cc:core/damage/damage_indicator/type/other with storage riol_api: DamageAPI.Output