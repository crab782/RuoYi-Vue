# foodrecord

饮食记录项目：Vue 3 + Vite + Element Plus 前端，Spring Boot 4 + MySQL 8 后端。

## 本地启动

### 1. 初始化数据库

```bash
docker exec -i mysql8 mysql -uroot -p < sql/schema.sql
```

### 2. 启动后端（默认 8080）

后端配置放在 `backend/.env` 中（已被 git 忽略）。首次使用可从示例复制并填写数据库密码与 JWT 密钥：

```bash
cd backend
cp .env.example .env
# 编辑 .env 后启动
mvn spring-boot:run
```

变量说明见 `backend/.env.example` 和 `backend/README.md`。

### 3. 启动前端（默认 5173）

```bash
npm install
npm run dev
```

前端环境变量可复制项目根目录的 `.env.example` 为 `.env` 后修改：

```bash
cp .env.example .env
```

前端已移除 localStorage mock，所有数据通过 `/api/**` 请求真实后端。开发环境由 Vite 代理 `/api` 到 `http://localhost:8080`，可在根目录 `.env` 中配置：

```bash
VITE_API_PROXY_TARGET=http://localhost:8081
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
- 饮食和饮食记录按 `user_id` 隔离，每个用户只能访问自己的数据
- 数据库密码、JWT 密钥等敏感配置通过 `.env` 注入，不硬编码提交

## 目录说明

- `src/`：前端源码，接口封装在 `src/api/`，登录态在 `src/stores/auth.ts`
- `backend/`：Spring Boot 后端项目，`backend/.env.example` 为后端环境变量模板
- `.env.example`：前端环境变量模板
- `sql/schema.sql`：数据库建表脚本（`app_user`、`food`、`food_record`，数据表含 `user_id`）
