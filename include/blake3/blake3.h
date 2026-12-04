#ifndef BLAKE3_H
#define BLAKE3_H
#include <stddef.h>
#include <stdint.h>

/* Output must be disjoint from the input and key. Slice pointers, including
 * pointers to zero-length input or XOF output, must be non-null. */
void blake3_hash(const uint8_t *input, size_t length, uint8_t out[32]);
void blake3_keyed(const uint8_t *input, size_t length, const uint8_t key[32], uint8_t out[32]);
void blake3_xof(const uint8_t *input, size_t length, uint8_t *out, size_t out_length);
#endif
