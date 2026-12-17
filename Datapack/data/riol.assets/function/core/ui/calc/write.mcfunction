#> riol.assets:core/ui/calc/write
#
#
#
#

### UIに表示

$data modify storage riol_api: ui.normal_attack[0].text set value "\u$(normal_attack)"
$data modify storage riol_api: ui.weapon_skill[0].text set value "\u$(weapon_skill)"
$data modify storage riol_api: ui.ultimate[0].text set value "\u$(ultimate)"
$data modify storage riol_api: ui.skill1[0].text set value "\u$(skill1)"
$data modify storage riol_api: ui.skill2[0].text set value "\u$(skill2)"
$execute if entity @s[tag=inSkill.normal_attack] run data modify storage riol_api: ui.normal_attack[1][1].text set value "\u$(normal_attack_style)"
$execute if entity @s[tag=inSkill.weapon_skill] run data modify storage riol_api: ui.weapon_skill[1][1].text set value "\u$(weapon_skill_style)"
$execute if entity @s[tag=inSkill.ultimate] run data modify storage riol_api: ui.ultimate[1][2].text set value "\u$(ultimate_style)"
$execute if entity @s[tag=inCooldown.ultimate] run data modify storage riol_api: ui.ultimate[1][2].text set value "\u$(ultimate_style)"
$execute if entity @s[tag=inSkill.skill1] run data modify storage riol_api: ui.skill1[1][1].text set value "\u$(skill1_style)"
$execute if entity @s[tag=inSkill.skill2] run data modify storage riol_api: ui.skill2[1][1].text set value "\u$(skill2_style)"