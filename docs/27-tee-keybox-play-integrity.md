# TEE、keybox 与 Play Integrity 速览

- **TEE**（Trusted Execution Environment）：手机里的可信执行环境，检测软件和 Google 服务会看里面的密钥与状态。
- **keybox**：TEE 用的密钥文件（带证明链）。社区常见公开来源：Specter、TAKR、Yuri 等。
- **TEESimulator**：模拟 TEE 返回的模块，配合 keybox 使用。
- **RKP**（Remote Key Provisioning）：硬件密钥预置 / 校验机制；厂商属性要与 keybox 对得上（「RKP 厂商自动匹配」模块做的事）。
- **Play Integrity / Play Integrity Fix (PIF)**：Google 的完整性检测；PIF 靠机型指纹让检测通过。
- **三绿**：Play Integrity 的三项（BASIC / DEVICE / STRONG）都通过。
- 「过 Google 检测」类开关会把系统安全补丁日期改成当月 05 日，配合有效 keybox + PIF 指纹一起使用。

## 提醒

- 模块更新后相关开关常会被重置，需要重新打开再重启。
- 拉取 keybox / 指纹需要能正常访问 GitHub。
