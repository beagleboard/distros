#!/bin/bash

. ci-version.sh

server_base_dir="https://rcn-ee.net/rootfs"

image="base"
arch="armhf"
size="4gb"

grab_trixie () {
	server_dir="debian-${arch}-13-${image}-${kernel_version}"
	file_prefix="${device}-debian-${debian_stable}-${image}-${kernel_version}-${arch}-${date}-${size}"

	wget -c --directory-prefix=/tmp/ ${server_base_dir}/${server_dir}/${date}/${file_prefix}.bmap
	if [ ! -f /tmp/${file_prefix}.bmap ] ; then
		echo "Failure to get ${server_base_dir}/${server_dir}/${date}/${file_prefix}.bmap"
		exit 2
	fi
	mv -v /tmp/${file_prefix}.bmap ../../bmap-temp/

	wget -c --directory-prefix=/tmp/ ${server_base_dir}/${server_dir}/${date}/${file_prefix}.img.xz.yml.txt
	if [ ! -f /tmp/${file_prefix}.img.xz.yml.txt ] ; then
		echo "Failure to get ${server_base_dir}/${server_dir}/${date}/${file_prefix}.img.xz.yml.txt"
		exit 2
	fi
	mv -v /tmp/${file_prefix}.img.xz.yml.txt ${ymlfile}.yml

	wget -c --directory-prefix=/tmp/ ${server_base_dir}/${server_dir}/${date}/${file_prefix}.syft.spdx.json.xz
	if [ ! -f /tmp/${file_prefix}.syft.spdx.json.xz ] ; then
		echo "Failure to get ${server_base_dir}/${server_dir}/${date}/${file_prefix}.syft.spdx.json.xz"
		exit 2
	fi
	cp -v /tmp/${file_prefix}.syft.spdx.json.xz ../../../sbom-archive/sbom/
	mkdir -p ../../../beagle-spdx-json-2026/${date}/ || true
	mv -v /tmp/${file_prefix}.syft.spdx.json.xz ../../../beagle-spdx-json-2026/${date}/

	wget -c --directory-prefix=/tmp/ ${server_base_dir}/${server_dir}/${date}/${file_prefix}.syft.cdx.json.xz
	if [ ! -f /tmp/${file_prefix}.syft.cdx.json.xz ] ; then
		echo "Failure to get ${server_base_dir}/${server_dir}/${date}/${file_prefix}.syft.cdx.json.xz"
		exit 2
	fi
	mkdir -p ../../../beagle-cdx-json-2026/${date}/ || true
	mv -v /tmp/${file_prefix}.syft.cdx.json.xz ../../../beagle-cdx-json-2026/${date}/
}

grab_bookworm () {
	server_dir="debian-${arch}-12-${image}-${kernel_version}"
	file_prefix="${device}-debian-${debian_old}-${image}-${kernel_version}-${arch}-${date}-${size}"

	wget -c --directory-prefix=/tmp/ ${server_base_dir}/${server_dir}/${date}/${file_prefix}.bmap
	if [ ! -f /tmp/${file_prefix}.bmap ] ; then
		echo "Failure to get ${server_base_dir}/${server_dir}/${date}/${file_prefix}.bmap"
		exit 2
	fi
	mv -v /tmp/${file_prefix}.bmap ../../bmap-temp/

	wget -c --directory-prefix=/tmp/ ${server_base_dir}/${server_dir}/${date}/${file_prefix}.img.xz.yml.txt
	if [ ! -f /tmp/${file_prefix}.img.xz.yml.txt ] ; then
		echo "Failure to get ${server_base_dir}/${server_dir}/${date}/${file_prefix}.img.xz.yml.txt"
		exit 2
	fi
	mv -v /tmp/${file_prefix}.img.xz.yml.txt old-${ymlfile}.yml

	wget -c --directory-prefix=/tmp/ ${server_base_dir}/${server_dir}/${date}/${file_prefix}.syft.spdx.json.xz
	if [ ! -f /tmp/${file_prefix}.syft.spdx.json.xz ] ; then
		echo "Failure to get ${server_base_dir}/${server_dir}/${date}/${file_prefix}.syft.spdx.json.xz"
		exit 2
	fi
	cp -v /tmp/${file_prefix}.syft.spdx.json.xz ../../../sbom-archive/sbom/
	mkdir -p ../../../beagle-spdx-json-2026/${date}/ || true
	mv -v /tmp/${file_prefix}.syft.spdx.json.xz ../../../beagle-spdx-json-2026/${date}/

	wget -c --directory-prefix=/tmp/ ${server_base_dir}/${server_dir}/${date}/${file_prefix}.syft.cdx.json.xz
	if [ ! -f /tmp/${file_prefix}.syft.cdx.json.xz ] ; then
		echo "Failure to get ${server_base_dir}/${server_dir}/${date}/${file_prefix}.syft.cdx.json.xz"
		exit 2
	fi
	mkdir -p ../../../beagle-cdx-json-2026/${date}/ || true
	mv -v /tmp/${file_prefix}.syft.cdx.json.xz ../../../beagle-cdx-json-2026/${date}/
}

grab_image () {
	grab_trixie
	grab_bookworm
}

kernel_version="v5.10-ti"
ymlfile="base-compat" ; grab_bookworm

kernel_version="v6.12"
ymlfile="base-lts-612" ; grab_image

kernel_version="v6.18"
ymlfile="base-lts-618" ; grab_image

kernel_version="v7.3"
ymlfile="base-lts-73" ; grab_trixie

image="xfce"
size="12gb"

kernel_version="v6.18"
ymlfile="xfce-lts-618" ; grab_trixie

kernel_version="v7.3"
ymlfile="xfce-lts-73" ; grab_trixie

#
