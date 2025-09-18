do_install:prepend() {
    sed -i 's/default_erouter_mode=1/default_erouter_mode=3/' ${WORKDIR}/lg_syscfg_cust_8.db
    sed -i 's/last_erouter_mode=1/last_erouter_mode=3/' ${WORKDIR}/lg_syscfg_cust_8.db
}
