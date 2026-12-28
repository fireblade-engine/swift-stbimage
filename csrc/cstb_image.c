#include "cstb_image.h"

#define STB_IMAGE_IMPLEMENTATION
#include "stb_image.h"

#define STB_IMAGE_WRITE_IMPLEMENTATION
#include "stb_image_write.h"

CSTBImageResult cstb_load_from_memory(const uint8_t* buffer, size_t buffer_length, int req_comp) {
    CSTBImageResult result = {0, 0, 0, NULL};
    if (!buffer || buffer_length == 0) {
        return result;
    }
    result.pixels = stbi_load_from_memory(buffer, (int)buffer_length, &result.width, &result.height, &result.channels, req_comp);
    if (req_comp != 0) {
        result.channels = req_comp;
    }
    return result;
}

void cstb_free(uint8_t* pixels) {
    if (pixels) {
        stbi_image_free(pixels);
    }
}

const char* cstb_failure_reason(void) {
    return stbi_failure_reason();
}

int cstb_write_png(cstb_write_func* write, void* context, int w, int h, int comp, const void* data, int stride_in_bytes) {
    return stbi_write_png_to_func(write, context, w, h, comp, data, stride_in_bytes);
}

int cstb_write_jpeg(cstb_write_func* write, void* context, int w, int h, int comp, const void* data, int quality) {
    return stbi_write_jpg_to_func(write, context, w, h, comp, data, quality);
}

int cstb_write_bmp(cstb_write_func* write, void* context, int w, int h, int comp, const void* data) {
    return stbi_write_bmp_to_func(write, context, w, h, comp, data);
}

int cstb_write_tga(cstb_write_func* write, void* context, int w, int h, int comp, const void* data) {
    return stbi_write_tga_to_func(write, context, w, h, comp, data);
}
