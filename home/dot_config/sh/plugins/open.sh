if [ "$(uname -s)" = Darwin ]; then
  exit 0
fi

# if hash open 2>/dev/null; then
#   exit 0
# fi

if grep -q Microsoft /proc/version; then
  alias open=explorer.exe
else
  alias open=xdg-open
fi
