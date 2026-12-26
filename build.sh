#!/bin/bash
# Берёт официальный пример hello_world из OpenOrbis и подставляет наш код.
set -e
export DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1
M=$(find / -path '*samples/hello_world/Makefile' 2>/dev/null | head -n1)
[ -n "$M" ] || { echo "Пример hello_world не найден"; exit 1; }
cp -r "$(dirname "$M")" /tmp/hello_world
cd /tmp/hello_world
cp /w/icon0.png sce_sys/icon0.png
find . \( -name '*.o' -o -name '*.pkg' -o -name '*.elf' -o -name '*.oelf' -o -name eboot.bin -o -name param.sfo \) -delete
SRC=$(find . -name main.cpp | head -n1)
sed "s|__URL__|$URL|" /w/main.cpp > "$SRC"
sed -i \
  -e 's/^TITLE[[:space:]]*:=.*/TITLE := SoundCloud Web/' \
  -e 's/^TITLE_ID[[:space:]]*:=.*/TITLE_ID := SCWB00001/' \
  -e 's/^CONTENT_ID[[:space:]]*:=.*/CONTENT_ID := IV0000-SCWB00001_00-SOUNDCLOUDWEB000/' \
  -e '/^LIBS[[:space:]]*:=/ s/$/ -lSceSystemService/' Makefile
make
cp ./*.pkg /w/
