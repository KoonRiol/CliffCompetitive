#> riol.assets:core/weapon/002.spear/skill/1/add_ultimate
#
#
# @within
#   function riol.assets:core/weapon/002.spear/skill/1/duration

### スキル1の持続必殺チャージ
    
    data modify storage riol_api: Calc.A set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point
    data modify storage riol_api: Calc.B set value 1i
    execute if entity @s[tag=!inSkill.ultimate] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point set compute default integer {"type":"minecraft:min",inputs:[{"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"riol_api:","path":"Calc.A"},{"type":"minecraft:storage","storage":"riol_api:","path":"Calc.B"}]},{type:"minecraft:score",target:{type:"minecraft:fixed",name:"$WaterSpear.useUltimatePoint"},score:"_Database"}]}
    execute if entity @s[tag=inSkill.ultimate] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point set compute default integer {"type":"minecraft:min",inputs:[{"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"riol_api:","path":"Calc.A"},{"type":"minecraft:storage","storage":"riol_api:","path":"Calc.B"}]},{type:"minecraft:div",left:{type:"minecraft:score",target:{type:"minecraft:fixed",name:"$WaterSpear.useUltimatePoint"},score:"_Database"},right:{type:"minecraft:constant",value:2}}]}
    data remove storage riol_api: Calc
    