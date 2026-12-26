scoreboard objectives add Debug.Damage dummy
summon husk ~ ~ ~ {Tags:["debug.dummy","riol.cc.init"],NoAI:true,PersistenceRequired:1b}
attribute @e[type=husk,tag=riol.cc.init,limit=1] armor modifier add debug:armor 18 add_value
attribute @e[type=husk,tag=riol.cc.init,limit=1] armor_toughness modifier add debug:armor_toughness 8 add_value
attribute @e[type=husk,tag=riol.cc.init,limit=1] max_health modifier add debug:max_health 1024 add_value
effect give @e[type=husk,tag=riol.cc.init,limit=1] instant_damage 1 25 true
summon text_display ~ ~ ~ {Tags:["debug.dummy_health","riol.cc.init_text"],text:["",{text:"0000",font:"damage/whirlwind"}],transformation:{translation:[0,0.5,0],left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],scale:[3,3,3]},billboard:"center"}
ride @e[type=text_display,tag=riol.cc.init_text,limit=1] mount @e[type=husk,tag=riol.cc.init,limit=1]
tag @e[type=husk,tag=riol.cc.init] remove riol.cc.init
tag @e[type=text_display,tag=riol.cc.init_text] remove riol.cc.init_text