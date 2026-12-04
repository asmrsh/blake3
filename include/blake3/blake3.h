#ifndef BLAKE3_H
#define BLAKE3_H
#include <stddef.h>
#include <stdint.h>

#define BLAKE3_OUT_LEN 32
#define BLAKE3_KEY_LEN 32

#ifdef __cplusplus
extern "C" {
#endif

/* Output must be disjoint from the input and key. Slice pointers, including
 * pointers to zero-length input or XOF output, must be non-null.
 * Slice lengths must not exceed PTRDIFF_MAX. */
void blake3_hash(const uint8_t *input, size_t length, uint8_t out[BLAKE3_OUT_LEN]);
void blake3_keyed(const uint8_t *input, size_t length, const uint8_t key[BLAKE3_KEY_LEN], uint8_t out[BLAKE3_OUT_LEN]);
void blake3_xof(const uint8_t *input, size_t length, uint8_t *out, size_t out_length);

#ifdef __cplusplus
}
#endif
#endif
