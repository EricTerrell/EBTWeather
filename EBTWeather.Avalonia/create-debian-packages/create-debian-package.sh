#!/bin/bash

# architecture values: "amd64", "arm64"
arch="$1"

build_folder="$2"
root_folder="$3"

version=`grep "<Version>" ../EBTWeather.Avalonia.csproj | grep -oE '[0-9]+\.[0-9]+'`
app="EBTWeather"
maintainer="Eric Bergman-Terrell <eric@terrell.info>"

debian_folder="${root_folder}/${app}_${version}_${arch}/DEBIAN"

mkdir -p "${debian_folder}"
mkdir -m 755 -p "${root_folder}/${app}_${version}_${arch}/usr/bin"

cp -r "${build_folder}/." "${root_folder}/${app}_${version}_${arch}/usr/bin/${app}"
chmod 755 "${root_folder}/${app}_${version}_${arch}/usr/bin/${app}"

control="$root_folder/${app}_${version}_${arch}/DEBIAN/control"

echo "Package: $app" > "$control"
echo "Version: $version" >> "$control"
echo "Architecture: $arch" >> "$control"
echo "Depends: dotnet-runtime-10.0" >> "$control"
echo "Maintainer: $maintainer" >> "$control"
echo "Homepage: https://www.ericbt.com" >> "$control"
echo "Priority: optional" >> "$control"
cat description.txt >> "$control"

applications_folder="${root_folder}/${app}_${version}_${arch}/usr/share/applications"
mkdir -p "$applications_folder"

desktop_file="${applications_folder}/${app}.desktop"

echo "[Desktop Entry]" > "${desktop_file}"
echo "Name=EBT Weather" >> "${desktop_file}"
echo "Version=${version}" >> "${desktop_file}"
echo "Type=Application" >> "${desktop_file}"
echo "Exec=\"/usr/bin/${app}/EBTWeather\"" >> "${desktop_file}"
echo "Icon=/usr/share/icons/app_icon.png" >> "${desktop_file}"
echo "Terminal=false" >> "${desktop_file}"
echo "Categories=Utility;" >> "${desktop_file}"

desktop-file-validate "${desktop_file}"

icons_folder="${root_folder}/${app}_${version}_${arch}/usr/share/icons"
mkdir -p "${icons_folder}"

cp "../Assets/app_icon.png" "${icons_folder}"

install_file="$root_folder/${app}_${version}_${arch}/DEBIAN/install"
echo "debian/${app}.desktop usr/share/applications" > "${install_file}"

deb_folder="${root_folder}/${app}_${version}_${arch}"
echo "Deb File: ${deb_folder}"

pushd "$root_folder/${app}_${version}_${arch}"

# If the file permissions of the source files are wrong, the app won't be runnable by the user after installation.

# Grant read and execute permissions to all users on directories
sudo find . -type d -exec chmod 775 {} +

# Grant read permissions to all users on files
sudo find . -type f -exec chmod 644 {} +

# If your app has an executable binary, make sure it stays executable
sudo chmod 755 ./usr/bin/EBTWeather/EBTWeather

popd

dpkg-deb --build --root-owner-group "${deb_folder}"

mv "${deb_folder}.deb" "${root_folder}/${app}-${arch}.deb"