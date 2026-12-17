#> riol.cc:core/damage/health_subtract/loop
#
#
#
# @within 
#   function riol.cc:core/damage/health_subtract/_
#   function riol.cc:core/damage/health_subtract/loop

### ダメージをListから読み込んで次の関数に渡します

    #自分のHPと比較してダメージの方が上回っていたら、死亡判定を付ける。
    data modify storage riol_api: Calc.A set compute default float riol.cc:damage_api/health_check/_
    execute if data storage riol_api: Calc{A:0.0f} run tag @s add Death
    execute if data storage riol_api: Calc{A:0.0f} if data storage riol_api: Output.Array[-1].attackerID run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData.attackerID set from storage riol_api: Output.Array[-1].attackerID
    execute if data storage riol_api: Calc{A:0.0f} unless data storage riol_api: Output.Array[-1].attackerID run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData.noOwner set value true
    execute if data storage riol_api: Calc{A:0.0f} run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData.damageName set from storage riol_api: Output.Array[-1].damageName
    execute if data storage riol_api: Calc{A:0.0f} run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData.entityType set from storage riol_api: Output.Array[-1].entityType._
    #データをないないしてばいばい
    execute if data storage riol_api: Calc{A:0.0f} if entity @s[tag=Death] run data remove storage riol_api: Output.Array
    execute if data storage riol_api: Calc{A:0.0f} if entity @s[tag=Death] run return run data remove storage riol_api: Calc

    #アシスト用にダメージログを残しておく
    execute unless data storage riol_api: Calc{A:0.0f} run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Log.damageData
    execute unless data storage riol_api: Calc{A:0.0f} if data storage riol_api: Output.Array[-1].attackerID run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Log.damageData.attackerID set from storage riol_api: Output.Array[-1].attackerID
    execute unless data storage riol_api: Calc{A:0.0f} unless data storage riol_api: Output.Array[-1].attackerID run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Log.damageData.noOwner set value true
    execute unless data storage riol_api: Calc{A:0.0f} run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Log.damageData.damageName set from storage riol_api: Output.Array[-1].damageName
    execute unless data storage riol_api: Calc{A:0.0f} run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Log.damageData.entityType set from storage riol_api: Output.Array[-1].entityType._

    #HPの方が上回っていたらダメージを与える(攻撃者あり)
    execute unless data storage riol_api: Calc{A:0.0f} if data storage riol_api: Output.Array[-1].attackerID if data storage riol_api: Output.Array[-1].isKnockback run function riol.cc:core/damage/health_subtract/need_attacker/knockback with storage riol_api: Output.Array[-1]
    execute unless data storage riol_api: Calc{A:0.0f} if data storage riol_api: Output.Array[-1].attackerID unless data storage riol_api: Output.Array[-1].isKnockback run function riol.cc:core/damage/health_subtract/need_attacker/_ with storage riol_api: Output.Array[-1]

    #〃(攻撃者なし)
    execute unless data storage riol_api: Calc{A:0.0f} unless data storage riol_api: Output.Array[-1].attackerID if data storage riol_api: Output.Array[-1].isKnockback run function riol.cc:core/damage/health_subtract/no_attacker/knockback with storage riol_api: Output.Array[-1]
    execute unless data storage riol_api: Calc{A:0.0f} unless data storage riol_api: Output.Array[-1].attackerID unless data storage riol_api: Output.Array[-1].isKnockback run function riol.cc:core/damage/health_subtract/no_attacker/_ with storage riol_api: Output.Array[-1]


    #使い終わったデータはないない
    data remove storage riol_api: Output.Array[-1]
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Cache.NBT.AbsorptionAmount set compute default float riol.cc:damage_api/health_check/absorption
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Cache.NBT.Health set compute default float riol.cc:damage_api/health_check/health
    data remove storage riol_api: Calc


    #まだデータあるならもういっちょ
    execute if data storage riol_api: Output.Array[-1] run function riol.cc:core/damage/health_subtract/loop