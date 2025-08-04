# Backend C# - ASP.NET Core Web API

这是一个基于ASP.NET Core 8.0的Web API服务，作为多语言后端架构的一部分。

## 功能特性

- ✅ ASP.NET Core 8.0 Web API
- ✅ Entity Framework Core 与 PostgreSQL
- ✅ Swagger/OpenAPI 文档
- ✅ CRUD 操作示例 (Items)
- ✅ 健康检查端点
- ✅ Docker 容器化
- ✅ Traefik 路由配置

## API 端点

### 健康检查
- `GET /api/health` - 服务健康状态

### Items API
- `GET /api/items` - 获取所有项目
- `GET /api/items/{id}` - 获取特定项目
- `POST /api/items` - 创建新项目
- `PUT /api/items/{id}` - 更新项目
- `DELETE /api/items/{id}` - 删除项目

## 路由配置

在Traefik配置中，C#后端通过以下路径访问：
- 开发环境: `https://your-domain.com/api/csharp/*`
- 直接访问: `http://localhost:8081/api/*`

## 数据库

使用Entity Framework Core连接到共享的PostgreSQL数据库。数据库连接通过环境变量配置。

## 开发

### 本地开发
```bash
cd backend-csharp
dotnet restore
dotnet run
```

### Docker开发
```bash
docker-compose up backend-csharp
```

## API 文档

启动服务后，可以通过以下地址访问Swagger文档：
- 容器内: `http://backend-csharp/`
- 通过Traefik: `https://your-domain.com/api/csharp/`

## 环境变量

- `POSTGRES_DB` - 数据库名称
- `POSTGRES_USER` - 数据库用户名
- `POSTGRES_PASSWORD` - 数据库密码
- `ASPNETCORE_ENVIRONMENT` - ASP.NET Core 环境 (Development/Production)

## 项目结构

```
backend-csharp/
├── Controllers/         # API 控制器
├── Data/               # 数据库上下文
├── Models/             # 数据模型和DTOs
├── Services/           # 业务逻辑服务
├── Program.cs          # 应用程序入口点
├── appsettings.json    # 配置文件
└── Dockerfile          # Docker配置
```
