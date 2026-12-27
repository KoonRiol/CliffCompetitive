#> riol.assets:core/weapon/002.spear/skill/passive/in_ultimate/hit_skill
#
#   パッシブスキル(スキルヒット時)
#
#

function #oh_my_dat:please
data modify storage riol_api: Calc.A set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point
data modify storage riol_api: Calc.B set value 12i
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point set compute default integer {"type":"minecraft:min",inputs:[{"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"riol_api:","path":"Calc.A"},{"type":"minecraft:storage","storage":"riol_api:","path":"Calc.B"}]},{type:"minecraft:div",left:{type:"minecraft:score",target:{type:"minecraft:fixed",name:"$WaterSpear.useUltimatePoint"},score:"_Database"},right:{type:"minecraft:constant",value:2}}]}
data remove storage riol_api: Calc

execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}] run return run function riol.assets:core/weapon/002.spear/skill/passive/fluctuation/update
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}] run return run function riol.assets:core/weapon/002.spear/skill/passive/fluctuation/add