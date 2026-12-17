#> riol.assets:core/ui/weapon/spear/_
#
#
#
# @within function riol.assets:core/ui/_

### UIに表示

data modify storage riol_api: ui._ append value {"font":"default","translate":"space.-169"}

data modify storage riol_api: ui.normal_attack set value [{"text":"\u1000","font":"ui/water_spear/normal_attack",shadow_color:0}]
data modify storage riol_api: ui.weapon_skill set value [{"text":"\u1000","font":"ui/water_spear/weapon_skill",shadow_color:0}]
data modify storage riol_api: ui.ultimate set value [{"text":"\u1000","font":"ui/water_spear/ultimate",shadow_color:0}]
data modify storage riol_api: ui.skill1 set value [{"text":"\u1000","font":"ui/water_spear/skill1",shadow_color:0}]
data modify storage riol_api: ui.skill2 set value [{"text":"\u1000","font":"ui/water_spear/skill2",shadow_color:0}]

data modify storage riol_api: Tmp.ui.normal_attack set value 1000i
data modify storage riol_api: Tmp.ui.weapon_skill set value 1000i
data modify storage riol_api: Tmp.ui.skill1 set value 1000i
data modify storage riol_api: Tmp.ui.skill2 set value 1000i
data modify storage riol_api: Tmp.ui.ultimate set value 1000i
data modify storage riol_api: Tmp.ui.normal_attack_style set value 4001i
data modify storage riol_api: Tmp.ui.weapon_skill_style set value 4001i
data modify storage riol_api: Tmp.ui.skill1_style set value 4001i
data modify storage riol_api: Tmp.ui.skill2_style set value 4001i
data modify storage riol_api: Tmp.ui.ultimate_style set value 4001i

execute if entity @s[tag=inSkill.normal_attack] run data modify storage riol_api: ui.normal_attack append value [{"font":"default","translate":"space.-51"},{"text":"\u4001","font":"ui/water_spear/normal_attack",shadow_color:0}]
execute if entity @s[tag=inSkill.weapon_skill] run data modify storage riol_api: ui.weapon_skill append value [{"font":"default","translate":"space.-51"},{"text":"\u4001","font":"ui/water_spear/weapon_skill",shadow_color:0}]
execute if entity @s[tag=inSkill.ultimate] run data modify storage riol_api: ui.ultimate append value [{"font":"default","translate":"space.-100"},{"font":"default","translate":"space.-1/5"},{"text":"\u4001","font":"ui/water_spear/ultimate",shadow_color:0}]
execute if entity @s[tag=!inSkill.ultimate,tag=inCooldown.ultimate] run data modify storage riol_api: ui.ultimate append value [{"font":"default","translate":"space.-100"},{"font":"default","translate":"space.-1/5"},{"text":"\u4001","font":"ui/water_spear/ultimate",shadow_color:0}]
execute if entity @s[tag=inSkill.skill1] run data modify storage riol_api: ui.skill1 append value [{"font":"default","translate":"space.-51"},{"text":"\u4001","font":"ui/water_spear/skill1",shadow_color:0}]
execute if entity @s[tag=inSkill.skill2] run data modify storage riol_api: ui.skill2 append value [{"font":"default","translate":"space.-51"},{"text":"\u4001","font":"ui/water_spear/skill2",shadow_color:0}]

data modify storage riol_api: ui.normal_attack append value {"font":"default","translate":"space.-18"}
data modify storage riol_api: ui.weapon_skill append value {"font":"default","translate":"space.95"}
data modify storage riol_api: ui.ultimate append value {"font":"default","translate":"space.-19"}
data modify storage riol_api: ui.skill1 append value {"font":"default","translate":"space.-19"}

execute if entity @s[tag=inCooldown.normal_attack] store result score $Normal_CD Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.NormalAttackData.CD
execute if entity @s[tag=inSkill.normal_attack] store result score $Normal_Duration Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.NormalAttackData.Duration
execute if entity @s[tag=inCooldown.weapon_skill] store result score $WeaponSkill_CD Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.CD
execute if entity @s[tag=inSkill.weapon_skill] store result score $WeaponSkill_Duration Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Duration
execute if entity @s[tag=inCooldown.skill1] store result score $Skill1_CD Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.CD
execute if entity @s[tag=inSkill.skill1] store result score $Skill1_Duration Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.Duration
execute if entity @s[tag=inCooldown.skill2] store result score $Skill2_CD Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill2Data.CD
execute if entity @s[tag=inSkill.skill2] store result score $Skill2_Duration Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill2Data.Duration
execute if entity @s[tag=inCooldown.ultimate] store result score $Ultimate_CD Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.CD
execute if entity @s[tag=inSkill.ultimate] store result score $Ultimate_Duration Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Duration
execute unless entity @s[tag=inSkill.ultimate] run scoreboard players set $Ultimate_Point Temporary 0
execute unless entity @s[tag=inSkill.ultimate] store result score $Ultimate_Point Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point
scoreboard players operation $Ultimate_MaxPoint Temporary = $WaterSpear.useUltimatePoint _Database

function riol.assets:core/ui/calc/normal_attack/_
function riol.assets:core/ui/calc/weapon_skill/_
function riol.assets:core/ui/calc/skill1/_
function riol.assets:core/ui/calc/skill2/_
function riol.assets:core/ui/calc/ultimate/_

function riol.assets:core/ui/calc/write with storage riol_api: Tmp.ui
#tellraw @a [{nbt:"ui",storage:"riol_api:"}]

scoreboard players reset $Normal_CD Temporary
scoreboard players reset $Normal_Duration Temporary
scoreboard players reset $WeaponSkill_CD Temporary
scoreboard players reset $WeaponSkill_Duration Temporary
scoreboard players reset $Skill1_CD Temporary
scoreboard players reset $Skill1_Duration Temporary
scoreboard players reset $Skill2_CD Temporary
scoreboard players reset $Skill2_Duration Temporary
scoreboard players reset $Ultimate_CD Temporary
scoreboard players reset $Ultimate_Duration Temporary
scoreboard players reset $Ultimate_Point Temporary
scoreboard players reset $Ultimate_MaxPoint Temporary
data remove storage riol_api: Tmp