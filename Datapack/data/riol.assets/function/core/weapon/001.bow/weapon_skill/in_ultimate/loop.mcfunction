#> riol.assets:core/weapon/001.bow/weapon_skill/in_ultimate/loop
#
# 再帰でtargetを設定します。
#
# @within 
#   function riol.assets:core/weapon/001.bow/weapon_skill/in_ultimate/shoot
#   function riol.assets:core/weapon/001.bow/weapon_skill/in_ultimate/loop

    # 攻撃判定を追加+ダメージ+デバフ
    execute if function riol.assets:core/weapon/001.bow/weapon_skill/in_ultimate/check as @e[type=!#riol.cc:non_living,tag=riol.cc.target,tag=!riol.cc.attacked] run function riol.assets:core/weapon/001.bow/weapon_skill/in_ultimate/hit

    execute if score $Distance Temporary matches 10.. run particle minecraft:dust_color_transition{scale:1.5,from_color:[0,1,0],to_color:[1,1,1]} ^ ^ ^ 0 0 0 1 1 force
    execute if score $Distance Temporary matches 10.. run scoreboard players set $Distance Temporary 0
    scoreboard players add $Distance Temporary 1

    # ロードされていなかったら終了
    execute unless loaded ^ ^ ^ run return run particle minecraft:dust_color_transition{scale:1.5,from_color:[0,1,0],to_color:[1,1,1]} ^ ^ ^ 0 0 0 1 1 force
    # ロードされていて、当たり判定にぶつかっていたら終了(ロードされていない場合判定ができないため。)
    execute if loaded ^ ^ ^ if function better_collision:api/ run return run particle minecraft:dust_color_transition{scale:1.5,from_color:[0,1,0],to_color:[1,1,1]} ^ ^ ^ 0 0 0 1 1 force
    # 最大射程を超えていたら終了
    execute positioned ^ ^ ^0.1 unless entity @s[distance=..100] run return run particle minecraft:dust_color_transition{scale:1.5,from_color:[0,1,0],to_color:[1,1,1]} ^ ^ ^ 0 0 0 1 1 force

    # まだいけるならもういっちょ
    execute positioned ^ ^ ^0.1 run function riol.assets:core/weapon/001.bow/weapon_skill/in_ultimate/loop