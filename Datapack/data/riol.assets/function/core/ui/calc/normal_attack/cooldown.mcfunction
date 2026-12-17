#> riol.assets:core/ui/calc/normal_attack/cooldown
#
# 
#
# @within function riol.assets:core/ui/calc/normal_attack/_

### CDの表示
scoreboard players operation $Tmp Temporary = @s NormalAttackCD
scoreboard players operation $Tmp Temporary *= $100 Temporary
scoreboard players operation $Tmp Temporary /= $Normal_CD Temporary
scoreboard players operation $Tmp Temporary < $100 Temporary
scoreboard players add $Tmp Temporary 1000
scoreboard players reset @s NormalAttack_display
execute store result storage riol_api: Tmp.ui.normal_attack int 1 run scoreboard players get $Tmp Temporary
#tellraw @a [{storage:"riol_api:",nbt:"Tmp.ui.normal_attack"},"A",{score:{name:"$Tmp",objective:Temporary}}]
scoreboard players reset $Tmp