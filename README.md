# k-pixels-rotate

K1423 · 任意角旋转 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 图像任意角旋转几何算子，基于定点三角查表计算旋转后包围盒尺寸，并对 90 度倍数保证精确无损置换。

## 架构与安装

根门面 [`pixels_rotate.k`](pixels_rotate.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import pixels_rotate;`：

```sh
k add kense-labs/k-pixels-rotate --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](pixels_rotate.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：源宽高、旋转角(0/45/90/180/270/非法)与裁剪模式共 36 组旋转验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
