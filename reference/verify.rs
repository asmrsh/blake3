unsafe extern "C" {
    fn blake3_hash(p: *const u8, n: usize, out: *mut [u8; 32]);
    fn blake3_keyed_hash(p: *const u8, n: usize, key: *const [u8; 32], out: *mut [u8; 32]);
    fn blake3_hash_xof(p: *const u8, n: usize, out: *mut u8, length: usize);
}

fn verify_blake3(data: &[u8]) {
    let key = core::array::from_fn(|i| (i * 7) as u8);
    for n in (0..=2048).chain([4095, 4096, 4097, 8192, 16384, 65536]) {
        let input = &data[..n];
        let mut hash = [0; 32];
        let mut keyed = [0; 32];
        unsafe {
            blake3_hash(input.as_ptr(), n, &mut hash);
            blake3_keyed_hash(input.as_ptr(), n, &key, &mut keyed);
        }
        assert_eq!(&hash, blake3::hash(input).as_bytes());
        assert_eq!(&keyed, blake3::keyed_hash(&key, input).as_bytes());
        for length in [0, 1, 32, 63, 64, 65, 127, 128, 256, 1025] {
            let mut expected = vec![0xA5; length + 8];
            let mut actual = expected.clone();
            blake3::Hasher::new()
                .update(input)
                .finalize_xof()
                .fill(&mut expected[..length]);
            unsafe { blake3_hash_xof(input.as_ptr(), n, actual.as_mut_ptr(), length) };
            assert_eq!(actual, expected);
        }
    }
    println!("blake3: 2055 input lengths and 10 XOF output lengths per input");
}

fn main() {
    let _ = option_env!("ASMR_VERIFY_LINK");
    let mut state = 0x48d6_62ae_914e_9f31_u64;
    let data: Vec<u8> = (0..65536)
        .map(|_| {
            state ^= state << 13;
            state ^= state >> 7;
            state ^= state << 17;
            state as u8
        })
        .collect();
    verify_blake3(&data);
}
