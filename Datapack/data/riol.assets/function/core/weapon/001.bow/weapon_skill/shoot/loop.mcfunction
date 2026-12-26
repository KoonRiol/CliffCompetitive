#> riol.assets:core/weapon/001.bow/weapon_skill/shoot/loop
#
# 再帰でtargetを設定します。
#
# @within 
#   function riol.assets:core/weapon/001.bow/weapon_skill/shoot/_
#   function riol.assets:core/weapon/001.bow/weapon_skill/shoot/loop

    # デバフとダメージ(if functionで攻撃判定)
    execute if function riol.assets:core/weapon/001.bow/weapon_skill/shoot/check as @e[type=!#riol.cc:non_living,tag=riol.cc.target,tag=!riol.cc.attacked] run function riol.assets:core/weapon/001.bow/weapon_skill/shoot/hit

    execute if score $Distance Temporary matches 10.. run function riol.assets:core/visual/view/bow/weapon_skill/shoot/trajectory/_
    execute if score $Distance Temporary matches 10.. run scoreboard players set $Distance Temporary 0
    scoreboard players add $Distance Temporary 1

    # ロードされていなかったら終了
    execute unless loaded ^ ^ ^ run return run function riol.assets:core/visual/view/bow/weapon_skill/shoot/trajectory/_
    # ロードされていて、当たり判定にぶつかっていたら終了(ロードされていない場合判定ができないため。)
    execute if loaded ^ ^ ^ if function better_collision:api/ run return run function riol.assets:core/visual/view/bow/weapon_skill/shoot/trajectory/_
    # 最大射程を超えていたら終了
    execute positioned ^ ^ ^0.1 unless entity @s[distance=..100] run return run function riol.assets:core/visual/view/bow/weapon_skill/shoot/trajectory/_

    # まだいけるならもういっちょ
    execute positioned ^ ^ ^0.1 run function riol.assets:core/weapon/001.bow/weapon_skill/shoot/loop