#> riol.assets:core/weapon/001.bow/skill/2/left_click/loop/tp
#
#
#
# @within 
#   function riol.assets:core/weapon/001.bow/skill/2/left_click/teleport
#   function riol.assets:core/weapon/001.bow/skill/2/left_click/loop/tp

### 最後に戻ってくる

    # キラキラ
    function riol.assets:core/visual/view/bow/skill2/teleport

    # TP位置に行ったらやめる
    execute if entity @e[type=marker,tag=riol.cc.teleport_point,limit=1,distance=..1] run \
    return 0
    # またはなんか変なこと起きた時のために130m超えたらやめる
    scoreboard players add $riol.cc.return_block Temporary 1

    # 再帰
    execute unless score $riol.cc.return_block Temporary matches 130.. positioned ^ ^ ^1 run function riol.assets:core/weapon/001.bow/skill/2/left_click/loop/tp