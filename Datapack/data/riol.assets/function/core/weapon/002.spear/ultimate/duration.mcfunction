#> riol.assets:core/weapon/002.spear/ultimate/_
#
# Durationを処理します。
#
# @within function riol.assets:core/weapon/002.spear/tick

### 必殺技のDuration処理

    function #oh_my_dat:please
    scoreboard players remove @s UltimateDuration 1
    execute if score @s UltimateDuration matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"water_enhance_skill"}]
    execute if score @s UltimateDuration matches ..0 if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}].value set compute default integer {type:"minecraft:min",inputs:[{type:"minecraft:score",target:{type:"minecraft:fixed",name:"$WaterSpear.fluctuation.maxstack"},score:"_Database"},{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:\"fluctuation\"}].value"}]}
    execute if score @s UltimateDuration matches ..0 run tag @s add inCooldown.ultimate
    execute if score @s UltimateDuration matches ..0 run scoreboard players set @s UltimateCD 60
    execute if score @s UltimateDuration matches ..0 run playsound minecraft:block.bell.use master @s ~ ~ ~ 1 1
    execute if score @s UltimateDuration matches ..0 run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.CD set value 60
    execute if score @s UltimateDuration matches ..0 run tag @s remove inSkill.ultimate
    execute if score @s UltimateDuration matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Duration
    execute if score @s UltimateDuration matches ..0 run scoreboard players reset @s UltimateDuration