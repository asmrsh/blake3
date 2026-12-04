#![no_std]

include!("panic.rs");

use core::slice;

#[unsafe(no_mangle)]
pub unsafe extern "C" fn blake3_hash(p: *const u8, n: usize, out: *mut [u8; 32]) {
    let input = unsafe { slice::from_raw_parts(p, n) };
    unsafe { out.write(*blake3::hash(input).as_bytes()) }
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn blake3_keyed_hash(
    p: *const u8,
    n: usize,
    key: *const [u8; 32],
    out: *mut [u8; 32],
) {
    let input = unsafe { slice::from_raw_parts(p, n) };
    let hash = blake3::keyed_hash(unsafe { &*key }, input);
    unsafe { out.write(*hash.as_bytes()) }
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn blake3_hash_xof(p: *const u8, n: usize, out: *mut u8, length: usize) {
    let input = unsafe { slice::from_raw_parts(p, n) };
    let output = unsafe { slice::from_raw_parts_mut(out, length) };
    blake3::Hasher::new()
        .update(input)
        .finalize_xof()
        .fill(output);
}
