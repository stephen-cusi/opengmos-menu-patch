# OpenGMoS 原生主菜单补丁

这是 Android 上给原生 Source/VGUI 主菜单用的资源覆盖。下载 [补丁文件](garrysmod/resource/GameMenu.res) 或仓库 ZIP。补丁只含一份单独编写的菜单描述，使用游戏已有的界面样式和翻译。

## 安装

1. 确认手机使用的是支持 `garrysmod` 目录的新版 OpenGMoS 引擎。旧版 APK 若缺少原生菜单功能，需要先更新。[OpenGMoS 引擎仓库](https://github.com/stephen-cusi/source-engine-mod/tree/luajit)
2. 退出游戏。打开启动器选择的游戏目录，也就是包含 `gameinfo.txt` 的 `garrysmod` 文件夹。把已有的 `resource/GameMenu.res` 另存到其他位置，方便还原。
3. 将本仓库的 `garrysmod/resource/GameMenu.res` 放到该目录的 `resource` 文件夹。安装结果应为 `<游戏根目录>/garrysmod/resource/GameMenu.res`。保留文件名大小写，避免多套一层 `garrysmod`。如已有仅大小写不同的同名文件，先移出，再确保目录里只有一份。
4. 从启动器打开游戏。当前 Android 引擎会默认使用原生菜单。如果启动器支持手动填启动参数、但选错了游戏目录，可用 `-game garrysmod`。如果同一套资源用于桌面，在启动参数里添加 `-mainmenusource` 可明确选择原生菜单。

菜单提供开始新游戏、服务器浏览、插件、设置、存读档和退出。Lua 错误入口由支持该功能的引擎自动加入。存档使用引擎的本地存档界面。菜单能否连接服务器仍取决于引擎和网络环境。

如果启动后仍是空白，先核对启动器实际使用的游戏目录。补丁只能提供菜单条目，仍需要游戏原有的 VGUI 字体、布局和基础资源。如果引擎没有开始游戏或插件菜单所需的功能，请安装包含这些功能的新版本。

## 还原

退出游戏，将备份的 `GameMenu.res` 放回原位。如果安装前没有该文件，移除本补丁添加的 `GameMenu.res` 即可。补丁不包含游戏资产、Lua 文件或二进制库。

仅做了静态核对，未在 Android 实机验证。
