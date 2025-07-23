require ccsp_common_ipq.inc

FILESPATH =+ "${TOPDIR}/../meta-lgi-ipq/recipes-ccsp/ccsp:"
#SRC_URI += "file://001-ipq-ccsp-lm-lite.patch"
SRC_URI += "file://002-lm-lite-max-station.patch"

#DEPENDS_append = "utopia-headers"


