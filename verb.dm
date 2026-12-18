mob/verb
	Role_Play(T as text)
		world<<"[usr] [T]"
var/list/Banned=new/list()	// This is where the list of
							// banned players is stored.
var/reboot=0	// This is used to allow the
				// reboot command to be stopped.
mob/host/verb
	Ban(mob/m in world)
		set category="Doogs"
		if(m.key=="Doogs")
			alert("You Cant Ban Doogs")
			m<<"<B><BIG>[src] Tryed to Ban you!"
		if(m.key==usr.key)
			alert("You Cant Ban Yourself!")
		else
			if(!m.client||m==usr) return
			world<<"[m] has been banned by [src]."
			var/obj/banned/b=new
			b.name="[m.key]"
			b.num=m.client.address
			b.keyname="[m.key]"
			Banned+=b
			del m
	Boot(var/mob/m in world)
		set category="Doogs"
		if(m.key=="Doogs")
			alert("You Cant Boot Doogs")
			m<<"<B><BIG>[src] Tryed to Boot you!"
		if(m.key==src.key)
			alert("You Cant Boot Yourself!")
		else
			world<<"[m] has been booted by [src]."
			del m
	Reboot(var/a as num)		// This makes a delayed reboot.
		set category="Doogs"
		if(a!=abs(a)) return
		if(reboot==0) reboot(a)
		else reboot=0
	Unban()						// This takes people off of
								// the ban list.
		set category="Doogs"
		var/L[]
		L=Banned
		var/obj/a=input("Who will you unban?","Unban")in L+"Cancel"
		if(isnull(a)||a=="Cancel") return 0
		L.Remove(a)
obj/banned
	var/keyname
	var/num
var
	host
mob/Login()
	..()
	for(var/obj/banned/a in Banned)	// This checks through the
									// banned player list to find
									// if the user is banned or not
		if(a.keyname==key||a.num==client.address)
			src<<"<center><B><font face=Tahoma><BIG><BIG>You have been banned from this game!"
			del src
			return
	client.CheckHost()	// This runs the proc that sees if the user
						// is the game host.
client/proc/CheckHost()
	if(address==null||address==world.address)
		for(var/X in typesof(/mob/host/verb)) verbs+=X
		usr.admin = 1
proc/reboot(var/a=30)
	reboot=1
	world<<"<font color=#512323><font size=3><b>Server is rebooting in [a] seconds."
	for(var/X=1,X<a,X++)
		if(reboot==0)
			world<<"<font color=#512323><font size=3><b>Server reboot halted."
			return
		sleep(10)
	world<<"<font color=#512323><font size=3><b>Server is now rebooting."
	world.Reboot()
mob/var
	admin = 0
