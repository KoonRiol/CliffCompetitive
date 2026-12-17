#> riol.assets:core/weapon/002.spear/claim
#
# 鮫蒼を取得します。
#
# @within function riol.assets:core/*

function riol.assets:core/init/_
tag @s add riol.cc.weapon.spear
attribute @s armor modifier add riol_cc:armor 20 add_value
attribute @s armor_toughness modifier add riol_cc:armor_toughness 8 add_value
clear @s *[minecraft:custom_data~{riol_cc:{item:{_:cc}}}]