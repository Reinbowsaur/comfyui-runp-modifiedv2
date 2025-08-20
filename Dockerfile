# start from a clean base image (replace <version> with the desired release)
FROM runpod/worker-comfyui:5.3.0-base

# install custom nodes using comfy-cli
# RUN comfy-node-install  comfyui-custom-scripts comfyui-easy-use comfyui-floodgate comfyui-impact-pack comfyui-impact-subpack comfyui-prompt-control comfyui-rmbg comfyui-wd14-tagger save-image-extended-comfyui

# download models using comfy-cli
# the "--filename" is what you use in your ComfyUI workflow
RUN comfy model download --url https://huggingface.co/LarryAIDraw/prefectIllustriousXL_v10/resolve/main/prefectIllustriousXL_v10.safetensors --relative-path models/checkpoints --filename prefectIllustriousXL_v10.safetensors
#RUN comfy model download --url https://huggingface.co/h94/IP-Adapter/resolve/main/models/ip-adapter-plus_sd15.bin --relative-path models/ipadapter --filename ip-adapter-plus_sd15.bin
#RUN comfy model download --url https://huggingface.co/shiertier/clip_vision/resolve/main/SD15/model.safetensors --relative-path models/clip_vision --filename models.safetensors
#RUN comfy model download --url https://huggingface.co/lllyasviel/ic-light/resolve/main/iclight_sd15_fcon.safetensors --relative-path models/diffusion_models --filename iclight_sd15_fcon.safetensors

# Copy local static input files into the ComfyUI input directory (delete if not needed)
# Assumes you have an 'input' folder next to your Dockerfile
# COPY input/custom_nodes/comfyui-art-venture/modules/utility_nodes.py /comfyui/custom_nodes/comfyui-art-venture/modules