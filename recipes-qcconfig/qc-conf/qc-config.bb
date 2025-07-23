DESCRIPTION = "Recipe file for qcconfiguration library"
LICENSE          = "ISC"
LIC_FILES_CHKSUM = "file://${COREBASE}/meta/files/common-licenses/${LICENSE};md5=f3b90e78ea0cffb20bf5cca7947a896d"

FILESPATH =+ "${TOPDIR}/../common/qc-config:"

#SRC_URI = "file://qc-config"
SRC_URI += "file://qcconfig.c"
SRC_URI += "file://qcconfig.h"
SRC_URI += "file://qcconfig_utils.c"
SRC_URI += "file://qcconfig_utils.h"
SRC_URI += "file://main.c"
SRC_URI += "file://config.db"
FILESPATH =+ "${THISDIR}/files:"
TARGET_CC_ARCH += "${LDFLAGS}"

S = "${WORKDIR}"

FILES_SOLIBSDEV = ""
FILES_${PN} += "/usr/include/qcconfig.h"
FILES_${PN} += "/usr/include/qcconfig_utils.h"
FILES_${PN} += "/usr/lib/libqcconfig.so"
FILES_${PN} += "/usr/lib/libqcconfig_utils.so"
FILES_${PN} += "/usr/bin/qc-config"
FILES_${PN} += "/usr/include/*"
FILES_${PN} += "/nvram/*"
FILES_${PN} += "/usr/ccsp/config.db"

do_compile() {
    echo ${PWD}
    ${CC} -c -fPIC ${S}/qcconfig.c
    ${CC} -c -fPIC ${S}/qcconfig_utils.c
    ${CC} -shared -o ${S}/libqcconfig.so qcconfig.o
    ${CC} -shared -o ${S}/libqcconfig_utils.so qcconfig_utils.o qcconfig.o
    ${CC} ${S}/main.c -o qc-config -L${S} -lqcconfig
}

do_install() {
	echo ${S}
	echo ${D}
	install -d ${D}/usr/lib/
	install -d ${D}/usr/include/
	install -d ${D}/usr/bin/
	install -d ${D}/nvram/
	install -d ${D}/usr/ccsp/
	install -m 0755 ${S}/qcconfig.h ${D}/usr/include/qcconfig.h
	install -m 0755 ${S}/qcconfig_utils.h ${D}/usr/include/qcconfig_utils.h
	install -m 0755 ${S}/libqcconfig.so ${D}/usr/lib/libqcconfig.so
	install -m 0755 ${S}/libqcconfig_utils.so ${D}/usr/lib/libqcconfig_utils.so
	install -m 0755 ${S}/qc-config ${D}/usr/bin/qc-config
	install -m 0644 ${S}/config.db ${D}/usr/ccsp/config.db
	cp ${S}/config.db ${D}/nvram
}
