# Swagger UI 修复指南

## 问题描述
访问 `https://localhost/api/csharp/` 时，Swagger UI 显示：
```
Failed to load API definition.
Fetch error: response status is 404 /swagger/v1/swagger.json
```

## 原因
Traefik 代理剥离了 `/api/csharp` 路径前缀，但 Swagger UI 仍然尝试从错误的路径加载 JSON 文件。

## 解决方案

### 方法1: 重启 C# 后端容器（推荐）

1. **以管理员身份运行 PowerShell**
2. **导航到项目目录**:
   ```powershell
   cd "c:\Users\george-admin\Desktop\projects\create_project\playaround"
   ```
3. **重启 C# 后端**:
   ```powershell
   docker-compose stop backend-csharp
   docker-compose rm -f backend-csharp
   docker-compose build --no-cache backend-csharp
   docker-compose up -d backend-csharp
   ```

### 方法2: 使用提供的脚本

1. **右键点击 `restart-csharp-quick.bat`**
2. **选择 "以管理员身份运行"**
3. **等待脚本完成**

### 方法3: 完全重启所有服务

1. **以管理员身份运行**:
   ```powershell
   docker-compose down
   docker-compose up --build -d
   ```

## 验证修复

重启后，访问以下URL来验证：

- **Swagger UI**: https://localhost/api/csharp/
- **API健康检查**: https://localhost/api/csharp/api/health
- **Items API**: https://localhost/api/csharp/api/items

## 如果仍然有问题

### 1. 检查容器日志
```powershell
docker-compose logs backend-csharp
```

### 2. 直接访问容器
如果Traefik有问题，可以通过端口直接访问：
```powershell
# 添加端口映射到docker-compose.yml
# 在backend-csharp服务下添加：
# ports:
#   - "8082:80"
```
然后访问 `http://localhost:8082/`

### 3. 检查Traefik配置
访问 Traefik 仪表板: `http://localhost:8080`
确认C#后端服务正确注册。

## 技术细节

修复包括：
1. **配置 ForwardedHeaders** - 处理代理头部
2. **更新 Swagger 端点路径** - 使用相对路径
3. **添加服务器配置** - 为 Swagger JSON 添加正确的服务器URL

## 故障排除命令

```powershell
# 检查所有容器状态
docker-compose ps

# 查看C#后端日志
docker-compose logs -f backend-csharp

# 测试API端点
curl -k https://localhost/api/csharp/api/health

# 测试Swagger JSON
curl -k https://localhost/api/csharp/swagger/v1/swagger.json
```

## 需要帮助？

如果这些步骤都无法解决问题：
1. 确保 Docker Desktop 正在运行
2. 确保以管理员权限运行命令
3. 检查防火墙设置
4. 重启 Docker Desktop
