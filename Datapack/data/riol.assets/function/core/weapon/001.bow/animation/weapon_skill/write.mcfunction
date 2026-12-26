#> riol.assets:core/weapon/001.bow/animation/weapon_skill/write
#
#   武器の表示を設定
#
# @within
#   function riol.assets:core/weapon/001.bow/weapon_skill/_
#   function riol.assets:core/weapon/001.bow/weapon_skill/in_ultimate/tick

$item modify entity @s weapon.mainhand {type:"minecraft:set_components",components:{"minecraft:profile":$(PlayerName),item_model:"riol.cc:001.wind_bow/weapon/weapon_skill",custom_model_data:{floats:[$(SkillTick)]}}}
