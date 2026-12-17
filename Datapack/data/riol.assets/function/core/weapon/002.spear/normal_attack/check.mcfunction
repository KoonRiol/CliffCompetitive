#> riol.assets:core/weapon/002.spear/normal_attack/check
#
#   ターゲットを設定
#
# @within function riol.assets:core/weapon/002.spear/normal_attack/loop

# 攻撃判定を追加
    execute store success score $Hit Temporary positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0,type=!#riol.cc:non_living,tag=!riol.cc.attacker,tag=!riol.cc.protect,tag=!riol.cc.attacked] \
    positioned ~-0.5 ~-0.5 ~-0.5 if entity @s[dx=0] run \
    tag @s add riol.cc.target
    execute if score $Hit Temporary matches 1 run return run scoreboard players reset $Hit Temporary