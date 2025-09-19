#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <openssl/evp.h>
#include <openssl/pem.h>
#include <openssl/err.h>

void RSA_generate_keyring();

void RSA_encrypt(unsigned char *aes_key, size_t key_len);

int RSA_decrypt(unsigned char *decrypted_key_out, size_t decrypted_key_buf_size);
