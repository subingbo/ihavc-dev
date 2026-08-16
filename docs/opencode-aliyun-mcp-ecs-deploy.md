# OpenCode + 阿里云 MCP + ECS 自动部署配置文档

> 版本：1.0 | 日期：2026-08-16 | 环境：Windows + WSL Ubuntu 22.04

---

## 1. 架构总览

```
OpenCode (AI 客户端)
    │  ① 对话触发工具调用
    ↓
MCP Client (opencode 内置, stdio 协议)
    │  ② JSON-RPC: initialize / tools/list / tools/call
    ↓
Alibaba Cloud Ops MCP Server (uvx 运行, 本机进程)
    │  ③ AccessKey 签名 → 调用阿里云 SDK
    ↓
Alibaba Cloud OpenAPI (ECS/OOS/VPC/CMS/OSS/RDS)
    │  ④ 执行云资源操作
    ↓
ECS / OSS / RDS 资源
```

**MCP 服务器**：`alibaba-cloud-ops-mcp-server@1.29.0`（阿里云官方，GitHub: aliyun/alibaba-cloud-ops-mcp-server）

---

## 2. MCP 安装步骤

### 2.1 安装前置

```powershell
# 检查环境
node --version    # v22.21.0
npm --version     # 11.6.2
python --version  # 3.12.4
opencode --version # 1.18.14

# 安装 uv（MCP Server 运行器）
pip install uv
```

### 2.2 验证 MCP Server

```powershell
# 下载并测试启动（首次自动安装 73 个依赖包）
uvx alibaba-cloud-ops-mcp-server@latest --help

# 完整参数
# --transport stdio|sse|streamable-http  传输协议
# --services ecs,vpc,rds,oss              服务列表
# --env domestic|international            环境（默认国内）
# --code-deploy                           代码部署模式（仅 6 个工具）
# --extra-config "{'vpc': ['CreateVpc']}" 动态添加 API 工具
# --visible-tools                         工具白名单
```

---

## 3. OpenCode 配置文件

**位置**：`C:\Users\苏秉铂w\.config\opencode\opencode.json`

```json
{
  "$schema": "https://opencode.ai/config.json",
  "mcp": {
    "aliyun-ops": {
      "type": "local",
      "command": [
        "uvx",
        "alibaba-cloud-ops-mcp-server@latest",
        "--extra-config",
        "{'vpc': ['CreateVpc', 'CreateVSwitch', 'DescribeVpcs', 'DescribeVSwitches'], 'ecs': ['CreateSecurityGroup', 'AuthorizeSecurityGroup', 'RevokeSecurityGroup', 'DescribeSecurityGroups', 'DescribeSecurityGroupAttribute']}"
      ],
      "enabled": true,
      "timeout": 600000,
      "environment": {
        "ALIBABA_CLOUD_ACCESS_KEY_ID": "<你的 AccessKey ID>",
        "ALIBABA_CLOUD_ACCESS_KEY_SECRET": "<你的 AccessKey Secret>"
      }
    }
  }
}
```

> ⚠️ 修改配置后**必须重启 OpenCode** 才生效（MCP 配置不热更新）。
> ⚠️ `--extra-config` 是动态 API 工具（VPC 创建、安全组管理），添加后会请求 `api.aliyun.com/meta/v1/products.json` 拉取 API 元数据，网络波动时可能启动失败（重试即可）。

---

## 4. RAM 权限配置

### 4.1 创建 RAM 用户（不使用主账号 AccessKey）

1. 控制台 → RAM 访问控制 → 用户 → 创建用户
2. 登录名称：`mcp-ops`
3. 访问方式：勾选 **OpenAPI 调用访问**
4. 创建 AccessKey，保存 ID 和 Secret（Secret 只显示一次）

### 4.2 创建自定义权限策略 `AliyunCloudOpsMCPReadWrite`

```json
{
  "Version": "1",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "ecs:DescribeInstances", "ecs:DescribeRegions", "ecs:DescribeZones",
        "ecs:DescribeAccountAttributes", "ecs:DescribeAvailableResource",
        "ecs:DescribeImages", "ecs:DescribeSecurityGroups",
        "ecs:DescribeVpcs", "ecs:DescribeVSwitches",
        "ecs:RunInstances", "ecs:StartInstance", "ecs:StopInstance",
        "ecs:RebootInstance", "ecs:ModifyInstanceAttribute",
        "ecs:CreateDisk", "ecs:AttachDisk", "ecs:DetachDisk",
        "ecs:ResizeDisk", "ecs:ModifyDiskAttribute",
        "ecs:CreateSecurityGroup", "ecs:AuthorizeSecurityGroup",
        "ecs:RevokeSecurityGroup", "ecs:ModifySecurityGroupPolicy",
        "ecs:ModifySecurityGroupAttribute",
        "ecs:JoinSecurityGroup", "ecs:LeaveSecurityGroup",
        "ecs:AllocatePublicIpAddress", "ecs:DescribeDisks",
        "ecs:RunCommand", "ecs:InvokeCommand",
        "ecs:DescribeInvocations", "ecs:DescribeInvocationResults",
        "ecs:StopInvocation", "ecs:DescribeCloudAssistantStatus",
        "ecs:DescribeSecurityGroupAttribute"
      ],
      "Resource": "*"
    },
    {
      "Effect": "Allow",
      "Action": ["vpc:Describe*", "vpc:CreateVpc", "vpc:CreateVSwitch"],
      "Resource": "*"
    },
    {
      "Effect": "Allow",
      "Action": [
        "oos:StartExecution", "oos:ListExecutions",
        "oos:GetExecutionTemplate", "oos:DescribeRegions",
        "oos:ListTemplates", "oos:GetTemplate",
        "oos:CreateApplication", "oos:ListApplications",
        "oos:GetApplication", "oos:CreateApplicationGroup",
        "oos:UpdateApplicationGroup", "oos:ListApplicationGroups"
      ],
      "Resource": "*"
    },
    {
      "Effect": "Allow",
      "Action": [
        "cms:DescribeMetricList", "cms:DescribeMetricLast",
        "cms:DescribeMetricData", "cms:DescribeProjectMeta"
      ],
      "Resource": "*"
    },
    {
      "Effect": "Allow",
      "Action": [
        "rds:DescribeDBInstances", "rds:DescribeDBInstanceAttribute",
        "rds:DescribeDBInstanceNetInfo"
      ],
      "Resource": "*"
    },
    {
      "Effect": "Allow",
      "Action": [
        "oss:ListBuckets", "oss:GetBucketInfo",
        "oss:GetBucketLocation", "oss:ListObjects",
        "oss:GetObject", "oss:PutObject"
      ],
      "Resource": "*"
    }
  ]
}
```

> ✅ **安全设计**：白名单模式（RAM 默认拒绝一切未授权操作），**未授权任何 Delete/Release 操作**，无法删除 ECS/云盘/安全组/OSS/RDS，无法修改 RAM 权限。
> ⚠️ 策略更新后需等待 1-2 分钟传播生效。

---

## 5. 常用 MCP 命令

```powershell
# 只读查询
ECS_DescribeInstances      # 实例列表（需 RegionId）
ECS_DescribeRegions        # 地域列表
ECS_DescribeZones          # 可用区
ECS_DescribeImages         # 镜像
ECS_DescribeSecurityGroups # 安全组
VPC_DescribeVpcs / VPC_DescribeVSwitches
CMS_GetCpuUsageData        # 监控指标
OSS_ListBuckets / OSS_ListObjects

# 运维操作
OOS_StartInstances / OOS_StopInstances / OOS_RebootInstances
OOS_RunCommand             # 云助手批量执行命令（RunShellScript）
OOS_ResetPassword          # 重置密码（会重启实例）
OOS_RunInstances           # 创建实例（OOS 模板）
OOS_ReplaceSystemDisk      # 更换系统盘

# 动态 API（--extra-config 添加）
VPC_CreateVpc / VPC_CreateVSwitch
ECS_CreateSecurityGroup / ECS_AuthorizeSecurityGroup

# 部署
OOS_CodeDeploy             # 应用部署（自动上传 OSS）
OOS_GetDeployStatus        # 部署状态
LOCAL_AnalyzeDeployStack   # 项目技术栈分析
```

---

## 6. ECS 部署流程

### 6.1 本次创建记录

| 资源 | ID | 配置 |
|---|---|---|
| ECS 实例 | `i-uf60yal4px38fi6w32u9` | Ubuntu 22.04, 2核4G, 40GB ESSD, 按量付费 |
| 公网 IP | `139.196.252.167` | 5 Mbps |
| VPC | `vpc-uf6w09a8gjcoutesbtu1q` | 10.0.0.0/16 |
| VSwitch | `vsw-uf6v3268f2yoai6xyrohb` | cn-shanghai-b, 10.0.1.0/24 |
| 安全组 | `sg-uf6a07hlfd5we5fyyfw9` | 放行 22/80/443/8080 |
| SSH | `ssh root@139.196.252.167` | 密码认证 |

### 6.2 部署的应用（ihavc-dev）

| 服务 | 容器 | 端口 | 说明 |
|---|---|---|---|
| 应用 | ihavc-app | 8080 | RuoYi Spring Boot 2.5 (Java 17 JRE) |
| MySQL | ihavc-mysql | 3306 | mysql:8.0, 库 ruoyi |
| Redis | ihavc-redis | 6379 | redis:7-alpine |
| MinIO | ihavc-minio | 9000/9001 | 对象存储 |

**访问**：http://139.196.252.167:8080 （admin/admin123）

**服务器目录**：`/opt/apps/`（jar + SQL + deploy/docker-compose.yml）

### 6.3 部署命令速查（ECS 上）

```bash
cd /opt/apps/deploy
docker compose up -d              # 启动全部
docker compose ps                 # 查看状态
docker compose logs -f app        # 应用日志
docker compose down               # 停止（不删数据）
docker exec ihavc-mysql mysql -uroot -p123456 ruoyi   # 数据库
```

### 6.4 关键经验

1. **Docker Hub 无法直连** → 配置镜像加速器 `/etc/docker/daemon.json`：
   ```json
   {"registry-mirrors": ["https://docker.1panel.live", "https://docker.1ms.run"]}
   ```
   （阿里云官方 docker.mirrors.aliyuncs.com 已失效）
2. **Java 版本匹配**：jar 用 Java 15+ 编译（class 59.0），容器必须用 `eclipse-temurin:17-jre`（Java 8 会 UnsupportedClassVersionError）
3. **host 网络模式**：应用配置写死 `127.0.0.1`，用 `network_mode: host` 让容器直接共享宿主机网络，无需改 jar 配置
4. **大文件传输**：98MB jar 用 Python paramiko SFTP 上传（Windows scp 无法非交互传密码）

---

## 7. 后续维护方法

### 7.1 更新应用（重新部署 jar）

```powershell
# 1. 本地重新构建
cd D:\ProjectCode\ihavc-dev
mvn package -DskipTests

# 2. 上传新 jar（paramiko 脚本）
python D:\Temp\opencode\deploy_ssh.py upload

# 3. ECS 上重启应用
ssh root@139.196.252.167 "cd /opt/apps/deploy && docker compose restart app"
```

### 7.2 停止/释放 ECS（省钱）

```text
MCP: OOS_StopInstances（停止实例，节省停机模式）
     注意：RAM 策略未授权删除实例（安全限制），需要时在控制台手动操作
```

### 7.3 监控

```text
MCP: CMS_GetCpuUsageData / CMS_GetMemUsageData / CMS_GetDiskUsageData
     传入 InstanceIds + RegionId 即可查看监控指标
```

### 7.4 安全注意事项

1. **AccessKey 只存在** `C:\Users\苏秉铂w\.config\opencode\opencode.json`（用户目录，不进 git）
2. 建议定期在 RAM 控制台轮换 AccessKey
3. 生产环境建议改用 ECS RAM Role（免密钥）
4. MCP 所有创建/删除操作会先询问确认
