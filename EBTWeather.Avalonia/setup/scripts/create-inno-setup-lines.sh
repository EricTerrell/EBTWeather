#!/bin/bash

pushd "/home/eric/Documents/software development/EBTWeather/EBTWeather.Avalonia/bin/Release/net10.0/win-x64" > /dev/null

ls -p -d "$PWD"/* | egrep -v /$ | grep -v '.pdb$' | sed -e 's/\/home\///g' -e 's/\/EBTWeather/\/EBTWeather-build\/EBTWeather-win-x64\//' -e 's/\/EBTWeather.Avalonia\/bin\/Release\/net10.0\/win-x64\///' -e 's/eric/C:\\Users\\erict/g' -e 's/\//\\/g' |  
while IFS= read -r line; do
    printf '%s\n' "Source: \"$line\"; DestDir: \"{app}\"; Flags: ignoreversion";
done

popd > /dev/null
