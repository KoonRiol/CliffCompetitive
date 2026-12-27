#> riol.assets:core/weapon/001.bow/init
#
#   死亡時の初期化処理を行います
#

# ストレージにアクセス
function #oh_my_dat:please
# 必殺技ポイントを避難
data modify storage riol_api: Calc.A set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point
data modify storage riol_api: Calc.B set from storage riol_api: _Database.WindBow.DeathUltimateLost.value
# 自分の武器データを削除
data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData
# 必殺技ポイントを戻す
execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point int 1 run compute default float riol.cc:calc/mul_ab
execute if entity @s[tag=inSkill.ultimate] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point set value 0i
data remove storage riol_api: Calc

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
tag @s remove riol.cc.trigger.press_right_click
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


# idを代入して実行
tag @s add riol.cc.death_init
execute store result storage riol_api: Tmp.id int 1 run scoreboard players get @s OhMyDatID
execute as @e[scores={OhMyDatID=1..},tag=!riol.cc.death_init] run function riol.assets:core/init/custom_effects with storage riol_api: Tmp
tag @s remove riol.cc.death_init

# ないない
data remove storage riol_api: Tmp