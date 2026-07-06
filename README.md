# 智慧物业管理系统后端 (PMS Backend)

基于 **RuoYi-Vue** 框架开发的智慧物业管理系统后端服务。

## 📋 项目简介

PMS（Property Management System）是一套完整的物业管理解决方案，涵盖资产管理、业主管理、收费管理、停车管理、办公自动化等核心业务模块。

### 功能模块

| 模块 | 说明 |
|------|------|
| 🏠 资产管理 | 楼栋、房屋、楼块管理 |
| 👤 业主管理 | 业主信息、住户档案 |
| 💰 收费管理 | 合同、费用项、账单、预存、押金、临时收费 |
| 🚗 停车管理 | 车辆、道闸、设备、收费标准、进出记录 |
| 📝 办公自动化 | 投诉管理、报修管理 |
| 📊 统计分析 | 业务数据统计与可视化 |
| ⚙️ 系统管理 | 用户、角色、菜单、部门、字典、配置 |
| 🔧 开发工具 | 代码生成器、Swagger API 文档 |

## 🛠️ 技术栈

**后端：**

| 技术 | 版本 | 说明 |
|------|------|------|
| Java | 8 | 运行环境 |
| Spring Boot | 2.5.15 | 应用框架 |
| MyBatis | - | ORM 框架 |
| MySQL | 5.7+ | 数据库 |
| Redis | - | 缓存 |
| Druid | 1.2.20 | 数据库连接池 |
| Spring Security + JWT | - | 安全认证 |
| Swagger | 3.0.0 | API 文档 |
| Quartz | - | 定时任务 |
| Hutool | 5.8.23 | 工具库 |
| Alipay SDK | 4.35.79 | 支付宝支付 |

**前端：**

| 技术 | 版本 | 说明 |
|------|------|------|
| Vue | 2.6.12 | 渐进式 JavaScript 框架 |
| Vue Router | 3.4.9 | 路由管理 |
| Vuex | 3.6.0 | 状态管理 |
| Element UI | 2.15.14 | UI 组件库 |
| Axios | 0.24.0 | HTTP 请求 |
| ECharts | 5.4.0 | 数据可视化 |
| Vue CLI | 4.4.6 | 构建工具 |

## 📁 项目结构

```
pms/
├── pms-ui/             # 前端项目（Vue 2 + Element UI）
│   ├── src/            # Vue 源码
│   ├── public/         # 静态资源
│   └── vue.config.js   # Vue CLI 配置
├── pms-admin/          # Web 启动模块（主入口）
├── pms-framework/      # 框架核心（Web容器、AOP、Druid）
├── pms-system/         # 系统模块（用户、角色、菜单等）
├── pms-common/         # 公共模块（工具类、安全、Redis）
├── pms-asset/          # 资产管理模块
├── pms-owner/          # 业主管理模块
├── pms-pay/            # 收费管理模块
├── pms-park/           # 停车管理模块
├── pms-oa/             # 办公自动化模块
├── pms-stat/           # 统计分析模块
├── pms-quartz/         # 定时任务模块
├── pms-generator/      # 代码生成器模块
├── pms-poi/            # Excel 工具模块
├── pms-alipay-demo/    # 支付宝支付示例
├── sql/                # 数据库脚本
│   └── pms.sql         # 完整建表语句 + 初始数据
└── bin/                # 启动脚本
    ├── run.bat         # 启动
    ├── package.bat     # 打包
    └── clean.bat       # 清理
```

## 🚀 快速开始

### 环境要求

**后端：**
- **JDK:** 1.8+
- **Maven:** 3.6+
- **MySQL:** 5.7+
- **Redis:** 5.0+

**前端：**
- **Node.js:** 8.9+
- **npm:** 3.0+

### 1. 克隆项目

```bash
git clone https://github.com/CodePoet521/pms.git
cd pms
```

### 2. 创建数据库

```bash
# 登录 MySQL
mysql -u root -p

# 创建数据库
CREATE DATABASE pms DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

# 导入数据（包含表结构和初始数据）
mysql -u root -p pms < sql/pms.sql
```

### 3. 修改配置

编辑 `pms-admin/src/main/resources/` 下的配置文件：

**application-druid.yml** - 数据库配置：
```yaml
spring:
  datasource:
    druid:
      master:
        url: jdbc:mysql://localhost:3306/pms?useUnicode=true&characterEncoding=utf8&zeroDateTimeBehavior=convertToNull&useSSL=true&serverTimezone=GMT%2B8
        username: root
        password: 123456  # 修改为你的密码
```

**application.yml** - Redis 配置：
```yaml
spring:
  redis:
    host: localhost
    port: 6379
    password:  # 如有密码请填写
```

### 4. 编译运行

```bash
# 方式一：Maven 命令
mvn clean package -DskipTests
java -jar pms-admin/target/pms-admin.jar

# 方式二：IDEA 直接运行
# 运行 pms-admin 模块下的 RuoYiApplication.java
```

### 5. 启动前端

```bash
cd pms-ui

# 安装依赖
npm install

# 开发模式运行
npm run dev
```

### 6. 访问

- **前端页面:** http://localhost:80（默认端口）
- **后端服务:** http://localhost:8080
- **Swagger 文档:** http://localhost:8080/swagger-ui/
- **默认账号:** admin / admin123

## 📝 数据库表结构

系统共包含 **44 张表**，涵盖以下业务域：

| 业务域 | 表前缀 | 表数量 |
|--------|--------|--------|
| 系统管理 | sys_ | 17 |
| 收费管理 | pay_ | 10 |
| 停车管理 | park_ | 6 |
| 资产管理 | asset_ | 3 |
| 业主管理 | owner_ | 1 |
| 办公自动化 | oa_ | 2 |
| 代码生成 | gen_ | 2 |
| 定时任务 | qrtz_ | 3 |

## 📄 许可证

本项目基于 [MIT License](LICENSE) 开源。
