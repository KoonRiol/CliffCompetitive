#> riol.assets:core/weapon/001.bow/animation/weapon_skill/return/cursor
#
#   武器の表示を戻す
#
# @within
#   function riol.assets:core/weapon/001.bow/tick

item modify entity @s player.cursor {type:"minecraft:set_components",components:{item_model:"riol.cc:001.wind_bow/weapon/idle",custom_model_data:{floats:[20]},attack_animation:{type:"whack"}}}