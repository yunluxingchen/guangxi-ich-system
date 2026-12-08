# 广西非物质文化遗产资源管理系统

基于 RuoYi-Vue 3.8.7 二次开发的广西非遗资源管理系统，面向自治区—市—县—乡镇多级文化管理部门，实现非遗项目申报、多级审核、传承人管理、数字展厅、活动报名与数据统计。

## 功能特性

- **非遗项目管理**：项目编号、类别、保护级别、批次、所属地域、民族、纹样类型、图文详情、封面与多媒体资源统一维护
- **多级审核状态机**：`草稿 → 乡镇初审 → 县级复审 → 市级终审 → 自治区发布 → 已归档`，任何一级驳回进入「已驳回」，修改后可重新提交；状态更新与审核日志在同一事务内落库
- **审核留痕**：独立审核记录表保存 `from_status`、`to_status`、`audit_by`、`audit_opinion`、`audit_time`，可还原项目完整流转时间线
- **传承人管理**：传承人档案、级别、关联项目与审核流转，并提供传承人个人工作台（个人中心 / 我的项目 / 活动参与）
- **数字展厅**：已发布项目的公开列表与详情页，支持按类别、级别、民族筛选，详情页聚合项目信息、多媒体、传承人与评论
- **活动与报名**：活动发布、公开列表、在线报名 / 取消 / 确认 / 签到
- **评论互动**：树形评论、点赞、评论审核
- **多媒体资源**：通过 `business_type + business_id` 多态关联，同一张资源表同时服务项目与传承人
- **数据统计**：概览、地区分布、类别占比、年度趋势、热门项目，前端使用 ECharts 渲染
- **权限体系**：RuoYi 原生 RBAC（菜单权限 + `@PreAuthorize` 按钮权限），内置超级管理员、非遗管理员、传承人、公众用户四类角色
- **地域数据权限（预留）**：已扩展 `sys_user` / `sys_dept` 的 `region_code`、角色「6-按地域」类型与 `RegionDataScopeAspect` 切面，当前版本默认未启用

### 角色与测试账号

| 账号 | 密码 | 角色 | 说明 |
|------|------|------|------|
| `admin` | `admin123` | 超级管理员 | 系统内置，拥有全部菜单 |
| `ichadmin` | `admin123` | 非遗管理员 | 项目管理、传承人、活动、审核 |
| `inheritor` | `admin123` | 非遗传承人 | 传承人工作台，管理本人项目 |
| `visitor` | `admin123` | 公众用户 | 数字展厅、活动报名、评论 |
| `gxadmin` | `admin123` | 非遗传承人 + 公众用户 | 多角色联调账号 |
| `public1` 等 | `admin123` | 公众用户 | 评论演示账号 |

> 以上账号与密码均取自初始化脚本内的真实数据，首次登录后建议修改。

## 环境要求

- JDK 8（`pom.xml` 中 `java.version=1.8`，JDK 11 亦可运行）
- MySQL 8.0+
- Redis 5.0+（登录态、验证码、字典缓存依赖 Redis）
- Node.js 16+（前端为 Vue CLI 4.4.6，Node 18 已验证可安装、构建与启动；Node 17+ 会自动关闭 gzip 预压缩以规避 OpenSSL 3 移除 md4 的问题）
- Maven 3.6+

## 安装

### 1. 克隆仓库

```bash
git clone https://github.com/yunluxingchen/guangxi-ich-system.git
cd guangxi-ich-system
```

### 2. 初始化数据库

仓库提供与开发环境一致的完整初始化脚本，包含表结构、菜单、角色权限，以及 22 个非遗项目、21 位传承人的演示数据：

```bash
mysql -uroot -p --default-character-set=utf8mb4 < sql/ry-vue-init.sql
```

脚本会创建数据库 `ry-vue`（字符集 `utf8mb4`）。`sql/` 目录下同时保留了 `ich_*.sql`、`fix_*.sql` 等历史脚本，用于理解表结构与增量修复，日常部署直接使用上面的初始化脚本即可。

### 3. 修改数据源

`RuoYi-Backend/ruoyi-admin/src/main/resources/application-druid.yml` 默认连接 `localhost:3306/ry-vue`，账号 `root/root`，请改为本机 MySQL 账号密码。

## 启动

### 后端

```bash
cd RuoYi-Backend
mvn clean package -DskipTests
java -jar ruoyi-admin/target/ruoyi-admin.jar
```

也可以在 IDEA 中直接运行 `ruoyi-admin` 模块的 `com.ruoyi.RuoYiApplication`。

后端默认地址：<http://localhost:8080>

### 前端

```bash
cd RuoYi-Backend/ruoyi-ui
npm install --registry=https://registry.npmmirror.com
npm run dev
```

前端默认地址：<http://localhost:80>，`VUE_APP_BASE_API=/dev-api` 由 `vue.config.js` 代理到 `http://localhost:8080`。企业内网或 npm 源较慢时，可保留上面的镜像参数。

## 配置

### 数据库与 Redis

- 数据源：`application-druid.yml` 中的 `master.url` / `username` / `password`
- Redis：`application.yml` 中的 `spring.redis`（默认 `localhost:6379`，无密码）
- 服务端口：`application.yml` 中的 `server.port`（默认 8080）

### 文件上传

`application.yml` 中的 `ruoyi.profile` 是上传根目录，默认 `D:/ruoyi/uploadPath`。首次运行前请确保目录存在，并按实际系统修改路径（Linux 示例：`/home/ruoyi/uploadPath`）。数据库中的 `/profile/upload/...` 文件地址即指向该目录，**演示用的图片与音视频文件体积较大，未包含在仓库中**。

### 前端代理与发布环境

开发环境在 `.env.development` 中配置 `VUE_APP_BASE_API = '/dev-api'`，代理目标在 `vue.config.js`；生产环境在 `.env.production` 中把接口前缀改为 `/prod-api`，与 Nginx 转发规则保持一致。

### 验证码

登录默认开启验证码，开关为 `sys_config` 中的 `sys.account.captchaEnabled`。修改后需清理 Redis 中 `sys_config:*` 缓存才会生效。

## 项目结构

```
RuoYi-Backend/
├── ruoyi-admin/                # 启动模块（application.yml / application-druid.yml）
├── ruoyi-common/               # 通用工具、注解与常量
├── ruoyi-framework/            # 安全、JWT、AOP、数据源等框架配置
├── ruoyi-system/               # 系统管理（用户、角色、菜单、字典）
├── ruoyi-quartz/               # 定时任务
├── ruoyi-generator/            # 代码生成器
├── ruoyi-ich/                  # 非遗业务模块
│   ├── controller/             # 项目、传承人、媒体、评论、活动、审核、统计接口
│   ├── domain/                 # 实体类
│   ├── mapper/                 # Mapper 接口
│   ├── service/                # 业务层（含多级审核状态机）
│   ├── aspect/                 # RegionDataScopeAspect（地域权限预留）
│   └── resources/mapper/ich/   # MyBatis XML
├── ruoyi-ui/                   # 前端（Vue2 + Element UI）
│   ├── src/api/ich/            # 非遗接口封装
│   ├── src/views/ich/          # 非遗相关页面（20+）
│   └── vue.config.js
└── sql/                        # 若依基础 SQL（ry_20231130.sql、quartz.sql）
sql/
└── ry-vue-init.sql             # 一键初始化脚本（表结构 + 菜单权限 + 演示数据）
```

## 技术栈

| 类别 | 技术 |
|------|------|
| 后端框架 | Spring Boot 2.5.15 + Spring Security + JWT |
| ORM | MyBatis（XML）+ MyBatis-Plus 注解 |
| 数据库 | MySQL 8.0 + Druid 连接池 |
| 缓存 | Redis（登录态、验证码、字典） |
| 前端框架 | Vue 2.6 + Vue Router 3 + Vuex 3 |
| UI 组件 | Element UI 2.15 |
| 图表 | ECharts 5.4 |
| 构建 | Maven / Vue CLI 4.4 |

## 开发规范

### 新增接口时

1. 在 `ruoyi-ich` 中新增 `domain` / `mapper` / `service` / `controller`，Mapper XML 放在 `resources/mapper/ich/`
2. 接口权限使用 `@PreAuthorize("@ss.hasPermi('ich:xxx:yyy')")`，**必须同步在 `sys_menu` 中注册权限标识并分配给角色**，否则按钮点击会返回 403 且前端没有提示
3. 前端在 `src/api/ich/` 增加接口封装、`src/views/ich/` 增加页面，并在「菜单管理」中配置路由组件路径

### 审核状态

项目状态常量集中在 `IchProjectServiceImpl`，流转为 `0 → 1 → 2 → 3 → 4 → 5`，`-1` 为已驳回。`submitProject` 只允许草稿 / 已驳回提交；`auditProject` 按「当前状态 + 审核结果」决定下一跳，两个方法均带 `@Transactional`，保证状态与审核日志原子落库。

### 数据库字符集

建库统一使用 `utf8mb4`（`utf8mb4_general_ci`），导入脚本时加 `--default-character-set=utf8mb4`，避免中文乱码。

## 部署

1. **打包前端**：`cd RuoYi-Backend/ruoyi-ui && npm run build:prod`，产物在 `dist/`
2. **打包后端**：`cd RuoYi-Backend && mvn clean package -DskipTests`，产物 `ruoyi-admin/target/ruoyi-admin.jar`
3. **Nginx**：托管 `dist/` 静态资源，并把 `/prod-api/` 反向代理到 `http://127.0.0.1:8080/`
4. **启动后端**：`nohup java -jar ruoyi-admin.jar > log.out 2>&1 &`

Nginx 配置示例：

```nginx
server {
    listen 80;
    server_name your-domain.com;

    location / {
        root /path/to/ruoyi-ui/dist;
        try_files $uri $uri/ /index.html;
    }

    location /prod-api/ {
        proxy_pass http://127.0.0.1:8080/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

## 常见问题

- **登录报错 / 验证码不显示**：确认 Redis 已启动，且 `sys.account.captchaEnabled` 与 Redis 中的缓存一致
- **前端 80 端口被占用**：修改 `vue.config.js` 中的 `port`，或使用 `npm run dev -- --port 8081`
- **页面图片不显示**：`/profile/upload/**` 由 `ruoyi.profile` 指向的目录提供，仓库未包含演示文件，重新上传即可
- **后端编译失败**：高版本 JDK 请切换到 JDK 8（或 11）后重新构建
- **前端报 `digital envelope routines::unsupported`**：`vue.config.js` 已针对 Node 17+ 关闭 gzip 预压缩，默认不会出现；若自行修改过该文件，可临时设置 `NODE_OPTIONS=--openssl-legacy-provider`（Windows：`set NODE_OPTIONS=...`）后重试

## License

MIT，详见 [LICENSE](LICENSE)。项目基于 [RuoYi-Vue](https://gitee.com/y_project/RuoYi-Vue)（MIT）二次开发。
