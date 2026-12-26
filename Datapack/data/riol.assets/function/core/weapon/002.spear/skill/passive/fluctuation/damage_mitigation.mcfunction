#> riol.assets:core/weapon/002.spear/skill/passive/fluctuation/damage_mitigation
#
#
#
# @within function riol.assets:api/taken_damage_effects/all/no_attacker/damage_mitigation

### 揺らぎの層数に応じて被ダメージ軽減バフを獲得します。
data modify storage riol_api: Calc.A set value 5f
data modify storage riol_api: Calc.B set compute default integer {type:"minecraft:min",inputs:[{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:\"fluctuation\"}].value"},{type:"minecraft:score",score:"_Database",target:{type:"minecraft:fixed",name:"$WaterSpear.fluctuation.maxstack"}}]}
data modify storage riol_api: Calc.B set compute default float riol.cc:calc/mul_ab
data modify storage riol_api: Calc.A set from storage riol_api: Calc.OutputMul
data modify storage riol_api: Calc.OutputMul set compute default float riol.cc:calc/add_ab