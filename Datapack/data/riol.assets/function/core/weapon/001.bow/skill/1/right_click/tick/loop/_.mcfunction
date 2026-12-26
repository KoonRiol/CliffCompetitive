#> riol.assets:core/weapon/001.bow/skill/1/right_click/tick/loop/_
#
#
#
# @within 
#   function riol.assets:core/weapon/001.bow/skill/1/right_click/tick/_
#   function riol.assets:core/weapon/001.bow/skill/1/right_click/tick/loop/_

### TPを移動量で加算(0.1単位)

    # 接触判定
    execute as @e[dx=0,type=!#riol.cc:non_living,tag=!riol.cc.attacker,tag=!riol.cc.protect,tag=!riol.cc.owner] positioned ~-0.25 ~-0.25 ~-0.25 \
    positioned ~-0.5 ~-0.5 ~-0.5 if entity @s[dx=0] as @e[type=item_display,tag=riol.cc.attacker] run \
    tag @s add riol.cc.return
    execute if entity @s[tag=riol.cc.return] run function riol.assets:core/weapon/001.bow/skill/1/right_click/tick/loop/check

    # 残り移動距離が0かつそこのブロックに当たり判定がなくて、さらにその座標がロードされていたらTP
    execute if score $Distance Temporary matches 0 if loaded ^ ^ ^ unless function better_collision:api/ run tp @s ^ ^ ^
    # ロードされていなかったら0.1マス下がる。
    execute unless loaded ^ ^ ^ positioned ^ ^ ^-0.1 run return run function riol.assets:core/weapon/001.bow/skill/1/right_click/tick/loop/check
    # ロードされていて、当たり判定にぶつかっていたら0.1マス下がる(ロードされていない場合判定ができないため。)
    execute if loaded ^ ^ ^ if function better_collision:api/ positioned ^ ^ ^-0.1 run return run function riol.assets:core/weapon/001.bow/skill/1/right_click/tick/loop/check
    # スコアを引く
    scoreboard players remove $Distance Temporary 1
    # スコア引いても0以上あるならもういっちょ
    execute if score $Distance Temporary matches 0.. positioned ^ ^ ^0.1 run function riol.assets:core/weapon/001.bow/skill/1/right_click/tick/loop/_