#> riol.assets:core/weapon/001.bow/skill/1/right_click/tick/loop/check
#
#
#
# @within 
#   function riol.assets:core/weapon/001.bow/skill/1/right_click/tick/loop/_
    tag @s add riol.cc.kill_entity
    tag @s remove riol.cc.return
    tp @s ^ ^ ^