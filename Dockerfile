FROM python:3.11-slim-bookworm

WORKDIR /app

# 安装编译依赖，解决 pip 安装失败问题
RUN apt-get update && apt-get install -y --no-install-recommends \
    git gcc g++ && rm -rf /var/lib/apt/lists/*

# 复制源码到容器
COPY . .

# 使用国内源安装依赖，避免网络问题
RUN pip config set global.index-url https://pypi.tuna.tsinghua.edu.cn/simple
RUN pip install --no-cache-dir -r requirements.txt

# 暴露端口
EXPOSE 8701

# 启动命令
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8701"]