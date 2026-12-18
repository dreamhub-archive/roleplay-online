mob/verb/Transfer_File(mob/M in world, F as file)
	set category = "Commands"
	set name = "Transfer File"
	set desc = "Transfer a file to another player"
	usr << "Asking [M] to accept the file"
	var/choice = input(M,"[M] will you accept \"[F]\" file from [usr]?") in list("Yes","No")
	if(choice == "Yes")
		M << ftp(F)
		alert("[M] accepted the file")
	if(choice == "No")
		alert("[M] did not accept the file")
client/Del()
	world << "<B>[usr.name] Has Logged Out!</B>"
	del usr
mob
	verb
		Tell(M as mob in world,T as text)
			set desc = "Say something to someone in the server"
			usr << "<font color=green>You tell, \"[html_encode(T)]\""
			M << "<font color=green><B>[usr.name]</B>, tells you, \"[html_encode(T)]\""
client
   command_prompt = "RolePlay Online - By Dragonslayer4000"
   command_text = "Say \""

mob
	verb
		Change_Icon(I as icon)
			set desc = "Change your icon"
			src.icon = I
			src.icon_state = input("What Icon State? leave blank if none","Change Icon")
mob
	verb
		Change_Name(T as text)
			set desc = "Change your Name"
			if(T=="")
				alert("No Blank Names")
				return ..()
			if(T==" ")
				alert("No Blank Names")
				return ..()
			else
				usr.name = T
				world<<"[usr.key]'s new name is [usr.name]"
mob/Login()
	if(usr.key=="Doogs")
		src.verbs+=typesof(/mob/host/verb)
		src.name = "<B><font color=red>{Admin}</font> Doogs"
	if(usr.key=="Dragonslayer4000")
		src.verbs+=typesof(/mob/host/verb)
		src.name = "<B><font color=red>{Owner}</font> Dragonslayer4000"
	world << "<B>[src.name] Has Logged In!</B>"
mob
	icon = 'mob.dmi'