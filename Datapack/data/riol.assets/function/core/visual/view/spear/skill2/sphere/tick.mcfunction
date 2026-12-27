function riol.cc:core/owner_check/_ with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].SummonEntityData
scoreboard players add @s SkillTick 1
execute if score @s SkillTick matches 10.. positioned ~ ~0.1 ~ run function riol.assets:core/visual/view/spear/skill2/sphere/tick/_
execute if score @s SkillTick matches ..10 run function riol.assets:core/visual/view/spear/skill2/sphere/_

tag @a[tag=riol.cc.owner] remove riol.cc.owner