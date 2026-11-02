#!/bin/bash

#  EBT Weather
#  (C) Copyright 2026, Eric Bergman-Terrell
#  
#  This file is part of EBT Weather.
#
#  EBT Weather is free software: you can redistribute it and/or modify
#  it under the terms of the GNU General Public License as published by
#  the Free Software Foundation, either version 3 of the License, or
#  (at your option) any later version.
#
#  EBT Weather is distributed in the hope that it will be useful,
#  but WITHOUT ANY WARRANTY; without even the implied warranty of
#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#  GNU General Public License for more details.
#
#  You should have received a copy of the GNU General Public License
#  along with EBT Weather.  If not, see <http://www.gnu.org/licenses/>.

pushd "../.."

os="linux"
arch="arm64"

rm -rf "./bin/Release/net10.0/$os-$arch"

dotnet publish -c Release --os "$os" --self-contained false -f net10.0 --arch "$arch"

cp "./Assets/app_icon.png" "./bin/Release/net10.0/$os-$arch/publish"
cp "./log4net.config.linux" "./bin/Release/net10.0/$os-$arch/publish/log4net.config"

dest="/media/eric/Large Disk/Temp/EBTWeather"

if [ ! -d "$dest" ]; then
    mkdir "$dest"
fi

chmod +x "./bin/Release/net10.0/$os-$arch/EBTWeather"

cd "./bin/Release/net10.0/$os-$arch/publish"
tar -czvf "$dest/EBTWeather-linux-arm64.tar.gz" -- *

popd
