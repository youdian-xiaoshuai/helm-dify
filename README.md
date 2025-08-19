# Dify Helm Chart

这是一个用于在 Kubernetes 集群上部署 Dify AI 平台的 Helm Chart。

## 概述

Dify 是一个开源的 LLMOps 平台，用于构建 AI 应用。这个 Helm Chart 包含了 Dify 的所有核心组件：

- **核心服务**：API、Web、Worker
- **数据库**：PostgreSQL、Redis、Weaviate
- **中间件**：Nginx、Plugin Daemon、Sandbox、SSRF Proxy
- **存储**：持久化存储支持

## 前置要求

- Kubernetes 1.19+
- Helm 3.0+
- 支持 ReadWriteMany 的 StorageClass（推荐 NFS）

## 快速开始

### 1. 添加 Helm 仓库

```bash
helm repo add dify https://your-repo-url
helm repo update
```

### 2. 安装 Dify

```bash
# 使用默认配置安装
helm install dify ./chart/dify

# 使用自定义 values 文件安装
helm install dify ./chart/dify -f custom-values.yaml

# 指定命名空间安装
helm install dify ./chart/dify -n dify --create-namespace
```

### 3. 升级部署

```bash
helm upgrade dify ./chart/dify
```

### 4. 卸载部署

```bash
helm uninstall dify
```

## 配置说明

### 主要配置项

#### 全局配置

```yaml
global:
  imageRegistry: ""  # 镜像仓库地址
  imagePullSecrets: []  # 镜像拉取密钥
  storageClass: ""  # 全局存储类
```

#### 持久化存储

```yaml
persistence:
  enabled: true
  storageClass: ""  # 存储类名称
  accessMode: ReadWriteMany
  size: 10Gi
```

#### 数据库配置

```yaml
database:
  postgresql:
    enabled: true
    auth:
      postgresPassword: "dify123456"
      username: "postgres"
      database: "dify"
    primary:
      persistence:
        enabled: true
        size: 8Gi

redis:
  enabled: true
  auth:
    enabled: true
    password: "dify123456"
  master:
    persistence:
      enabled: true
      size: 5Gi

weaviate:
  enabled: true
  persistence:
    enabled: true
    size: 10Gi
```

#### 核心服务配置

```yaml
api:
  enabled: true
  replicas: 1
  image:
    repository: langgenius/dify-api
    tag: "1.4.0"

web:
  enabled: true
  replicas: 1
  image:
    repository: langgenius/dify-web
    tag: "1.4.0"

worker:
  enabled: true
  replicas: 1
  image:
    repository: langgenius/dify-api
    tag: "1.4.0"
```

#### 中间件配置

```yaml
nginx:
  enabled: true
  image:
    repository: nginx
    tag: "latest"

pluginDaemon:
  enabled: true
  image:
    repository: langgenius/dify-plugin-daemon
    tag: "0.0.10-local"
  persistence:
    enabled: true
    subPath: "dify/volumes/plugin_daemon"

sandbox:
  enabled: true
  image:
    repository: langgenius/dify-sandbox
    tag: "0.2.12"

ssrfProxy:
  enabled: true
  image:
    repository: ubuntu/squid
    tag: "latest"
```

### 环境变量配置

所有环境变量都在 `values.yaml` 的 `env` 部分配置，包括：

- 数据库连接配置
- Redis 配置
- Weaviate 向量数据库配置
- 插件系统配置
- 存储配置
- 安全配置

## 存储架构

### 共享存储

- **全局 PVC**：`dify-pvc` 用于共享存储
- **API 和 Worker**：共享 `/app/api/storage` 目录
- **Plugin Daemon**：使用独立的子路径

### 存储路径映射

```
PVC 根目录: /data/share/pvc-xxx/
├── storage/                    # API 和 Worker 共享
│   └── /app/api/storage
└── dify/volumes/plugin_daemon/ # Plugin Daemon 专用
    └── /app/storage
```

## 网络配置

### 服务端口

- **Nginx**: 80 (HTTP)
- **API**: 5001
- **Web**: 3000
- **Plugin Daemon**: 5002
- **Sandbox**: 8194
- **SSRF Proxy**: 3128

### 服务发现

所有服务都通过 Kubernetes Service 进行内部通信：

- `dify-api`
- `dify-web`
- `dify-worker`
- `dify-nginx`
- `dify-plugin-daemon`
- `dify-sandbox`
- `dify-ssrf-proxy`

## 扩展配置

### 水平扩展 (HPA)

```yaml
hpa:
  api:
    enabled: false
    minReplicas: 1
    maxReplicas: 10
    targetCPUUtilizationPercentage: 80
  
  worker:
    enabled: false
    minReplicas: 1
    maxReplicas: 5
    targetCPUUtilizationPercentage: 80
  
  web:
    enabled: false
    minReplicas: 1
    maxReplicas: 5
    targetCPUUtilizationPercentage: 80
```

### 资源限制

每个组件都可以配置资源限制：

```yaml
resources:
  limits:
    cpu: 1000m
    memory: 2Gi
  requests:
    cpu: 500m
    memory: 1Gi
```

## 安全配置

### Pod 安全上下文

```yaml
podSecurityContext: {}
securityContext: {}
```

### 镜像拉取

```yaml
imagePullSecrets: []
```

## 故障排除

### 常见问题

1. **权限问题**
   - 确保 StorageClass 支持 ReadWriteMany
   - 检查 Pod 安全上下文配置

2. **存储问题**
   - 验证 PVC 是否正确创建
   - 检查存储类配置

3. **网络问题**
   - 确认服务间通信正常
   - 检查端口配置

### 日志查看

```bash
# 查看 API 日志
kubectl logs -f deployment/dify-api

# 查看 Worker 日志
kubectl logs -f statefulset/dify-worker

# 查看所有 Pod 状态
kubectl get pods -l app.kubernetes.io/name=dify
```

### 调试命令

```bash
# 渲染模板
helm template dify ./chart/dify

# 验证 Chart
helm lint ./chart/dify

# 查看安装状态
helm status dify
```

## 版本信息

- **Chart 版本**: 1.0.0
- **Dify 版本**: 1.4.0
- **Kubernetes 版本**: 1.19+

## 贡献

欢迎提交 Issue 和 Pull Request 来改进这个 Helm Chart。

## 许可证

本项目采用 MIT 许可证。
