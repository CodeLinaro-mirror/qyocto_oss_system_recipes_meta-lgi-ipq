do_configure_append () {
    if ${@bb.utils.contains('DISTRO_FEATURES', 'extender', 'true', 'false', d)}; then
        echo "LOG.RDK.CCSPEXTENDER = FATAL ERROR WARNING NOTICE INFO" >> ${S}/debug.ini
    fi
}
