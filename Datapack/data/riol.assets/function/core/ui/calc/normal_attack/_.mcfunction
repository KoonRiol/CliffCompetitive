#> riol.assets:core/ui/calc/normal_attack/_
#
#
#
# 

### 通常攻撃のCDなどを取得

execute if entity @s[tag=inSkill.normal_attack] run return run function riol.assets:core/ui/calc/normal_attack/duration
execute if entity @s[tag=inCooldown.normal_attack] run return run function riol.assets:core/ui/calc/normal_attack/cooldown
scoreboard players add @s NormalAttack_display 1
scoreboard players operation $Tmp Temporary = @s NormalAttack_display
execute if score @s NormalAttack_display matches 124.. run scoreboard players set @s NormalAttack_display 25
scoreboard players add $Tmp Temporary 3000
execute store result storage riol_api: Tmp.ui.normal_attack int 1 run scoreboard players get $Tmp Temporary
#tellraw @a [{storage:"riol_api:",nbt:"Tmp.ui"},"A",{score:{name:"$Tmp",objective:Temporary}}]
scoreboard players reset $Tmp