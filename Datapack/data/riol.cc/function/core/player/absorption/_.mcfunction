#> riol.cc:core/player/absorption/_
#
# 実行者のエンティティに衝撃吸収を与えます。
#
# 実行者はAbsorptionAmountを持つEntityである必要があります。
# @input storage riol_api:
#   AbsorptionAPI.Argument.Amount: float
#       与える衝撃吸収を入力
# @api

### 実行者のエンティティに衝撃吸収を与えます
function #oh_my_dat:please
data modify storage riol_api: Calc.A set value 0.0f
data modify storage riol_api: Calc.A set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Cache.NBT.AbsorptionAmount
data modify storage riol_api: Calc.B set from storage riol_api: AbsorptionAPI.Argument.Amount
data modify storage riol_api: Calc.A set compute default float riol.cc:calc/add_ab
data modify storage riol_api: Calc.A set compute default float {type:"minecraft:max",inputs:[{type:"minecraft:storage",storage:"riol_api:",path:"Calc.A"},{type:"minecraft:constant",value:0}]}
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Cache.NBT.AbsorptionAmount set from storage riol_api: Calc.A
data modify storage riol_api: Calc.B set value 1024.0f
data modify storage riol_api: Calc.Absorption set compute default float riol.cc:calc/remove_ab

function riol.cc:core/player/absorption/set_absorption with storage riol_api: Calc
schedule function riol.cc:core/player/absorption/return 2t replace

data remove storage riol_api: Calc
tag @s add riol.cc.absorption