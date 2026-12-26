# 玛奇玛路由器 App 更新通道

只放版本清单和 APK，不放源码。App 设置「关于」检查更新读这里的 version.json。

## version.json 固定格式
```json
{"versionCode":26,"versionName":"2.6","apkUrl":"https://github.com/dt-tb11/makima-router-app-releases/releases/download/v2.6/router-nas.apk","notes":"更新说明"}
```

## 每次发版步骤（长期维护，照此做）
1. 源码仓库 dt-tb11/makima-router-app（私有）改好，build.sh 里 version-code +1、version-name 递增，构建 APK，模拟器验证通过。
2. 在本仓库建 release：`gh release create vX.Y router-nas.apk --repo dt-tb11/makima-router-app-releases --title vX.Y --notes "说明"`
3. 更新本仓库 version.json：versionCode/versionName/apkUrl（指向新 release 资产）/notes，提交推送 main。
4. 夸克 muse/App安装包/router-nas.apk 同步覆盖一份作兜底。
5. 手机上打开 App 设置「关于」检查更新，确认能下载升级。
