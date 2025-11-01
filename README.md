# IPFS 文件下载工具

## 镜像构建
```
docker build -t xiechaoyi.com/ipfs .
```

## 容器部署
此镜像默认监听4000端口，无需任何配置，直接使用脚本运行即可
```
docker run -d -p 4000:4000 --restart=always --name=ipfs xiechaoyi.com/ipfs
```

## 开放源代码许可
本项目基于以下开源软件：
- [Wlniao.XCore Mini](https://github.com/wlniao/xcore)
- [IPFS下载工具](https://github.com/winx-ipfs/ipfs-web-Download)