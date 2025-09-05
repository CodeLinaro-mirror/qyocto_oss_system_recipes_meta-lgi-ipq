inherit dos2unix

#FILESPATH =+ "${TOPDIR}/../meta-lgi-ipq/recipes-ccsp/ccsp:"
FILESEXTRAPATHS_append := "${THISDIR}:"

SRC_URI += " file://003-6G-HalInterface-Generic.patch \
             file://005-Regulatory-missing-countries-HalInterface-Generic.patch \
	     file://acs_refreshperiod.patch \
	     file://018-auto-bandwidth-enable.patch \
             file://001-wpa3-pcm-halintf.patch \
             file://019-ethwan-interfaceupdatefor5eth.patch \
             file://add_gcmp_aes_encryption_support.patch \
           "

SOC="${@d.getVar('SOC_FAMILY', d, 1).split(':')[1]}"
export SOC_T = "${@d.getVar('SOC', d, 0).split('_')[0]}"
NUM_OF_RADIOS = "${@d.getVar('NUM_RADIOS', d, 1).split(':')[1]}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq807x", " -D_PLATFORM_IPQ807x", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq807x", " -DMAX_NUM_RADIOS=2", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq54xx", " -DMAX_NUM_RADIOS=${NUM_OF_RADIOS}", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq53xx", " -DMAX_NUM_RADIOS=${NUM_OF_RADIOS}", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq95xx", " -DMAX_NUM_RADIOS=${NUM_OF_RADIOS}", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq53xx", " -D_PLATFORM_IPQ53xx", " ", d)}"

addtask convert_crlf_to_lf before do_mypatch 
