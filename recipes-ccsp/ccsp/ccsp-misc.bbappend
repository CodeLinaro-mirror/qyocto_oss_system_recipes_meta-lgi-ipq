FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI += "file://0001-ccsp-misc-format-err-fix.patch"
SRC_URI:remove:ipq54xx += "file://0001-ccsp-misc-format-err-fix.patch"
SRC_URI:remove:ipq95xx += "file://0001-ccsp-misc-format-err-fix.patch"
SRC_URI:remove:ipq53xx += "file://0001-ccsp-misc-format-err-fix.patch"
