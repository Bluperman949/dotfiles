alias p='sudo pacman'

return # doesn't work yet, but I want it to work later, so I'll leave this here for now

# distro-specific package manager aliases

if command -v pacman >/dev/null; then
  _PACKAGE_MANAGER=pacman
  function package_manager() {
    case $1 in
      s|i) sudo pacman -S$2 $3 ;;
      u) sudo pacman -Syu $3 ;;
      r) sudo pacman -R$2 $3 ;;
      q) pacman -Q$2 $3 ;;
      -) pacman -$2 $3 ;;
    esac
  }
  function _package_manager() {
  }

elif command -v pkg >/dev/null; then
  _PACKAGE_MANAGER=termux
  function package_manager() {
    case $1 in
      i) pkg install $3 ;;
      u) pkg upgrade $3 ;;
      r) pkg uninstall $3 ;;
      q) pkg search $3 ;;
    esac
  }
  function _package_manager() {
  }

elif command -v apt >/dev/null; then
  _PACKAGE_MANAGER=apt
  function package_manager() {
    case $1 in
      i) sudo apt install $3 ;;
      u) sudo apt upgrade $3 ;;
      r) sudo apt uninstall $3 ;;
      q) sudo apt search $3 ;;
    esac
  }
  function _package_manager() {
  }

fi; function p() {
  # 1=operation, 2=flags, 3=args
  package_manager ${1:0:1} ${1:1} "${@:2}"
}

compdef _p package_manager
echo "Package manager: $_PACKAGE_MANAGER"
