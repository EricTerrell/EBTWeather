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

sw_dev_folder="/home/eric/Documents/software development"
build_folder="$sw_dev_folder/EBTWeather-build"

if [ -d "$build_folder" ]; then
  rm -rf "$build_folder"
fi

mkdir "$build_folder"

./deploy-linux-framework-dependent-arm64.sh "$build_folder"

./deploy-linux-framework-dependent-x64.sh "$build_folder"

./deploy-windows-framework-dependent.sh "$build_folder"

pushd "../../create-debian-packages"

./create-all-debian-packages.sh "$build_folder"

popd
