#> riol.assets:core/visual/view/bow/skill2/teleport
#
#
#
# @within function riol.assets:core/weapon/001.bow/skill/2/left_click/loop/tp

# パーティクル
execute positioned ~ ~1 ~ run particle minecraft:dust_color_transition{scale:2,from_color:[1,0,1],to_color:[0,0,0]} ~ ~ ~ 0 0 0 0 1 force
execute positioned ~ ~1 ~ run particle end_rod ~ ~ ~ 0 0 0 0 1 force