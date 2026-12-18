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

## 启动

```bash
cd backend
mvn spring-boot:run
```

或打包运行：

```bash
mvn -DskipTests package
java -jar target/foodrecord-backend-0.0.1-SNAPSHOT.jar
```

## 接口

统一使用 JSON；错误响应为 `{ "message": "..." }`。ID 统一以字符串返回。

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
