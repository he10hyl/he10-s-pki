# 基于 OpenSSL 的简易私有 PKI 系统

## 一、项目简介

本项目实现了一个真实但简化的私有 PKI 系统。项目使用 OpenSSL 完成 Root CA 创建、证书签发、证书链验证、数字签名验签以及 CRL 证书吊销演示。

## 二、项目功能

本项目主要实现以下功能：

1. 创建 Root CA 私钥
2. 生成 Root CA 自签名证书
3. 为服务器 localhost 签发服务器证书
4. 为用户 Alice 签发用户证书
5. 验证服务器证书和用户证书是否由 Root CA 签发
6. 使用 Alice 私钥对消息进行数字签名
7. 使用 Alice 证书中的公钥验证签名
8. 吊销 Alice 用户证书
9. 生成并验证 CRL 证书吊销列表

## 三、项目结构

```text
real_simple_pki/
├── docs/                  # GitHub Pages 展示页面和公开证书
├── scripts/               # PKI 操作脚本
├── pki.cnf                # OpenSSL 配置文件
├── README.md              # 项目说明
├── .gitignore             # Git 忽略规则

运行脚本后会生成：

```text
pki/
├── private/               # 私钥目录，不能公开上传
├── certs/                 # 证书目录
├── csr/                   # 证书请求目录
├── crl/                   # 证书吊销列表目录
├── newcerts/              # CA 签发证书记录
├── index.txt              # CA 数据库
└── serial                 # 证书序列号文件
```

## 四、运行环境

推荐环境：

* Windows 10 / Windows 11
* Git Bash
* OpenSSL



## 五、运行步骤

### 1. 初始化 PKI 并签发证书

在项目根目录下运行：

```bash
MSYS_NO_PATHCONV=1 bash scripts/01_init_and_issue.sh
```

该脚本会自动完成 Root CA 创建、服务器证书签发、Alice 用户证书签发和初始 CRL 生成。

### 2. 验证证书链

```bash
bash scripts/02_verify.sh
```

如果输出中出现：

```text
OK
```

说明证书链验证成功。

### 3. 演示数字签名和验签

```bash
bash scripts/03_signature_demo.sh
```

如果输出中出现：

```text
Verified OK
```

说明 Alice 使用私钥签名成功，并且可以使用 Alice 证书中的公钥完成验签。

### 4. 演示证书吊销

```bash
bash scripts/04_revoke_alice.sh
```

如果输出中出现：

```text
certificate revoked
```

说明 Alice 用户证书已经被吊销，CRL 验证成功。

## 六、项目原理说明

PKI 的核心思想是通过可信的 CA 将用户身份和公钥绑定起来。用户自己生成密钥对后，CA 使用自己的私钥对用户证书进行签名。验证者只要信任 Root CA，就可以验证该 CA 签发的证书。

本项目中，Root CA 负责签发服务器证书和 Alice 用户证书。Alice 可以使用自己的私钥对消息进行数字签名，其他人可以从 Alice 证书中提取公钥并验证签名。如果 Alice 的证书被吊销，系统可以通过 CRL 检查到该证书已经失效。

## 七、项目不足

本项目是一个简化版私有 PKI，主要用于课程实践和学习展示，不适合生产环境直接使用。项目没有实现企业级 RA 注册机构、OCSP 在线证书状态查询、TSA 时间戳服务，也没有实现完整的证书生命周期管理系统。

但是本项目保留了 PKI 最核心的流程，包括 CA 建立、证书签发、证书验证、数字签名、证书吊销和 CRL 验证，因此能够较完整地展示 PKI 的基本工作机制。

