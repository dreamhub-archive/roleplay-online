//Role Play Online Created By <Dragonslayer4000> On <11/18/04>.

world
	hub = "Dragonslayer4000.RolePlayOnline"
	name="Role Play Online"
	view = 6
	tick_lag = 2
	loop_checks = 0
	New()
		status="<font color=red>Role Play Online<font color = red> Open Alpha Server"
mob
	Stat()
		statpanel("World")
		for(var/mob/M in world)
			stat(M)
			stat("Key","[M.key]")
			stat("Status", "[M.afkness]")
			stat("--------------------")
			stat("")
		stat("")
		stat("Server Lag","[world.cpu]")
mob
	verb
		AFK()
			set category = "Commands"
			set desc = "Show that you are Away From you Keyboard"
			if(usr.doing==0)
				if(usr.AFK == 0)
					usr.AFK = 1
					usr.doing = 1
					usr.afkness = "{AFK}"
					world << "<font color=red><B>[usr]</b> Is <B>A</B>way <B>F</B>rom <B>K</B>eyboard"
					sleep(5)
					usr.doing = 0
				else
					if(usr.AFK == 1)
						usr.AFK = 0
						usr.doing = 1
						usr.afkness = "{Online}"
						world << "<font color=red><B>[usr]</b> is Back"
						sleep(5)
						usr.doing = 0
mob
	var
		AFK = 0
		afkness = "{Online}"
		doing = 0
mob
	verb
		Say(T as text)
			set category = "Commands"
			set desc = "Say something to everyone on the server"
			if(usr.doing==0)
				if(T == "")
					src.name = src.name
				else
					world << "<font color=blue><B>[usr.name]</B>, Says:  [html_encode(T)]"
					usr.doing = 1
					sleep(5)
					usr.doing = 0
			else
				usr.name = usr.name