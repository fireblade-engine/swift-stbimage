#ifndef CSTB_IMAGE_H
#define CSTB_IMAGE_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    int width;
    int height;
    int channels;
    uint8_t* pixels;
} CSTBImageResult;

CSTBImageResult cstb_load_from_memory(const uint8_t* buffer, size_t buffer_length, int req_comp);
void cstb_free(uint8_t* pixels);
const char* cstb_failure_reason(void);
/// Takes the next bytes of the encoded file.
typedef void cstb_write_func(void* context, void* data, int size);
int cstb_write_png(cstb_write_func* write, void* context, int w, int h, int comp, const void* data, int stride_in_bytes);
int cstb_write_jpeg(cstb_write_func* write, void* context, int w, int h, int comp, const void* data, int quality);
int cstb_write_bmp(cstb_write_func* write, void* context, int w, int h, int comp, const void* data);
int cstb_write_tga(cstb_write_func* write, void* context, int w, int h, int comp, const void* data);

#ifdef __cplusplus
}
#endif

#endif /* CSTB_IMAGE_H */
