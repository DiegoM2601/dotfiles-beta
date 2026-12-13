alias nts='cd ~/myhome/vaults/notas-programacion'
alias ls='eza -lah --icons=auto --group-directories-first --header --git'
alias apagar='sudo shutdown -h now'

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

alias psg='ps aux | grep -i'
alias kvm-res='xrandr --output Virtual-1 --auto'

ssh-gen() {
  local nombre comentario
  read -r -p "Nombre de la clave: " nombre
  read -r -p "Comentario (correo): " comentario

  if [[ -z "$nombre" ]]; then
    echo "El nombre no puede estar vacío." >&2
    return 1
  fi

  ssh-keygen -t ed25519 -C "$comentario" -f "$HOME/.ssh/$nombre"
}

# Como argumento este alias recibe el punto de montaje
# Uso: ocupado /media/user/disco
alias ocupado='sudo fuser -vm'

alias actualizar='sudo apt update && sudo apt upgrade && flatpak update -y && flatpak uninstall --unused'

# Uso: tree 2 react-vite/
tree() {
    local level=""

    if [[ "$1" =~ ^[0-9]+$ ]]; then
        level="--level=$1"
        shift
    fi

    eza --tree $level --group-directories-first --all "$@"
}


discos() {
    local dev lista hay=0
    for dev in $(lsblk -dpno NAME,TRAN,SIZE | awk '$2=="usb" && $3!="0B" {print $1}'); do
        hay=1
        lista=$(lsblk -lnpo TYPE,NAME,MOUNTPOINT "$dev" | awk '
            $1!="disk" || NF>2 {
                name=$2; $1=$2=""; sub(/^ +/, "")
                print "  " name "  ->  " ($0=="" ? "(sin montar)" : $0)
            }')
        echo "--------------------------------------"
        echo "Dispositivo : $dev"
        echo "Modelo      : $(lsblk -dno MODEL "$dev")"
        echo "Tamaño      : $(lsblk -dno SIZE "$dev" | tr -d ' ')"
        echo "Montaje     :"
        echo "${lista:-  (sin montar)}"
    done
    (( hay )) || echo "No hay dispositivos USB conectados."
}

ssh-alias() {
    awk '
        $1 == "Host"     { host = $2 }
        $1 == "Hostname" { print host " → " $2 }
    ' ~/.ssh/config
}