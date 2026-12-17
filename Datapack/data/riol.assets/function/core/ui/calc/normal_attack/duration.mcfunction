#> riol.assets:core/ui/calc/normal_attack/duration
#
#
#
# @within function riol.assets:core/ui/calc/normal_attack/_

### CDの表示
scoreboard players operation $Tmp Temporary = @s NormalAttackDuration
scoreboard players operation $Tmp Temporary *= $100 Temporary
scoreboard players operation $Tmp Temporary /= $Normal_Duration Temporary
scoreboard players operation $Tmp Temporary < $100 Temporary
scoreboard players add $Tmp Temporary 2000
execute store result storage riol_api: Tmp.ui.normal_attack int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp

execute if score @s NormalAttack_display matches ..25 run scoreboard players set @s NormalAttack_display 25
scoreboard players add @s NormalAttack_display 1
scoreboard players operation $Tmp Temporary = @s NormalAttack_display
execute if score @s NormalAttack_display matches 123 run scoreboard players set @s NormalAttack_display 25
scoreboard players add $Tmp Temporary 3975
execute store result storage riol_api: Tmp.ui.normal_attack_style int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp