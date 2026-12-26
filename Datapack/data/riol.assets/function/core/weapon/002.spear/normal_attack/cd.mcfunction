#> riol.assets:core/weapon/002.spear/normal_attack/cd
#
# CDを処理します。
#
# @within function riol.assets:core/weapon/002.spear/tick

### 通常攻撃の毎tickCD処理

    scoreboard players operation $Tmp Temporary = @s NormalAttackCD_mtick
    execute store result score @s NormalAttackCD_mtick run compute default integer \
    {type:"minecraft:add",inputs:[\
        {type:"minecraft:score",score:"Temporary",target:{type:"minecraft:fixed",name:"$Tmp"}},\
        {type:"minecraft:constant",value:100},\
        {type:"minecraft:mul",inputs:[\
            {type:"minecraft:min",inputs:[{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:\"fluctuation\"}].value"},{type:"minecraft:score",score:"_Database",target:{type:"minecraft:fixed",name:"$WaterSpear.fluctuation.maxstack"}}]},\
            {type:"minecraft:constant",value:5}]}]}
    scoreboard players operation $Tmp Temporary = @s NormalAttackCD_mtick
    scoreboard players operation $Tmp Temporary /= $100 Temporary
    scoreboard players operation @s NormalAttackCD -= $Tmp Temporary
    scoreboard players operation $Tmp Temporary *= $100 Temporary
    scoreboard players operation @s NormalAttackCD_mtick -= $Tmp Temporary
    scoreboard players reset $Tmp Temporary
    execute if score @s NormalAttackCD matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.NormalAttackData.CD
    execute if score @s NormalAttackCD matches ..0 run tag @s remove inCooldown.normal_attack
    #execute if score @s NormalAttackCD matches ..0 run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.5 1.5 1
    #execute if score @s NormalAttackCD matches ..0 run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.5 1 1
    execute if score @s NormalAttackCD matches ..0 run scoreboard players reset @s NormalAttackCD_mtick
    execute if score @s NormalAttackCD matches ..0 run scoreboard players reset @s NormalAttackCD