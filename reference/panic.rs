// Cargo does not track the custom --emit output paths.
const _: Option<&str> = option_env!("ASMR_EXPORT_STAMP");

#[panic_handler]
fn panic(_: &core::panic::PanicInfo<'_>) -> ! {
    // A freestanding caller has no unwinder or reporting runtime.
    unsafe { core::arch::asm!("ud2", options(noreturn, nomem, nostack)) }
}
