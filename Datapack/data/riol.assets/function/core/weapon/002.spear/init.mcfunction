#> riol.assets:core/weapon/002.spear/init
#
#   死亡時の初期化処理を行います
#

# remove
scoreboard players reset @s NormalAttackDuration
scoreboard players reset @s NormalAttackCD
scoreboard players reset @s NormalAttackCD_mtick
scoreboard players reset @s Skill1Duration
scoreboard players reset @s Skill1CD
scoreboard players reset @s Skill1CD_mtick
scoreboard players reset @s Skill2Duration
scoreboard players reset @s Skill2CD
scoreboard players reset @s Skill2CD_mtick
scoreboard players reset @s UltimateDuration
scoreboard players reset @s UltimateCD
scoreboard players reset @s UltimateCD_mtick
scoreboard players reset @s SkillTick
tag @s remove inCooldown.normal_attack
tag @s remove inCooldown.skill1
tag @s remove inCooldown.skill2
tag @s remove inCooldown.weapon_skill
tag @s remove inCooldown.ultimate
tag @s remove inSkill.normal_attack
tag @s remove inSkill.skill1
tag @s remove inSkill.skill2
tag @s remove inSkill.weapon_skill
tag @s remove inSkill.ultimate
effect clear @s invisibility
tag @s remove riol.cc.002_WaterSpear.skill2.jump
tag @s remove riol.cc.002_WaterSpear.skill1.jump
tag @s remove riol.cc.002_WaterSpear.skill1.jump_
tag @s remove riol.cc.002_WaterSpear.skill1.jump_absorption
attribute @s minecraft:movement_speed modifier remove riol.assets:anywhere_swim
attribute @s minecraft:step_height modifier remove riol.assets:anywhere_swim

# ストレージにアクセス
function #oh_my_dat:please
# 必殺技ポイントを避難
data modify storage riol_api: Calc.A set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point
data modify storage riol_api: Calc.B set from storage riol_api: _Database.WaterSpear.DeathUltimateLost.value
# 自分の武器データを削除
data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData
# 必殺技ポイントを戻す
execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point int 1 run compute default float riol.cc:calc/mul_ab
data remove storage riol_api: Calc

# idを代入して実行
tag @s add riol.cc.death_init
execute store result storage riol_api: Tmp.id int 1 run scoreboard players get @s OhMyDatID
execute as @e[scores={OhMyDatID=1..},tag=!riol.cc.death_init] run function riol.assets:core/init/custom_effects with storage riol_api: Tmp
tag @s remove riol.cc.death_init

# 復活後に一定数揺らぎを付与。
# 揺らぎを自分に付与
data modify storage riol_api: CustomEffects.Argument.value set value 3i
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

# ないない
data remove storage riol_api: Tmp