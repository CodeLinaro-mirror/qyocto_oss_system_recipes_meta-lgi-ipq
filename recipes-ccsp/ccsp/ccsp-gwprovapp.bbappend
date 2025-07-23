require ccsp_common_ipq.inc

DEPENDS_remove = " ruli"
export PLATFORM_IPQ_ENABLED="yes"

SSTATE_ALLOW_OVERLAP_FILES += "${STAGING_DIR_TARGET}${includedir}/utctx/autoconf.h"

FILES_${PN} += " \
    ${STAGING_DIR_TARGET}${includedir}/utctx/autoconf.h \
    /usr/bin/gw_prov_utopia \
"


