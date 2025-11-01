######## Build Source ########
FROM ccr.ccs.tencentyun.com/wlniao/dotnet-sdk:8.0.0-alpine as publish
COPY ./src /code
WORKDIR /code
RUN dotnet publish -o /code/dist --self-contained -c Release -p:PublishAot=true -p:PublishTrimmed=true
RUN git clone https://2git.xyz/winx-ipfs/ipfs-web-Download.git /tmp/ipfs
RUN mkdir -p /dist && mkdir -p /dist/wwwroot
RUN cp -r /code/dist/ipfs /dist
RUN cp -r /tmp/ipfs/LICENSE /tmp/ipfs/index.html /tmp/ipfs/favicon.svg /tmp/ipfs/assets /dist/wwwroot


# 添加版权申明
RUN sed -i '/<blockquote>/a \        服务基于开源项目<a href="https://github.com/winx-ipfs/ipfs-web-Download" target="_blank">IPFS 下载工具</a>，' /dist/wwwroot/index.html

# 替换使用本地资源
RUN sed -i 's/https:\/\/registry.npmmirror.com\/@ao-x\/ipfs-winx\/latest\/files\//\//g' /dist/wwwroot/index.html

# 去掉统计分析代码
RUN sed -i '/<script defer src="\/assets\/js\/microsoft-clarity\.js"><\/script>/d' /dist/wwwroot/index.html

# 去掉换行标签
RUN sed -i '/<blockquote>/,/<\/blockquote>/ s/<br>//g' /dist/wwwroot/index.html


######## Build Images ########
FROM ccr.ccs.tencentyun.com/wlniao/aot:8.0-alpine as builder
COPY --chmod=0777 --from=publish /dist /wln
EXPOSE 4000/tcp
ENTRYPOINT ["/wln/ipfs"]