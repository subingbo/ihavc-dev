# 数据库导入与测试账号

其他电脑拉代码后，按下面顺序建库，即可同步业务表、分角色权限和测试数据。

库名：`ruoyi`  
字符集：`utf8mb4`  
默认连接：`127.0.0.1:3306`，用户 `root`，密码 `123456`（与 `docker-compose.yml`、`application-local.yml` 一致）

## 导入顺序（必须按序）

1. **`sql/ihavc.sql`**：若依基础库（用户、角色、菜单、字典等）。会 `DROP` 已有同名表。
2. **`sql/ihavc-business.sql`**：业务表结构 + 基础种子（高校/学院/中学/开放日/直播间等），并按用户类型拆分角色权限。会重建业务表。
3. **`sql/ihavc-testdata.sql`**：追加测试账号和更多业务数据，可重复执行。

`sql/sys_teacher_queue.sql`、`sql/sys_user_type_role.sql` 已包含在 `ihavc-business.sql` 中，走上面流程时不必再单独导入。

Windows PowerShell 示例（容器名按本机实际修改，compose 默认是 `ihavc-mysql`）：

```powershell
cmd /c "docker exec -i ihavc-mysql mysql -uroot -p123456 --default-character-set=utf8mb4 ruoyi < sql\ihavc.sql"
cmd /c "docker exec -i ihavc-mysql mysql -uroot -p123456 --default-character-set=utf8mb4 ruoyi < sql\ihavc-business.sql"
cmd /c "docker exec -i ihavc-mysql mysql -uroot -p123456 --default-character-set=utf8mb4 ruoyi < sql\ihavc-testdata.sql"
```

本机已有 MySQL、库名也是 `ruoyi` 时，把 `ihavc-mysql` 换成实际容器名即可。导入后请用 UTF-8 客户端检查中文校名，避免 PowerShell 管道把编码改坏。

## 用户类型与角色

| user_type | 身份（网站登录请选这个） | 角色 | 权限概要 |
|---|---|---|---|
| `00` | 管理员（走后台） | 超级管理员 | 全部 |
| `0` | 高校 `university` | 高校招生办 | 院校、直播、开放日、宣讲报名 |
| `1` | 学院 `college` | 学院管理员 | 本院、开放日、咨询直播 |
| `2` | 中学 `middle_school` | 中学管理员 | 咨询会、审核高校报名 |
| `3` | 个人 `ordinary` | 个人学生 | 观看、排队、消息；不能推流 |
| `4` | 审核员 `reviewer` | 资料审核员 | 认证资料、消息 |

新注册用户会按 `user_type` 自动绑定上表角色。改过权限后需要重新登录，旧 token 不会刷新菜单权限。

`dept_id` 约定：高校用户 = `sys_university.id`，学院用户 = `sys_college.college_id`，中学用户 = `sys_middle_school.id`。

认证字段 `sys_user.permission`：`0` 已认证，`1` 未认证。账号 `status`：`0` 正常，`1` 停用。

## 测试账号

密码一律 **`admin123`**。网站登录时选择的身份必须和账号类型一致。

### 管理员

| 账号 | 说明 |
|---|---|
| `admin` | 后台超级管理员，入口 `http://localhost:81` |

### 高校（身份选「高校」）

| 账号 | 说明 |
|---|---|
| `fudan` | 复旦大学 |
| `sysu` | 中山大学 |
| `thu` | 清华大学 |
| `hit` | 哈尔滨工业大学 |
| `gdut` | 广东工业大学 |
| `scut` | 华南理工大学 |
| `szu` | 深圳大学 |
| `zju` | 浙江大学 |
| `xidian` | 西安电子科技大学 |
| `university` | 高校演示号（绑定复旦） |
| `peizheng` | 培正学院，**未认证**，走审核流程 |

### 学院（身份选「学院」）

| 账号 | 说明 |
|---|---|
| `cscollege` | 复旦计算机学院 |
| `medcollege` | 复旦医学院 |
| `thucs` | 清华计算机系 |
| `sysueng` | 中大工学院 |
| `college` | 学院演示号 |

### 中学（身份选「中学」）

| 账号 | 说明 |
|---|---|
| `hsfz` | 华南师范大学附属中学 |
| `szzx` | 深圳中学 |
| `gdsyzx` | 广东省实验中学 |
| `zhixin` | 广州市执信中学 |
| `mschool` | 中学演示号 |

### 个人（身份选「个人」）

| 账号 | 说明 |
|---|---|
| `student` | 已认证学生 |
| `student2` | 已认证学生 |
| `ordinary` | 个人演示号 |
| `studentnew` | **未认证**学生 |
| `disabled` | **已停用**，无法登录 |

### 审核员（身份选「审核员」）

| 账号 | 说明 |
|---|---|
| `reviewer` | 资料审核 |

## 种子数据规模（导入 testdata 后）

高校 14、学院 10、中学 12、开放日 6、中学咨询会 5、宣讲直播 7（含待审/通过/拒绝）、院校直播间 8、消息与排队若干。

便于直接测推流的直播间（`live_room.stream_key`）：

- `fudan2026`、`thu2026`、`scut2026`、`zju2026`：状态为直播中
- 浏览器 WHIP：`/rtc/v1/whip/?app=live&stream={streamKey}`
- OBS：服务器 `rtmp://127.0.0.1:1935/live`，推流码为 `streamKey`

## 只追加测试数据

库已经按顺序导入过、只想刷新账号和权限时，单独执行 `ihavc-testdata.sql` 即可。不要单独重跑 `ihavc-business.sql`，它会删掉业务表里的追加数据。
