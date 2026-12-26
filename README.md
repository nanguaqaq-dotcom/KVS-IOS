# Apex KSV · iPhone 测试版
适用 iOS 17+。二维俯视轨迹，橙点表示车手，绿色是已走路线。跟随模式放大四倍。只使用可信录像，单文件限制 8 MB。没有原版模型和地图。时间按每帧时间单位 0.1 秒显示，录像可能包括赛前和赛后，成绩单独显示。特殊版本和长距离坐标可能有误。

## Windows 构建
1. 解压后用 GitHub Desktop 将含 Apex.swift 的目录创建为本地仓库。提交全部文件，确认包括 .github/workflows/ipa.yml。用 Publish repository 建立私人仓库。
2. 在 GitHub 的 Actions 打开 Build Apex IPA。推送自动构建，也可以 Run workflow。macOS runner 可能消耗付费额度。
3. 成功后在 Artifacts 下载 Apex-unsigned，解压得到 Apex-unsigned.ipa。使用自己的 Apple ID 在 AltStore 等工具中签名安装。内置网页加载后点导入录像，在文件选择器选 .ksv。
4. 不需要上传自己的录像。此包不含签名证书，尚未在 Xcode 或 iPhone 上验证。

## 本地测试
Node 24 和 Git Bash 下运行 bash build.sh web 后打开 index.html。用 node test.cjs 路径.ksv 测试超过 42 秒的文件，测试用模拟画布。Mac 安装 Xcode 后可运行 bash build.sh。
构建时下载 https://github.com/kbl13350/KartSim/blob/d056973adb00a20f17aa816b5738f1d569ac2f13/client/src/game/ghost/ksv-codec.ts 并核验 SHA-256。第三方源码权利归原作者，未确认再分发许可，发布前请取得授权。安装后本地运行。
