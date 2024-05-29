.global _ZN7_thread14context_switchEPNS_12SavedContextES1_
.type _ZN7_thread14context_switchEPNS_12SavedContextES1_, @function
_ZN7_thread14context_switchEPNS_12SavedContextES1_:
    sd ra, 0 * 8(a0)
    sd sp, 1 * 8(a0)

    ld ra, 0 * 8(a1)
    ld sp, 1 * 8(a1)

    ret