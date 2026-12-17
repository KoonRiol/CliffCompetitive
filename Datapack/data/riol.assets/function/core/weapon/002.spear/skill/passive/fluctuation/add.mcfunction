#> riol.assets:core/weapon/002.spear/skill/passive/fluctuation/add
#
# 揺らぎの付与
#
# @within function riol.assets:core/weapon/002.spear/skill/passive/hit_skill

# 揺らぎを自分に付与
data modify storage riol_api: CustomEffects.Argument.value set value 1i
data modify storage riol_api: CustomEffects.Argument.duration._ set value "infinity"
data modify storage riol_api: CustomEffects.Argument.name set value "揺らぎ"
data modify storage riol_api: CustomEffects.Argument.type set value "nore"
data modify storage riol_api: CustomEffects.Argument.id set value "fluctuation"
execute store result storage riol_api: CustomEffects.Argument.owner int 1 run scoreboard players get @s OhMyDatID
data modify storage riol_api: CustomEffects.Argument.deathReset set value 1b
data modify storage riol_api: CustomEffects.Argument.treatable set value 0b
data modify storage riol_api: CustomEffects.Argument.stackable set value 0b
function riol.cc:core/custom_effect/add
data remove storage riol_api: CustomEffects

# 攻撃速度の加算
execute store result storage riol_api: Tmp.Owner int 1 run scoreboard players get @s OhMyDatID
execute as @e[tag=riol.cc.001_WaterSpear.skill2.summon_entity] if function riol.cc:core/owner_check/check_summon_entity run function riol.assets:core/weapon/002.spear/skill/2/add_attackspeed
data remove storage riol_api: Tmp