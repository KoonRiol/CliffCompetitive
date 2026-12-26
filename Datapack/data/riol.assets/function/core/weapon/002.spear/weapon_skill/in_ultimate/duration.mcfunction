#> riol.assets:core/weapon/002.spear/weapon_skill/in_ultimate/duration
#
# Durationを処理します。
#
# @within function riol.assets:core/weapon/002.spear/tick

### 強化武器スキルの毎tickDuration処理

    scoreboard players operation $Tmp Temporary = @s WeaponSkillDuration_mtick
    execute store result score @s WeaponSkillDuration_mtick run compute default integer \
    {type:"minecraft:add",inputs:[\
        {type:"minecraft:score",score:"Temporary",target:{type:"minecraft:fixed",name:"$Tmp"}},\
        {type:"minecraft:constant",value:100},\
        {type:"minecraft:mul",inputs:[\
            {type:"minecraft:min",inputs:[{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:\"fluctuation\"}].value"},{type:"minecraft:score",score:"_Database",target:{type:"minecraft:fixed",name:"$WaterSpear.fluctuation.maxstack"}}]},\
            {type:"minecraft:constant",value:5}]}]}
    scoreboard players operation $Tmp Temporary = @s WeaponSkillDuration_mtick
    scoreboard players operation $Tmp Temporary /= $100 Temporary
    scoreboard players operation @s WeaponSkillDuration -= $Tmp Temporary
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Animation set compute default integer {type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Animation",fallback:0},{type:"minecraft:score",score:"Temporary",target:{type:"minecraft:fixed",name:"$Tmp"}}]}
    scoreboard players operation $Tmp Temporary *= $100 Temporary
    scoreboard players operation @s WeaponSkillDuration_mtick -= $Tmp Temporary
    scoreboard players reset $Tmp Temporary
    execute if score @s WeaponSkillDuration matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Duration
    execute if score @s WeaponSkillDuration matches ..0 run tag @s remove inSkill.weapon_skill
    execute if score @s WeaponSkillDuration matches ..0 run function riol.assets:core/weapon/002.spear/weapon_skill/in_ultimate/attack
    execute if score @s WeaponSkillDuration matches ..0 run scoreboard players reset @s WeaponSkillDuration_mtick
    execute if score @s WeaponSkillDuration matches ..0 run scoreboard players reset @s WeaponSkillDuration