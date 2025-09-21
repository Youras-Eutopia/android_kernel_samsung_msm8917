#!/bin/bash

export CROSS_COMPILE=/home/youras65/GCC/arm-eabi-4.8-toolchain/bin/arm-eabi-
export ARCH=arm

mkdir output

make -C $(pwd) O=output VARIANT_DEFCONFIG=msm8937_sec_elitelte_kor_defconfig msm8937_sec_defconfig SELINUX_DEFCONFIG=selinux_defconfig
make -C $(pwd) O=output

cp output/arch/arm/boot/Image $(pwd)/arch/arm/boot/zImage
