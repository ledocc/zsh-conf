

is_darwin=0
is_linux=0
is_msys=0

case "$(uname -o)" in

    "Darwin")
	is_darwin=1
	echo "I am a darwin ! Fine !!!"
	;;
    "GNU/Linux" | "Linux")
	is_linux=1
	echo "I am a linux user ! Wonderfull !!!"
	;;
    "Msys")
	is_msys=1
	echo "I am a windob slave ! Poor lonesome coder ..."
	;;
esac

export is_darwin
export is_linux
export is_msys
