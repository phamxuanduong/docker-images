FROM node:20.15.1-slim

# Cài đặt các gói cần thiết
RUN apt update && apt install -y curl unzip

# Tải và cài đặt Bun
#RUN curl -fsSL https://bun.sh/install | bash
RUN curl -fsSL https://bun.sh/install | bash -s "bun-v1.2.21"

# Thiết lập biến môi trường để sử dụng Bun
ENV BUN_INSTALL="/root/.bun"
ENV PATH="$BUN_INSTALL/bin:$PATH"
