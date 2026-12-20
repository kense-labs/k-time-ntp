# k-time-ntp

K0056 · 网络校时客户端 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

RFC 5905 NTP 四时间戳校时计算器，校验层级(1..15)、服务端模式与闰秒告警，计算时钟偏移与往返时延。

## 架构与安装

根门面 [`time_ntp.k`](time_ntp.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import time_ntp;`：

```sh
k add kense-labs/k-time-ntp --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](time_ntp.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：层级 0..16、模式 3..4、闰秒指示 0/3 与四时间戳组合，校验偏移公式 ((t2-t1)+(t3-t4))/2 与非负时延约束。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
