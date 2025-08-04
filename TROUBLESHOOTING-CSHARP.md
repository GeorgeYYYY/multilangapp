# C# Backend 故障排除指南

## 常见问题和解决方案

### 1. "BackendCSharp.dll does not exist" 错误

**问题**: 容器启动时提示找不到 BackendCSharp.dll 文件。

**解决方案**:
```bash
# 1. 重新构建 C# 后端容器（无缓存）
docker-compose build --no-cache backend-csharp

# 2. 或者使用提供的脚本
.\rebuild-csharp.bat
```

### 2. Docker Desktop 未运行

**错误信息**: "Access is denied" 或 "error during connect"

**解决方案**:
1. 启动 Docker Desktop
2. 等待 Docker Desktop 完全启动（检查系统托盘图标）
3. 重新运行命令

### 3. 网络连接问题

**问题**: 服务无法相互通信

**解决方案**:
```bash
# 创建外部网络
docker network create app-network

# 重启所有服务
docker-compose down
docker-compose up --build
```

### 4. 端口冲突

**问题**: 端口已被占用

**解决方案**:
```bash
# 检查端口使用情况
netstat -ano | findstr :80
netstat -ano | findstr :443
netstat -ano | findstr :5432

# 停止冲突的进程或修改 docker-compose.yml 中的端口配置
```

### 5. 构建失败

**问题**: Docker 构建过程中出现错误

**解决方案**:
1. 检查 .dockerignore 文件
2. 确保所有依赖文件存在
3. 清理 Docker 缓存：
```bash
docker system prune -a
```

## 调试命令

### 查看容器日志
```bash
# C# 后端日志
docker-compose logs backend-csharp

# 实时查看日志
docker-compose logs -f backend-csharp

# 查看最近 50 行日志
docker-compose logs --tail=50 backend-csharp
```

### 进入容器调试
```bash
# 进入运行中的 C# 容器
docker-compose exec backend-csharp /bin/bash

# 或者运行临时容器
docker run -it --rm backend-csharp /bin/bash
```

### 检查容器状态
```bash
# 查看所有容器状态
docker-compose ps

# 查看特定容器详情
docker inspect playaround_backend_csharp
```

## 手动测试 API

### 使用 curl 测试
```bash
# 健康检查
curl -k https://localhost/api/csharp/api/health

# 获取所有项目
curl -k https://localhost/api/csharp/api/items

# 创建新项目
curl -k -X POST https://localhost/api/csharp/api/items \
  -H "Content-Type: application/json" \
  -d '{"name":"Test Item","description":"Test Description"}'
```

### 使用 PowerShell 测试
```powershell
# 健康检查
Invoke-RestMethod -Uri "https://localhost/api/csharp/api/health" -SkipCertificateCheck

# 获取项目列表
Invoke-RestMethod -Uri "https://localhost/api/csharp/api/items" -SkipCertificateCheck
```

## 性能优化

### 减少内存使用
在 docker-compose.yml 中调整内存限制：
```yaml
deploy:
  resources:
    limits:
      memory: 256M  # 从 512M 减少到 256M
```

### 启用构建缓存
确保 Dockerfile 层的优化顺序，以便充分利用 Docker 构建缓存。

## 联系支持

如果以上解决方案都无法解决问题，请：
1. 收集完整的错误日志
2. 记录重现步骤
3. 检查系统环境（OS版本、Docker版本等）
