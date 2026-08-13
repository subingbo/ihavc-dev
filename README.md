<p align="center">
	<img alt="logo" src="https://oscimg.oschina.net/oscnet/up-d3d0a9303e11d522a06cd263f3079027715.png">
</p>
<h1 align="center" style="margin: 30px 0 30px; font-weight: bold;">IHAVC-DEV</h1>
<h4 align="center">基于SpringBoot+Vue前后端分离的Java快速开发框架</h4>
<p align="center">
	<a href="https://gitee.com/y_project/RuoYi-Vue/stargazers"><img src="https://gitee.com/y_project/RuoYi-Vue/badge/star.svg?theme=dark"></a>
	<a href="https://gitee.com/y_project/RuoYi-Vue"><img src="https://img.shields.io/badge/RuoYi-v3.9.0-brightgreen.svg"></a>
	<a href="https://gitee.com/y_project/RuoYi-Vue/blob/master/LICENSE"><img src="https://img.shields.io/github/license/mashape/apistatus.svg"></a>
</p>

## 平台简介

若依是一套全部开源的快速开发平台，毫无保留给个人及企业免费使用。

* 前端采用Vue、Element UI。
* 后端采用Spring Boot、Spring Security、Redis & Jwt。
* 权限认证使用Jwt，支持多终端认证系统。
* 支持加载动态权限菜单，多方式轻松权限控制。

ihavc网站界面入口：http://localhost:82

ihavc后台管理入口：http://localhost:81

## 本地同步（其他电脑）

详细 SQL、角色和测试账号见 **[sql/README.md](sql/README.md)**。密码一律 `admin123`，网站登录身份必须与账号类型一致。

### 1. 依赖

```bash
docker compose up -d mysql redis minio
docker compose -f docker-compose.srs.yml up -d
```

若本机 3306/6379 已被占用，可复用已有 MySQL/Redis，库名仍为 `ruoyi`，账号与 `ihavc/src/main/resources/application-local.yml` 保持一致。MinIO 控制台：http://localhost:9001 （`minioadmin` / `minioadmin`），桶名 `ihavc-files`。

SRS 默认 `CANDIDATE=127.0.0.1`。站点不在本机访问时，启动前设置公网或局域网 IP：

```bash
# Windows PowerShell
$env:SRS_CANDIDATE = "192.168.x.x"
docker compose -f docker-compose.srs.yml up -d
```

端口：后端 `8080`，后台 `81`，网站 `82`，RTMP `1935`，SRS API `1985`，HTTP-FLV/HLS `8088`，WebRTC `8000`。

### 2. 导入数据库（按序）

```bash
# 容器名 compose 默认为 ihavc-mysql
docker exec -i ihavc-mysql mysql -uroot -p123456 --default-character-set=utf8mb4 ruoyi < sql/ihavc.sql
docker exec -i ihavc-mysql mysql -uroot -p123456 --default-character-set=utf8mb4 ruoyi < sql/ihavc-business.sql
docker exec -i ihavc-mysql mysql -uroot -p123456 --default-character-set=utf8mb4 ruoyi < sql/ihavc-testdata.sql
```

Windows 请用 `cmd /c "docker exec -i ... < sql\xxx.sql"`，不要用 PowerShell 管道，以免中文乱码。

### 3. 启动服务

后端 profile 为 `local`（见 `application.yml`）。

```bash
cd ihavc
mvn spring-boot:run -DskipTests

cd ihavc-ui
npm install
npm run dev

cd ihavc-web
npm install
npm run dev
```

常用账号：`admin`（后台）、`fudan`（高校）、`cscollege`（学院）、`hsfz`（中学）、`student`（学生）、`reviewer`（审核员）。完整列表见 [sql/README.md](sql/README.md)。

推流：高校/学院/中学登录网站后打开「推流控制」，浏览器摄像头/屏幕走 WHIP；或用 OBS 推 `rtmp://127.0.0.1:1935/live`，推流码为房间 `streamKey`（如 `fudan2026`）。学生账号不能推流。