#> riol.assets:core/weapon/002.spear/weapon_skill/cd
#
# CDを処理します。
#
# @within function riol.assets:core/weapon/002.spear/tick

### 武器スキルの毎tickCD処理

    scoreboard players operation $Tmp Temporary = @s WeaponSkillCD_mtick
    execute store result score @s WeaponSkillCD_mtick run compute default integer \
    {type:"minecraft:add",inputs:[\
        {type:"minecraft:score",score:"Temporary",target:{type:"minecraft:fixed",name:"$Tmp"}},\
        {type:"minecraft:constant",value:100},\
        {type:"minecraft:mul",inputs:[\
            {type:"minecraft:min",inputs:[{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:\"fluctuation\"}].value"},{type:"minecraft:score",score:"_Database",target:{type:"minecraft:fixed",name:"$WaterSpear.fluctuation.maxstack"}}]},\
            {type:"minecraft:constant",value:5}]}]}
    scoreboard players operation $Tmp Temporary = @s WeaponSkillCD_mtick
    scoreboard players operation $Tmp Temporary /= $100 Temporary
    scoreboard players operation @s WeaponSkillCD -= $Tmp Temporary
    scoreboard players operation $Tmp Temporary *= $100 Temporary
    scoreboard players operation @s WeaponSkillCD_mtick -= $Tmp Temporary
    scoreboard players reset $Tmp Temporary
    execute if score @s WeaponSkillCD matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.CD
    execute if score @s WeaponSkillCD matches ..0 run tag @s remove inCooldown.weapon_skill
    execute if score @s WeaponSkillCD matches ..0 run playsound minecraft:block.iron_trapdoor.open master @s ~ ~ ~ 2 2 1
    execute if score @s WeaponSkillCD matches ..0 run playsound minecraft:block.iron_door.open master @s ~ ~ ~ 2 2 1
    execute if score @s WeaponSkillCD matches ..0 run playsound minecraft:block.iron_trapdoor.close master @s ~ ~ ~ 2 2 1
    execute if score @s WeaponSkillCD matches ..0 if predicate riol.assets:weapon/002.spear/player/mainhand/water_spear run item modify entity @s weapon.mainhand riol.assets:002.spear/return/weapon
    execute if score @s WeaponSkillCD matches ..0 run scoreboard players reset @s WeaponSkillCD_mtick
    execute if score @s WeaponSkillCD matches ..0 run scoreboard players reset @s WeaponSkillCD