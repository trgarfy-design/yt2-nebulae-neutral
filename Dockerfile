FROM runpod/worker-comfyui:5.5.1-sdxl

RUN mkdir -p /runpod-volume/models/loras && \
    mkdir -p /comfyui/models/loras && \
    wget -q -O /runpod-volume/models/loras/nebula_reverie.safetensors \
    "https://civitai.com/api/download/models/2146429?token=ee980eb2cd14fe6ca47da80ddc5ba0dc" \
    && cp /runpod-volume/models/loras/nebula_reverie.safetensors /comfyui/models/loras/nebula_reverie.safetensors \
    && echo "LoRA download complete: $(ls -lh /runpod-volume/models/loras/nebula_reverie.safetensors)"
