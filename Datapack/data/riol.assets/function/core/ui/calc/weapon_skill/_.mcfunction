#> riol.assets:core/ui/calc/weapon_skill/_
#
#
#
# 

### 武器スキルのCDなどを取得

execute if entity @s[tag=inSkill.weapon_skill] run return run function riol.assets:core/ui/calc/weapon_skill/duration
execute if entity @s[tag=inCooldown.weapon_skill] run return run function riol.assets:core/ui/calc/weapon_skill/cooldown
scoreboard players add @s WeaponSkill_display 1
scoreboard players operation $Tmp Temporary = @s WeaponSkill_display
execute if score @s WeaponSkill_display matches 124 run scoreboard players set @s WeaponSkill_display 25
scoreboard players add $Tmp Temporary 3000
execute store result storage riol_api: Tmp.ui.weapon_skill int 1 run scoreboard players get $Tmp Temporary
scoreboard players reset $Tmp