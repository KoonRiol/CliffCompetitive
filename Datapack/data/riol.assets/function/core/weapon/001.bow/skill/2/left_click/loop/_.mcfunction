#> riol.assets:core/weapon/001.bow/skill/2/left_click/loop/_
#
#
#
# @within 
#   function riol.assets:core/weapon/001.bow/skill/2/left_click/_
#   function riol.assets:core/weapon/001.bow/skill/2/left_click/is_sneak
#   function riol.assets:core/weapon/001.bow/skill/2/left_click/loop/_

### TPを移動量で加算(0.1単位)

    # 接触判定
    execute positioned ~-0.25 ~-0.25 ~-0.25 as @e[dx=0,type=!#riol.cc:non_living,tag=!riol.cc.owner,tag=!riol.cc.protect] \
    positioned ~-0.5 ~-0.5 ~-0.5 if entity @s[dx=0] run \
    tag @a[tag=riol.cc.owner] add riol.cc.return
    execute if entity @s[tag=riol.cc.return] positioned ^ ^ ^-0.1 run return run function riol.assets:core/weapon/001.bow/skill/2/left_click/loop/check

    # 残り移動距離が0かつそこのブロックに当たり判定がなくて、さらにその座標がロードされていたらTP
    execute if score $Distance Temporary matches 0 if loaded ^ ^ ^ if block ~ ~ ~ #better_collision:no_collision positioned ^ ^ ^-0.1 run return run function riol.assets:core/weapon/001.bow/skill/2/left_click/loop/check
    # ロードされていなかったら0.1マス下がる。
    execute unless loaded ^ ^ ^ positioned ^ ^ ^-0.1 run return run function riol.assets:core/weapon/001.bow/skill/2/left_click/loop/check
    # ロードされていて、当たり判定にぶつかっていたら0.1マス下がる(ロードされていない場合判定ができないため。)
    execute if loaded ^ ^ ^ unless block ~ ~ ~ #better_collision:no_collision positioned ^ ^ ^-0.1 run return run function riol.assets:core/weapon/001.bow/skill/2/left_click/loop/check
    # スコアを引く
    scoreboard players remove $Distance Temporary 1
    # スコア引いても0以上あるならもういっちょ
    execute if score $Distance Temporary matches 0.. positioned ^ ^ ^0.1 run function riol.assets:core/weapon/001.bow/skill/2/left_click/loop/_