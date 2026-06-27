# Mini Real PKI：真实但简化的 PKI 期末项目

这个项目不是网页模拟器，而是用 OpenSSL 建立一个真实的 X.509 PKI：

- Root CA 私钥与自签名 Root CA 证书
- 服务器证书：localhost
- 用户证书：Alice Student
- CA 数据库：index.txt、serial、crlnumber
- CRL 吊销列表
- 证书链验证
- 用户私钥签名与证书公钥验签
- 一个可发布到 GitHub Pages 的静态证书仓库页面

## 1. 环境要求

只需要 OpenSSL 和一个终端。

Windows：建议安装 Git for Windows，然后用 Git Bash 运行脚本；如果 `openssl version` 不可用，再单独安装 OpenSSL。
macOS/Linux：一般可以直接安装或使用系统包管理器安装 OpenSSL。

检查命令：

```bash
openssl version
```

## 2. 一键生成 PKI

```bash
bash scripts/01_init_and_issue.sh
```

生成后的重要文件：

```text
pki/private/root.key.pem       # Root CA 私钥，绝对不要上传
pki/certs/root.cert.pem        # Root CA 证书，可以公开
pki/private/server.key.pem     # 服务器私钥，绝对不要上传
pki/certs/server.cert.pem      # 服务器证书，可以公开
pki/private/alice.key.pem      # Alice 私钥，绝对不要上传
pki/certs/alice.cert.pem       # Alice 用户证书，可以公开
docs/certs/                    # 用于 GitHub Pages 发布的公开证书
docs/crl/root.crl.pem          # 用于 GitHub Pages 发布的公开 CRL
```

## 3. 验证证书链

```bash
bash scripts/02_verify.sh
```

正常结果会看到：

```text
pki/certs/server.cert.pem: OK
pki/certs/alice.cert.pem: OK
```

## 4. 消息签名与验签

```bash
bash scripts/03_signature_demo.sh
```

正常结果会看到：

```text
Verified OK
```

这一步说明：Alice 用自己的私钥签名，其他人用 Alice 证书中的公钥验证签名。

## 5. 吊销 Alice 证书

```bash
bash scripts/04_revoke_alice.sh
```

如果看到类似下面的输出，说明 CRL 吊销演示成功：

```text
error 23 at 0 depth lookup: certificate revoked
```

## 6. 本地 HTTPS 演示

```bash
bash scripts/05_local_https_demo.sh
```

然后打开另一个终端：

```bash
curl -k https://localhost:8443
```

`-k` 表示临时跳过浏览器/系统信任链检查，因为这个 Root CA 是你自己创建的，不是浏览器内置的公共 CA。

## 7. 做成可分享链接

1. 在 GitHub 新建仓库，例如 `mini-real-pki`。
2. 上传本项目文件。
3. 先运行 `bash scripts/01_init_and_issue.sh`，把 `docs/` 里的公开文件也上传。
4. 千万不要上传 `pki/private/`。
5. 进入仓库 Settings → Pages。
6. Source 选择 Deploy from a branch。
7. Branch 选择 `main`，Folder 选择 `/docs`。
8. 保存后等待几分钟。

你的链接一般是：

```text
https://你的GitHub用户名.github.io/mini-real-pki/
```

## 8. 项目定位

这是一个真实的简化 PKI，不是生产级 PKI。它真实生成 X.509 证书、真实维护 CA 数据库、真实生成 CRL、真实验证证书链和签名；但为了适合期末作业，没有加入 RA 审核系统、OCSP 在线查询、TSA 时间戳服务器、硬件密钥保护等复杂组件。
