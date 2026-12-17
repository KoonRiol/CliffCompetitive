#> riol.assets:core/weapon/001.bow/skill/passive/hit
#
#   パッシブスキル(ヒット時)
#
#

data modify storage riol_api: Calc.A set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point
data modify storage riol_api: Calc.B set value 12i
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point set compute default integer {"type":"minecraft:min",inputs:[{"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"riol_api:","path":"Calc.A"},{"type":"minecraft:storage","storage":"riol_api:","path":"Calc.B"}]},{type:"minecraft:score",target:{type:"minecraft:fixed",name:"$WindBow.useUltimatePoint"},score:"_Database"}]}
data remove storage riol_api: Calc