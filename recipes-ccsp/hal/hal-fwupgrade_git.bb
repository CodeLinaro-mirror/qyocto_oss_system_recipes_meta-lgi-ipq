SUMMARY = "HAL for RDK CCSP components"

LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://../../LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"

PROVIDES = "hal-fwupgrade"
RPROVIDES_${PN} = "hal-fwupgrade"

DEPENDS += "halinterface"

CMF_GIT_ROOT ?= "git://code.rdkcentral.com/r"
CMF_GIT_PROTOCOL ?= "https"
CMF_GIT_BRANCH ?= "rdkb-2024q3-kirkstone"
CMF_RDK_RELEASE ?= "rdkb-2024q3-kirkstone"

SRC_URI = "${CMF_GIT_ROOT}/rdkb/devices/raspberrypi/hal;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=fwupgradeha"

SRC_URI_append += " \
    file://fwupgrade.patch \
"

SRCREV = "${AUTOREV}"

PV = "${CMF_RDK_RELEASE}+git${SRCPV}"

S = "${WORKDIR}/git/source/fwupgrade"

CFLAGS_append = " -I=${includedir}/ccsp "

FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"

inherit autotools coverity
