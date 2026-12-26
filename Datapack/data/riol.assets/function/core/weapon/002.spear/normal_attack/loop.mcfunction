#> riol.assets:core/weapon/002.spear/normal_attack/loop
#
# 再帰でtargetを設定します。
#
# @within 
#   function riol.assets:core/weapon/002.spear/normal_attack/_
#   function riol.assets:core/weapon/002.spear/normal_attack/loop

    # 攻撃判定を追加+ダメージ
    execute if function riol.assets:core/weapon/002.spear/normal_attack/check as @e[type=!#riol.cc:non_living,tag=riol.cc.target,tag=!riol.cc.attacked] at @s run function riol.assets:core/weapon/002.spear/normal_attack/hit

    execute if score $Distance Temporary matches 40 run function riol.assets:core/visual/view/spear/normal_attack/_
    execute if score $Distance Temporary matches 35 run function riol.assets:core/visual/view/spear/normal_attack/_
    execute if score $Distance Temporary matches 30 run function riol.assets:core/visual/view/spear/normal_attack/_
    execute if score $Distance Temporary matches 25 run function riol.assets:core/visual/view/spear/normal_attack/_
    execute if score $Distance Temporary matches 20 run function riol.assets:core/visual/view/spear/normal_attack/_
    execute if score $Distance Temporary matches 15 run function riol.assets:core/visual/view/spear/normal_attack/_
    execute if score $Distance Temporary matches 10 run function riol.assets:core/visual/view/spear/normal_attack/_
    execute if score $Distance Temporary matches 5 run function riol.assets:core/visual/view/spear/normal_attack/_
    # 最大射程を超えていたら終了
    execute if score $Distance Temporary matches 0 positioned ^ ^ ^0.2 run return run function riol.assets:core/visual/view/spear/normal_attack/_
    # ロードされていなかったら終了
    execute unless loaded ^ ^ ^ run return run function riol.assets:core/visual/view/spear/normal_attack/_
    # ロードされていて、当たり判定にぶつかっていたら終了(ロードされていない場合判定ができないため。)
    execute if loaded ^ ^ ^ if function better_collision:api/ run return run function riol.assets:core/visual/view/spear/normal_attack/_
    # スコアを引く
    scoreboard players remove $Distance Temporary 1
    # まだいけるならもういっちょ
    execute if score $Distance Temporary matches 0.. positioned ^ ^ ^0.2 run function riol.assets:core/weapon/002.spear/normal_attack/loop