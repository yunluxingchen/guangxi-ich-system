# 广西非物质文化遗产资源管理系统

基于 **RuoYi-Vue2**（Spring Boot + Vue2 + Element UI）扩展的广西非遗资源管理系统，实现非遗项目的数字化管理、多级审核、角色权限（RBAC）、数字展厅、传承人管理、活动报名、评论互动与数据统计。

## 技术栈

### 后端

- Spring Boot 2.5.x
- Spring Security + JWT
- MyBatis / MyBatis-Plus
- Redis
- MySQL 8.0
- Druid 数据源

### 前端（`ruoyi-ui`）

- Vue 2.x + Vue Router + Vuex
- Element UI
- Axios
- ECharts

> 说明：本仓库前端为 **Vue CLI + Element UI**，与若依 Vue3 + Element Plus 版本不同；启动命令为 `npm run dev`（`vue-cli-service serve`）。

## 项目结构

```
ruoyi-ich/                          # 非遗业务模块
├── src/main/java/com/ruoyi/ich/
│   ├── controller/                 # REST 接口
│   │   ├── IchProjectController.java      # 非遗项目
│   │   ├── IchInheritorController.java    # 传承人
│   │   ├── IchMediaResourceController.java# 多媒体资源
│   │   ├── IchCommentController.java      # 评论
│   │   ├── IchActivityController.java     # 活动与报名
│   │   ├── IchAuditRecordController.java  # 审核记录
│   │   └── IchStatisticsController.java    # 数据统计
│   ├── domain/                     # 实体类
│   ├── mapper/                     # Mapper 接口
│   └── service/                    # 业务层
└── src/main/resources/mapper/ich/  # MyBatis XML

ruoyi-ui/                           # 管理端 + 路由内嵌页面
├── src/views/ich/                  # 非遗相关页面
├── src/api/ich/                    # 前端 API 封装
└── .env.development                # 开发环境变量（含 VUE_APP_TITLE 等）

sql/
├── ry_20231130.sql                 # 若依基础库（示例）
└── quartz.sql                      # 定时任务表（可选）
```

## 快速开始

### 1. 环境准备

- JDK 8 或 17（与项目 `pom.xml` 中配置一致）
- MySQL 8.0+
- Redis 5.0+
- Node.js 14+（建议 16）
- Maven 3.6+

### 2. 数据库

当前开发环境默认库名为 **`ry-vue`**（见 `ruoyi-admin/src/main/resources/application-druid.yml`）。

```bash
# 按实际脚本导入（库名与脚本内一致即可）
mysql -u root -p < sql/你的初始化脚本.sql
```

### 3. 后端配置

编辑 `ruoyi-admin/src/main/resources/application-druid.yml` 中的数据源与 Redis，例如：

```yaml
url: jdbc:mysql://localhost:3306/ry-vue?useUnicode=true&characterEncoding=utf8&...
username: root
password: 你的密码
```

### 4. 启动后端

```bash
cd ruoyi-admin
mvn spring-boot:run
# 或
java -jar target/ruoyi-admin.jar
```

默认后端地址：`http://localhost:8080`

### 5. 前端配置

编辑 `ruoyi-ui/.env.development`，将 `VUE_APP_BASE_API` 指向后端（若依默认多为 `/dev-api`，由 `vue.config.js` 代理到 8080）。

```bash
cd ruoyi-ui
npm install
npm run dev
```

### 6. 验证码

登录依赖验证码时，需保证 Redis 可用；`sys_config` 中 `sys.account.captchaEnabled` 可控制是否开启验证码（修改后建议清理 Redis 中对应 `sys_config:*` 缓存）。

## 核心功能说明

### 1. 角色与权限（与数据库 `sys_role` 对应）

| role_id | 角色名称     | 说明           |
|---------|--------------|----------------|
| 1       | 超级管理员   | 全量菜单与权限 |
| 100     | 非遗管理员   | 业务管理、审核等 |
| 101     | 非遗传承人   | 个人中心、关联项目等 |
| 102     | 公众用户     | 数字展厅、活动、评论等 |

### 2. 多级审核

非遗项目等业务支持多级状态流转（草稿 → 各级审核 → 发布等），详见业务代码与字典配置。

### 3. 数字展厅

- 公开列表：`GET /ich/project/public/list`
- 公开详情：`GET /ich/project/public/detail/{projectId}`（含媒体、传承人列表等）
- 前端路由：`/exhibition`、`/exhibition/detail/:projectId` 等

### 4. 数据统计（`ich_project` 真实数据驱动）

- **地区分布**：按市级聚合展示，避免市与下辖区县重复统计；脏数据需在库中规范 `region_name` / `region_code`。
- **类别占比**：按 `project_category` 聚合。
- **年度趋势**：按项目 `create_time` 年份统计；前端展示「新增 + 累计」组合图，多年份更直观。
- **热门项目**：按已发布项目浏览量排序。

## 默认账号（以当前库 `ry-vue` 中 `sys_user` 为准）

以下账号均为 **`del_flag = 0` 且 `status = 0` 的正常用户**。密码与若依演示环境一致时多为 **`admin123`**（以你库中实际 `sys_user.password` 为准；若无法登录请用管理员重置密码）。

| 账号 | 密码（默认） | 角色（role_id） | 说明 |
|------|----------------|-----------------|------|
| admin | admin123 | 1 超级管理员 | 系统内置 |
| ry | admin123 | 2 普通角色 | 系统内置 |
| ichadmin | admin123 | 100 非遗管理员 | 非遗业务管理员测试账号 |
| inheritor | admin123 | 101 非遗传承人 | 传承人测试账号 |
| visitor | admin123 | 102 公众用户 | 公众用户测试账号 |
| gxadmin | admin123 | 101、102（多角色） | 同时绑定传承人 + 公众，用于联调 |
| public1 | admin123 | 102 公众用户 | 公众测试账号 |
| tourist_xiaowei 等 | 同 public1 加密结果 | 102 公众用户 | 评论演示用游客账号（小薇、阿明、莲花等） |

> **地域说明**：当前库中上述用户的 `region_code` 多为 **NULL**；若启用「按地域」数据权限，请在用户/部门管理中补全地域编码。  
> 若你的库中仍保留 `gxadmin` / `gladmin` / `ysadmin` 等旧脚本账号，以实际 `sys_user` 查询结果为准追加到上表即可。

## API 接口（`/ich/*`，均需携带 Token，除特别注明匿名/白名单外）

若依全局前缀一般为 **`/prod-api` 或 `/dev-api`**，下表为 **Controller 映射路径**（不含前缀）。

### 非遗项目 `IchProjectController` → `/ich/project`

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/list` | 分页查询项目（需权限） |
| POST | `/export` | 导出 |
| GET | `/{projectId}` | 管理端项目详情 |
| POST | `/` | 新增 |
| PUT | `/` | 修改 |
| DELETE | `/{projectIds}` | 删除 |
| PUT | `/submit/{projectId}` | 提交审核 |
| PUT | `/audit` | 审核 |
| GET | `/public/list` | 公开列表（已发布等条件由服务端过滤） |
| GET | `/public/detail/{projectId}` | 公开详情（含媒体、传承人列表等） |
| GET | `/hot/{limit}` | 热门项目 |

### 传承人 `IchInheritorController` → `/ich/inheritor`

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/list` | 分页列表 |
| POST | `/export` | 导出 |
| GET | `/my` | 当前登录用户关联的传承人档案 |
| GET | `/project/{projectId}` | 按项目查传承人 |
| GET | `/{inheritorId}` | 详情 |
| POST | `/` | 新增 |
| PUT | `/` | 修改 |
| DELETE | `/{inheritorIds}` | 删除 |
| PUT | `/submit/{inheritorId}` | 提交审核 |
| PUT | `/audit` | 审核 |
| GET | `/public/list` | 公开列表 |
| GET | `/public/detail/{inheritorId}` | 公开详情 |

### 多媒体 `IchMediaResourceController` → `/ich/media`

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/list` | 列表 |
| GET | `/business` | 按业务类型与业务 ID 查询 |
| GET | `/{resourceId}` | 详情 |
| POST | `/` | 新增 |
| PUT | `/` | 修改 |
| DELETE | `/{resourceIds}` | 删除 |

### 评论 `IchCommentController` → `/ich/comment`

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/list` | 管理端评论列表（需 `ich:comment:list`） |
| GET | `/my` | 我的评论 |
| GET | `/tree/{projectId}` | 某项目评论树（展厅详情使用） |
| POST | `/` | 发表评论 |
| PUT | `/` | 修改（需权限） |
| DELETE | `/{commentIds}` | 删除（需权限） |
| PUT | `/like/{commentId}` | 点赞 |
| PUT | `/audit/{commentId}/{status}` | 审核（需权限） |
| GET | `/pending` | 待审核列表（需权限） |

### 活动与报名 `IchActivityController` → `/ich/activity`

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/list` | 活动列表 |
| POST | `/export` | 导出 |
| GET | `/{activityId}` | 活动详情 |
| POST | `/` | 新增 |
| PUT | `/` | 修改 |
| DELETE | `/{activityIds}` | 删除 |
| GET | `/public/list` | 公开活动列表 |
| GET | `/public/detail/{activityId}` | 公开活动详情 |
| POST | `/signup` | 报名 |
| PUT | `/signup/cancel/{signupId}` | 取消报名 |
| GET | `/signup/list/{activityId}` | 某活动报名列表 |
| GET | `/signup/my` | 我的报名 |
| PUT | `/signup/confirm/{signupId}` | 确认 |
| PUT | `/signup/checkin/{signupId}` | 签到 |

### 审核记录 `IchAuditRecordController` → `/ich/audit`

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/list` | 列表 |
| GET | `/my` | 与当前用户相关的审核记录 |
| GET | `/business` | 按业务查询 |
| GET | `/{recordId}` | 详情 |
| DELETE | `/{recordIds}` | 删除 |

### 数据统计 `IchStatisticsController` → `/ich/statistics`

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/overview` | 概览（项目数、发布数等） |
| GET | `/byRegion` | 按地区统计 |
| GET | `/byCategory` | 按类别统计 |
| GET | `/byYear` | 按创建年份统计 |
| GET | `/hotProjects` | 热门项目 |

> 权限：统计接口在业务中已对登录用户开放（便于传承人、公众等角色查看数据大屏）；其它写操作接口仍以 `@PreAuthorize` 与菜单权限为准。

## 部署说明

### 生产环境

1. **前端打包**

```bash
cd ruoyi-ui
npm run build:prod
```

2. **后端打包**

```bash
mvn clean package -DskipTests
```

3. 将 `ruoyi-admin/target/ruoyi-admin.jar` 与 `ruoyi-ui/dist` 部署到服务器，Nginx 将静态资源与 `/prod-api`（或你配置的前缀）反向代理到 Spring Boot。

## 开发扩展

1. 在 `ruoyi-ich` 中新增实体、Mapper、Service、Controller。  
2. 在 `ruoyi-ui` 中新增 `api` 与 `views`。  
3. 菜单与权限在 **`sys_menu` / `sys_role_menu`** 中配置（或通过若依「菜单管理」维护）。

## 许可证

MIT License

## 联系方式

如有问题，请提交 Issue 或联系项目维护者。
