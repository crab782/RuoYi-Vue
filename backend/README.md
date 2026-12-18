# foodrecord-backend

饮食记录项目后端，基于 **JDK 25 + Spring Boot 4.1.4 + Spring Web MVC + Spring Data JPA + MySQL 8**。

## 运行前准备

1. 初始化数据库（在仓库根目录执行）：

   ```bash
   docker exec -i mysql8 mysql -uroot -p123456 < sql/schema.sql
   ```

2. 默认配置（可用环境变量覆盖）：

   | 环境变量 | 默认值 |
   | --- | --- |
   | `SERVER_PORT` | `8080` |
   | `DB_URL` | `jdbc:mysql://localhost:3306/foodrecord?...` |
   | `DB_USERNAME` | `root` |
   | `DB_PASSWORD` | `123456` |
   | `AUTH_SECRET` | 无默认值，必须通过环境变量提供（JWT 签名密钥，至少 32 字节，请勿提交到仓库） |
   | `AUTH_EXPIRE_HOURS` | `168` |

## 启动

```bash
cd backend
export AUTH_SECRET="$(openssl rand -base64 48)"
mvn spring-boot:run
```

或打包运行：

```bash
mvn -DskipTests package
java -jar target/foodrecord-backend-0.0.1-SNAPSHOT.jar
```

## 接口

统一使用 JSON；错误响应为 `{ "message": "..." }`。ID 统一以字符串返回。

除 `/api/auth/login`、`/api/auth/register` 外，所有 `/api/**` 接口都需要携带请求头：

```
Authorization: Bearer <token>
```

### 认证 `/api/auth`

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| POST | `/api/auth/register` | 注册，成功后直接返回 token 和用户信息 |
| POST | `/api/auth/login` | 登录 |
| GET | `/api/auth/me` | 获取当前登录用户（需要 token） |

请求体（注册 / 登录）：

```json
{
  "username": "tester",
  "password": "secret123"
}
```

- 账号 3-30 个字符，不能包含空格；密码 6-64 个字符
- 密码使用 **BCrypt** 加密后存入 `app_user.password`，不会保存或返回明文
- 返回示例：

```json
{
  "token": "eyJhbGciOiJIUzI1NiJ9...",
  "user": { "id": "1", "username": "tester" }
}
```

- token 为 JWT，默认有效期 168 小时，可通过 `AUTH_EXPIRE_HOURS` 环境变量调整
- 签名密钥通过 `AUTH_SECRET` 环境变量配置，必须显式提供且至少 32 字节，不要写入代码或提交到仓库

### 饮食 `/api/foods`

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| GET | `/api/foods?keyword=&type=` | 列表，支持名称模糊搜索、类型筛选（`takeout` / `cooking`） |
| GET | `/api/foods/{id}` | 详情 |
| POST | `/api/foods` | 新增 |
| PUT | `/api/foods/{id}` | 修改 |

请求体：

```json
{
  "name": "黄焖鸡米饭",
  "type": "takeout",
  "price": 26.50,
  "carbs": 65.2,
  "fat": 18.5,
  "protein": 28.3
}
```

### 饮食记录 `/api/records`

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| GET | `/api/records` | 列表，按日期倒序、时段顺序排列 |
| GET | `/api/records/{id}` | 详情 |
| POST | `/api/records` | 单条新增 |
| POST | `/api/records/batch` | 批量新增（请求体为记录数组，供「快速记录」使用） |
| PUT | `/api/records/{id}` | 修改 |

请求体：

```json
{
  "date": "2026-12-18",
  "period": "lunch",
  "foodId": "1",
  "amount": 26.50
}
```

- `period`：`breakfast` / `lunch` / `dinner` / `lateNight`
- 后端会根据 `foodId` 自动写入饮食名称快照，忽略前端传入的名称
- 同一饮食同一天同一时段允许多条记录

### 统计 `/api/stats`

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| GET | `/api/stats/daily-calories?startDate=&endDate=` | 每日摄入热量汇总，日期格式 `YYYY-MM-DD`，范围最多 366 天 |

- 每条记录按一份饮食计算热量：`碳水 × 4 + 蛋白质 × 4 + 脂肪 × 9`（千卡）
- 返回范围内每一天（无记录的日期热量为 `0.0`）：

```json
[
  { "date": "2026-12-17", "calories": 0.0 },
  { "date": "2026-12-18", "calories": 540.5 }
]
```

### 其他

- `/api/**` 已开启 CORS，允许任意来源跨域访问（开发阶段）
