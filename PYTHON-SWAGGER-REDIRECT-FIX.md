# Python Backend Swagger 路径重定向修復

## 🚨 問題描述
Swagger UI 在載入 OpenAPI 規格時發生 `net::ERR_TOO_MANY_REDIRECTS` 錯誤：
```
GET https://localhost/openapi.json net::ERR_TOO_MANY_REDIRECTS
```

## 🔍 根本原因分析
1. **路径剥离冲突**: Traefik 剥离 `/api/python` 前缀后，后端实际收到的是 `/openapi.json` 请求
2. **静态路径配置**: Swagger UI 配置了固定的 OpenAPI URL，无法适应不同的访问方式
3. **代理检测缺失**: 无法区分直接访问和代理访问，导致路径配置错误

## ✅ 修復方案
修改 `backend/app/main.py` 中的 `/docs` 路由，實現智能路徑檢測：

```python
@app.get("/docs", include_in_schema=False)
async def custom_swagger_ui_html(request: Request):
    # 检测是否通过代理访问
    host = request.headers.get("host", "")
    x_forwarded_host = request.headers.get("x-forwarded-host", "")
    
    if x_forwarded_host or "localhost" in host and not ("8083" in host):
        # 通过Traefik代理访问，使用完整路径
        openapi_url = "/api/python/openapi.json"
    else:
        # 直接访问（如localhost:8083），使用相对路径
        openapi_url = "/openapi.json"
    
    return get_swagger_ui_html(
        openapi_url=openapi_url,
        title=f"{app.title} - Swagger UI",
    )
```

## 🎯 修復邏輯說明
1. **代理访问检测**: 通过 `x-forwarded-host` 头或端口号判断访问方式
2. **动态路径配置**: 根据访问方式选择正确的 OpenAPI URL
3. **双模式支持**: 
   - 代理访问: 使用 `/api/python/openapi.json`
   - 直接访问: 使用 `/openapi.json`

## 🌐 访问方式
1. **直接访问**: `http://localhost:8083/docs` ✅
2. **代理访问**: `https://localhost/api/python/docs` ✅ (修复后)

## 🔄 重启服务应用修复
```powershell
# 以管理员身份运行
.\restart-python-backend.bat
```

## 📊 測試驗證
修复后测试两种访问方式的 Swagger 文档都能正常加载，无重定向错误。
