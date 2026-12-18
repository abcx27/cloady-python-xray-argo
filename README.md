# cloady-python-xray-argo

基于 [eooce/python-xray-argo](https://github.com/eooce/python-xray-argo) 镜像，启动时同时拉起 Monitor 探针 Agent。

## 环境变量

- `UUID`：节点 UUID（必填，自行生成）
- `NAME`：节点名前缀，如 `cloady-xray`
- `SUB_PATH`：订阅路径，如 `sub`
- `PORT`：HTTP/订阅端口（平台注入或 `3000`）
- `MONITOR_SERVER`：探针面板地址
- `MONITOR_TOKEN`：探针节点令牌（仅放平台环境变量，勿提交到仓库）
- `MONITOR_INTERVAL`：探针上报间隔秒，默认 `5`

订阅：`https://<部署域名>/<SUB_PATH>`
