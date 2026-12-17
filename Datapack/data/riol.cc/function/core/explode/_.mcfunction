#> riol.cc:core/explode/_
#
# 爆発のノックバックを計算し、適用します。
#
# @input storage riol_api:
#   Calc.pos: List
#       起点座標をListで入力
#   Calc.range: float
#       爆発半径をfloatで入力。
#   Calc.power: float
#       爆発強度をfloatで入力。

data modify storage riol_api: Calc.target set from entity @s Pos
data modify storage riol_api: Calc.A set compute default float riol.cc:calc/length
data modify storage pl_impulse: in.velocity set compute default float riol.cc:explode_api/_

execute unless data storage pl_impulse: in{velocity:0.0f} at @e[tag=riol.cc.explode] facing entity @s feet run function pl_impulse:motion

data remove storage pl_impulse: in.velocity
data remove storage riol_api: Calc.target
data remove storage riol_api: Calc.A