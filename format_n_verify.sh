#!/bin/bash

run_id () {
	cat ./device/${device}/id.yml | sed 's/^/    /' >> ./id.yml
	echo "" >> ./id.yml
}

run_featured () {
	if [ -f ./device/${device}/xfce-lts-73.yml ] ; then
		cat ./device/${device}/xfce-lts-73.yml | sed 's/^/  /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/iot-lts-73.yml ] ; then
		cat ./device/${device}/iot-lts-73.yml | sed 's/^/  /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/workshop-lts-73.yml ] ; then
		cat ./device/${device}/workshop-lts-73.yml | sed 's/^/  /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/base-lts-73.yml ] ; then
		cat ./device/${device}/base-lts-73.yml | sed 's/^/  /' >> ./id.yml
		echo "" >> ./id.yml
	fi
}

run_trixie_img () {
	if [ -f ./device/${device}/xfce-lts-73.yml ] ; then
		cat ./device/${device}/xfce-lts-73.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/xfce-lts-618.yml ] ; then
		cat ./device/${device}/xfce-lts-618.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/xfce-stable.yml ] ; then
		cat ./device/${device}/xfce-stable.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/xfce-ti-stable.yml ] ; then
		cat ./device/${device}/xfce-ti-stable.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/iot-lts-73.yml ] ; then
		cat ./device/${device}/iot-lts-73.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/iot-lts-618.yml ] ; then
		cat ./device/${device}/iot-lts-618.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/iot-stable.yml ] ; then
		cat ./device/${device}/iot-stable.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/iot-ti-stable.yml ] ; then
		cat ./device/${device}/iot-ti-stable.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/workshop-lts-73.yml ] ; then
		cat ./device/${device}/workshop-lts-73.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/workshop-lts-618.yml ] ; then
		cat ./device/${device}/workshop-lts-618.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/workshop-ti-stable.yml ] ; then
		cat ./device/${device}/workshop-ti-stable.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/base-compat.yml ] ; then
		cat ./device/${device}/base-compat.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/base-lts-73.yml ] ; then
		cat ./device/${device}/base-lts-73.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/base-lts-618.yml ] ; then
		cat ./device/${device}/base-lts-618.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/base-lts-612.yml ] ; then
		cat ./device/${device}/base-lts-612.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/base-ti-stable.yml ] ; then
		cat ./device/${device}/base-ti-stable.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/base-stable.yml ] ; then
		cat ./device/${device}/base-stable.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
}

run_bookworm_img () {
	if [ -f ./device/${device}/old-base-compat.yml ] ; then
		cat ./device/${device}/old-base-compat.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/old-base-lts-618.yml ] ; then
		cat ./device/${device}/old-base-lts-618.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/old-base-lts-612.yml ] ; then
		cat ./device/${device}/old-base-lts-612.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/old-base-stable.yml ] ; then
		cat ./device/${device}/old-base-stable.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
}

run_beaglev_fire_img () {
	if [ -f ./device/${device}/base-lts-612.yml ] ; then
		cat ./device/${device}/base-lts-612.yml | sed 's/^/  /' >> ./id.yml
		echo "" >> ./id.yml
	fi
}

run_ti_img () {
	if [ -f ./device/${device}/ti-edgeai.yml ] ; then
		cat ./device/${device}/ti-edgeai.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
}

run_flasher_img () {
	if [ -f ./device/${device}/flasher-xfce-stable.yml ] ; then
		cat ./device/${device}/flasher-xfce-stable.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/flasher-xfce-ti-stable.yml ] ; then
		cat ./device/${device}/flasher-xfce-ti-stable.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/flasher-base-stable.yml ] ; then
		cat ./device/${device}/flasher-base-stable.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
	if [ -f ./device/${device}/flasher-base-ti-stable.yml ] ; then
		cat ./device/${device}/flasher-base-ti-stable.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
}

run_test_img () {
	if [ -f ./device/${device}/test-xfce-v6.12.x.yml ] ; then
		cat ./device/${device}/test-xfce-v6.12.x.yml | sed 's/^/    /' >> ./id.yml
		echo "" >> ./id.yml
	fi
}

if [ ! -f /usr/bin/jq ] ; then
	echo "jq binary missing"
	exit 2
fi

if [ ! -f /usr/bin/yq ] ; then
	echo "yq binary missing"
	exit 2
fi

cat ./device/static/id_header.yml > ./id.yml

device="beagle-am67" ; run_id
device="beagle-am62" ; run_id
device="pocketbeagle2-am62" ; run_id
device="beagle-tda4vm" ; run_id
device="beaglev-fire" ; run_id
device="beagle-am335" ; run_id

echo "os_list:" >> ./id.yml

device="beaglev-fire" ; run_beaglev_fire_img

device="beagle-am67" ; run_featured
device="beagle-am62" ; run_featured
device="pocketbeagle2-am62" ; run_featured
device="beagle-tda4vm" ; run_featured
device="beagle-am335" ; run_featured

echo "  - name: Debian 13 Images" >> ./id.yml
echo "    description: These are Debian 13 (Trixie) Images" >> ./id.yml
echo "    icon: https://media.githubusercontent.com/media/beagleboard/bb-imager-rs/refs/heads/main/assets/os/debian.png" >> ./id.yml
echo "    subitems:" >> ./id.yml

device="beagle-am67" ; run_trixie_img
device="beagle-am62" ; run_trixie_img
device="pocketbeagle2-am62" ; run_trixie_img
device="beagle-tda4vm" ; run_trixie_img
device="beagle-am335" ; run_trixie_img

echo "  - name: Debian 12 Images" >> ./id.yml
echo "    description: These are Debian 12 (Bookworm) Images" >> ./id.yml
echo "    icon: https://media.githubusercontent.com/media/beagleboard/bb-imager-rs/refs/heads/main/assets/os/debian.png" >> ./id.yml
echo "    subitems:" >> ./id.yml

device="beagle-am335" ; run_bookworm_img

echo "  - name: Community Created TI SDK Images" >> ./id.yml
echo "    description: Community Created TI SDK Images" >> ./id.yml
echo "    icon: https://media.githubusercontent.com/media/beagleboard/bb-imager-rs/refs/heads/main/assets/os/debian.png" >> ./id.yml
echo "    subitems:" >> ./id.yml

device="beagle-am67" ; run_ti_img

#echo "  - name: eMMC Flashing (other)" >> ./id.yml
#echo "    description: These images will Flash the onboard eMMC on first bootup" >> ./id.yml
#echo "    icon: https://media.githubusercontent.com/media/beagleboard/bb-imager-rs/refs/heads/main/assets/os/debian.png" >> ./id.yml
#echo "    subitems:" >> ./id.yml
#
#device="beagle-am62" ; run_flasher_img
#device="beagle-tda4vm" ; run_flasher_img

#echo "  - name: Testing Images (other)" >> ./id.yml
#echo "    description: Here be Dragons, images for testing!!!" >> ./id.yml
#echo "    icon: https://media.githubusercontent.com/media/beagleboard/bb-imager-rs/refs/heads/main/assets/os/debian.png" >> ./id.yml
#echo "    subitems:" >> ./id.yml

#device="beagle-am67" ; run_test_img

if [ -f /usr/bin/yq ] ; then
	cat ./id.yml | yq > os_list.json
fi
rm ./id.yml

if [ -f /usr/bin/jq ] ; then
	cat os_list.json | jq > os_list.json.bak
	mv os_list.json.bak os_list.json
fi

if [ -f /usr/bin/jsonlint-php ] ; then
	jsonlint-php os_list.json
fi
