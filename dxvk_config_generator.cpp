#include <cstdio>

int main() {
    FILE *f = fopen("dxvk.conf", "w");
    if (!f) return 1;
    fprintf(f, "# Custom DXVK Config for Snapdragon 685 (Adreno 610)\n");
    fprintf(f, "dxvk.enableAsync = True\n");
    fprintf(f, "dxvk.numCompilerThreads = 4\n");
    fprintf(f, "dxvk.maxChunkSize = 32\n");
    fprintf(f, "dxvk.enableGraphicsPipelineLibrary = Auto\n");
    fprintf(f, "d3d11.maxFeatureLevel = 11_1\n");
    fprintf(f, "d3d9.maxFrameLatency = 1\n");
    fclose(f);
    return 0;
}
