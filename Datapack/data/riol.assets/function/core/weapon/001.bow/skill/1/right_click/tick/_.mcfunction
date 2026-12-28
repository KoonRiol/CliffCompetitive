#> riol.assets:core/weapon/001.bow/skill/1/right_click/tick/_
#
#
#
# @within function riol.assets:trigger/tick/_

### 移動処理

    # タグ付与
    tag @s add riol.cc.attacker
    function riol.cc:core/owner_check/_ with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].ProjectileData

    # 見た目
    function riol.assets:core/visual/view/bow/skill1/tick

    # スコア加算
    scoreboard players add @s SkillTick 1

    # 移動
    scoreboard players set $Distance Temporary 16
    function riol.assets:core/weapon/001.bow/skill/1/right_click/tick/loop/_
    scoreboard players reset $Distance Temporary

    # 移動終了だったら爆発を発火
    execute if score @s SkillTick matches 60.. run return run function riol.assets:core/weapon/001.bow/skill/1/right_click/explode
    execute if entity @s[tag=riol.cc.kill_entity] run return run function riol.assets:core/weapon/001.bow/skill/1/right_click/explode

    # タグけし
    tag @s remove riol.cc.attacker
    tag @a[tag=riol.cc.owner] remove riol.cc.owner