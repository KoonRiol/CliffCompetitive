#> riol.assets:core/weapon/002.spear/skill/passive/fluctuation/update
#
# 揺らぎ(層数の更新)
#
# @within function riol.assets:core/weapon/002.spear/skill/passive/hit_skill

# 層数の更新
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}].value set compute default integer {type:"minecraft:min",inputs:[{type:"minecraft:score",target:{type:"minecraft:fixed",name:"$WaterSpear.fluctuation.maxstack"},score:"_Database"},{type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:\"fluctuation\"}].value"},{type:"minecraft:constant",value:1}]}]}

# 攻撃速度の加算
execute store result storage riol_api: Tmp.Owner int 1 run scoreboard players get @s OhMyDatID
execute as @e[tag=riol.cc.001_WaterSpear.skill2.summon_entity] if function riol.cc:core/owner_check/check_summon_entity run function riol.assets:core/weapon/002.spear/skill/2/add_attackspeed
data remove storage riol_api: Tmp