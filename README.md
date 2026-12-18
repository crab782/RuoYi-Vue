# foodrecord

饮食记录项目：Vue 3 + Vite + Element Plus 前端，Spring Boot 4 + MySQL 8 后端。

## 本地启动

### 1. 初始化数据库

```bash
docker exec -i mysql8 mysql -uroot -p123456 < sql/schema.sql
```

### 2. 启动后端（默认 8080）

```bash
cd backend
mvn spring-boot:run
```

### 3. 启动前端（默认 5173）

```bash
npm install
npm run dev
```

前端已移除 localStorage mock，所有数据通过 `/api/**` 请求真实后端。开发环境由 Vite 代理 `/api` 到 `http://localhost:8080`，可用环境变量覆盖：

```bash
VITE_API_PROXY_TARGET=http://localhost:8081 npm run dev
```

如果前端与后端分开部署，可在构建时指定后端地址：

```bash
VITE_API_BASE_URL=http://192.168.1.100:8080 npm run build
```

## 构建

```bash
npm run build
```

## 功能

- 登录 / 注册 / 用户中心（JWT 登录态，密码由后端 BCrypt 加密存储）
- 未登录访问业务页面会自动跳转到登录页，登录后返回原页面
- 所有数据通过 `/api/**` 请求真实后端，开发环境由 Vite 代理 `/api` 到 `http://localhost:8080`

## 目录说明

- `src/`：前端源码，接口封装在 `src/api/`，登录态在 `src/stores/auth.ts`
- `backend/`：Spring Boot 后端项目
- `sql/schema.sql`：数据库建表脚本（含 `app_user` 用户表）
