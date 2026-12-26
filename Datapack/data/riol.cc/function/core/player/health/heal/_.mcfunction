#> riol.cc:core/player/health/heal/_
#
# 実行者のエンティティを回復します
#
# 実行者はHealthを持つEntityである必要があります。
# @input storage riol_api:
#   HealAPI.Argument.Amount: float
#       与える回復量を入力
# @api

### 実行者のエンティティを回復します
function #oh_my_dat:please
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"waterDebuff"}] run return fail
data modify storage riol_api: Calc.A set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Cache.NBT.Health
data modify storage riol_api: Calc.B set from storage riol_api: HealAPI.Argument.Amount
data modify storage riol_api: Calc.A set compute default float riol.cc:calc/add_ab
data modify storage riol_api: Calc.A set compute default float {type:"minecraft:min",inputs:[{type:"minecraft:storage",storage:"riol_api:",path:"Calc.A"},{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].Cache.Attribute.max_health"}]}
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Cache.NBT.Health set from storage riol_api: Calc.A
data modify storage riol_api: Calc.B set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Cache.Attribute.max_health
data modify storage riol_api: Calc.Health set compute default float riol.cc:calc/remove_ab
data modify storage riol_api: Calc.Health set compute default float {type:"minecraft:min",inputs:[{type:"minecraft:storage",storage:"riol_api:",path:"Calc.Health"},{type:"minecraft:constant",value:0}]}

function riol.cc:core/player/health/heal/set_health with storage riol_api: Calc
schedule function riol.cc:core/return/heal 2t replace

data remove storage riol_api: Calc
tag @s add riol.cc.heal