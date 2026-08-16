# 广西非物质文化遗产资源管理系统

基于 RuoYi-Vue3 框架开发的广西非遗资源管理系统，实现非遗项目的数字化管理、多级审核、权限控制、互动展示与数据统计。

## 技术栈

### 后端
- Spring Boot 2.7.x
- Spring Security
- MyBatis-Plus
- JWT
- Redis
- MySQL 8.0

### 前端
- Vue3 (Composition API)
- Vue Router
- Pinia
- Element Plus
- ECharts
- Axios

## 项目结构

```
ruoyi-ich/                          # 后端模块
├── src/main/java/com/ruoyi/ich/
│   ├── aspect/                     # 数据权限拦截器
│   │   └── RegionDataScopeAspect.java
│   ├── controller/                 # 控制器
│   │   ├── IchProjectController.java
│   │   └── IchStatisticsController.java
│   ├── domain/                     # 实体类
│   │   ├── IchProject.java
│   │   ├── IchInheritor.java
│   │   ├── IchAuditRecord.java
│   │   ├── IchMediaResource.java
│   │   ├── IchComment.java
│   │   ├── IchActivity.java
│   │   └── IchActivitySignup.java
│   ├── mapper/                     # Mapper接口
│   │   ├── IchProjectMapper.java
│   │   └── ...
│   └── service/                    # Service接口和实现
│       ├── IIchProjectService.java
│       └── impl/
│           └── IchProjectServiceImpl.java
└── src/main/resources/mapper/ich/  # Mapper XML

ruoyi-ui/                           # 前端模块
├── src/views/ich/
│   ├── project/
│   │   └── index.vue               # 项目管理页面
│   ├── exhibition/
│   │   ├── projects.vue            # 数字展厅列表
│   │   └── detail.vue              # 项目详情页
│   └── statistics/
│       └── index.vue               # 统计页面
└── src/api/ich/
    ├── project.js
    └── statistics.js

sql/
└── ich_system.sql                  # 数据库脚本
```

## 快速开始

### 1. 环境准备

- JDK 1.8+
- MySQL 8.0+
- Redis 5.0+
- Node.js 16+
- Maven 3.6+

### 2. 数据库初始化

```bash
# 创建数据库并执行脚本
mysql -u root -p < sql/ich_system.sql
```

### 3. 后端配置

编辑 `ruoyi-admin/src/main/resources/application.yml`:

```yaml
# 数据源配置
spring:
  datasource:
    type: com.alibaba.druid.pool.DruidDataSource
    driverClassName: com.mysql.cj.jdbc.Driver
    druid:
      master:
        url: jdbc:mysql://localhost:3306/guangxi_ich?useUnicode=true&characterEncoding=utf8&zeroDateTimeBehavior=convertToNull&useSSL=true&serverTimezone=GMT%2B8
        username: root
        password: your_password

  # Redis配置
  redis:
    host: localhost
    port: 6379
    password: 
    database: 0

# 文件上传配置
ruoyi:
  profile: D:/ruoyi/uploadPath
```

### 4. 启动后端

```bash
# 进入后端目录
cd ruoyi-admin

# 编译运行
mvn spring-boot:run
```

后端服务默认运行在 http://localhost:8080

### 5. 前端配置

编辑 `ruoyi-ui/.env.development`:

```env
VITE_APP_BASE_API = '/dev-api'
```

编辑 `ruoyi-ui/vite.config.js` 配置代理:

```javascript
server: {
  proxy: {
    '/dev-api': {
      target: 'http://localhost:8080',
      changeOrigin: true,
      rewrite: (path) => path.replace(/^\/dev-api/, '')
    }
  }
}
```

### 6. 启动前端

```bash
# 进入前端目录
cd ruoyi-ui

# 安装依赖
npm install

# 启动开发服务器
npm run dev
```

前端服务默认运行在 http://localhost:80

## 核心功能说明

### 1. 地域数据权限

系统实现了基于 `region_code` 的数据权限隔离：

- 用户表增加 `region_code` 字段
- 角色数据权限类型增加 "6-按地域"
- `RegionDataScopeAspect` 拦截器自动拼接地域查询条件
- 上级管理员可查看下级所有数据

### 2. 多级审核流程

项目审核状态流转：
```
草稿 → 乡镇初审 → 县级复审 → 市级终审 → 自治区发布 → 已归档
```

支持驳回操作，驳回后可重新编辑提交。

### 3. 广西特色字段

- **所属民族**：壮族、瑶族、苗族、侗族等12个民族
- **纹样类型**：壮锦纹样、铜鼓纹样、刺绣纹样等
- **四级地域**：自治区-市-县-乡联动选择
- **保护级别**：国家级、自治区级、市级、县级

### 4. 数字展厅

- 卡片式展示已发布项目
- 支持按类别、级别、民族筛选
- 详情页包含图文、音视频展示
- 在线评论互动功能

### 5. 数据统计

- 广西各市非遗项目分布柱状图
- 非遗类别占比饼图
- 年度申报趋势折线图
- 热门项目访问排行榜

## 默认账号

| 账号 | 密码 | 角色 | 地域 |
|------|------|------|------|
| gxadmin | admin123 | 自治区管理员 | 450000 |
| gladmin | admin123 | 市级管理员 | 450300 |
| ysadmin | admin123 | 县级管理员 | 450321 |
| inheritor1 | admin123 | 传承人 | 450321 |
| public1 | admin123 | 公众用户 | 450321 |

## API接口

### 非遗项目接口

- `GET /ich/project/list` - 查询项目列表
- `GET /ich/project/{id}` - 获取项目详情
- `POST /ich/project` - 新增项目
- `PUT /ich/project` - 修改项目
- `DELETE /ich/project/{ids}` - 删除项目
- `PUT /ich/project/submit/{id}` - 提交审核
- `PUT /ich/project/audit` - 审核项目
- `GET /ich/project/public/list` - 公开项目列表
- `GET /ich/project/public/detail/{id}` - 公开项目详情

### 统计接口

- `GET /ich/statistics/overview` - 统计概览
- `GET /ich/statistics/byRegion` - 按地区统计
- `GET /ich/statistics/byCategory` - 按类别统计
- `GET /ich/statistics/byYear` - 按年份统计
- `GET /ich/statistics/hotProjects` - 热门项目

## 部署说明

### 生产环境部署

1. **打包前端**
```bash
cd ruoyi-ui
npm run build:prod
```

2. **打包后端**
```bash
cd ruoyi-admin
mvn clean package
```

3. **部署到服务器**
- 将 `ruoyi-admin/target/ruoyi-admin.jar` 上传到服务器
- 将 `ruoyi-ui/dist` 目录上传到服务器
- 配置 Nginx 反向代理

4. **Nginx配置示例**
```nginx
server {
    listen 80;
    server_name your-domain.com;

    location / {
        root /path/to/ruoyi-ui/dist;
        try_files $uri $uri/ /index.html;
    }

    location /prod-api/ {
        proxy_pass http://localhost:8080/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

5. **启动后端服务**
```bash
nohup java -jar ruoyi-admin.jar > log.out 2>&1 &
```

## 开发文档

### 添加新模块

1. 在 `ruoyi-ich` 模块中创建实体类
2. 创建 Mapper 接口和 XML
3. 创建 Service 接口和实现
4. 创建 Controller
5. 在前端创建对应的 API 和页面

### 数据权限使用

在 Controller 方法上添加 `@DataScope` 注解：

```java
@DataScope(deptAlias = "d")
@GetMapping("/list")
public TableDataInfo list(IchProject ichProject) {
    // 会自动根据用户地域编码过滤数据
}
```

## 许可证

MIT License

## 联系方式

如有问题，请提交 Issue 或联系项目维护者。
