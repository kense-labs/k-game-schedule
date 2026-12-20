# k-game-schedule

K1522 · 系统执行顺序 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 游戏系统依赖拓扑排序调度器，按有向无环依赖确定性排定执行顺序并拒绝循环依赖。

## 架构与安装

根门面 [`game_schedule.k`](game_schedule.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import game_schedule;`：

```sh
k add kense-labs/k-game-schedule --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](game_schedule.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：系统数(0..4)、DAG 与环路依赖共 24 组系统调度验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
