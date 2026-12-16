# Vultr VPS测速脚本和各机房测速地址：一条命令测全部机房延迟

买 Vultr VPS 之前，最该先弄清楚的是：从你自己的网络到各个机房，延迟、丢包和下载速度是多少。这个仓库放了一个测速脚本和 Vultr 全部 33 个机房的测速地址，一条命令把它们挨个 ping 一遍，按延迟排好序，加 `-d` 再测下载速度。测完想开一台，新账号有最高 $300 试用赠金、30 天内有效，可以先[用赠金开一台普通型 1 核 2 GB（每月 $10）](https://www.vultr.com/?ref=9644905-9J)实测，合适再付费，按小时计费。

- 只用系统自带的 `ping` 和 `curl`，不安装任何东西，不改系统设置
- Linux、macOS 直接跑；Windows 用 WSL，或者按下面的“不用脚本也能测”
- 也能用来测你已经开好的那台服务器

## 怎么用

```bash
git clone https://github.com/vultr-speedtest/vultr-vps-speedtest.git
cd vultr-vps-speedtest
bash vultr-speedtest.sh -q -d
```

没装 git 的，点上面的 Code → Download ZIP，解压后在文件夹里运行最后一行。常用参数：

<table>
<thead>
<tr><th width="353" align="left">命令</th><th width="715" align="left">作用</th></tr>
</thead>
<tbody>
<tr><td align="left"><code>bash vultr-speedtest.sh</code></td><td align="left">测全部 33 个机房，每个 ping 5 次，约 3 分钟</td></tr>
<tr><td align="left"><code>bash vultr-speedtest.sh -q</code></td><td align="left">只测离大陆近的 7 个：东京、大阪、首尔、新加坡、洛杉矶、硅谷、西雅图</td></tr>
<tr><td align="left"><code>bash vultr-speedtest.sh -d</code></td><td align="left">ping 完再对延迟最低的 3 个机房各下载 10 秒，会用掉几十到几百 MB 流量</td></tr>
<tr><td align="left"><code>bash vultr-speedtest.sh -a 欧洲</code></td><td align="left">只测一个地区：亚洲、大洋洲、北美、欧洲、南美、非洲</td></tr>
<tr><td align="left"><code>bash vultr-speedtest.sh -c 20</code></td><td align="left">每个机房 ping 20 次，结果更稳</td></tr>
<tr><td align="left"><code>bash vultr-speedtest.sh -m</code></td><td align="left">结果输出成 Markdown 表格，方便贴给别人看</td></tr>
<tr><td align="left"><code>bash vultr-speedtest.sh 你的服务器IP</code></td><td align="left">只测你自己的服务器，可以写多个</td></tr>
</tbody>
</table>

参数可以合在一起用，比如 `bash vultr-speedtest.sh -a 北美 -c 10`。跑完会按延迟从低到高列出每个机房的平均延迟、丢包率和一句评价（很好、不错、一般、偏慢、丢包多），加 `-d` 再列出延迟最低的 3 个机房的下载速度。同一个机房白天、晚上能差很多，**白天、晚上各测一次，以下载速度为准**。

<details>
<summary>下面是云服务器上的测试结果（全部 33 个机房，每个 ping 20 次，点开看）</summary>

```text
按延迟从低到高：
   99.097 ms  丢包    0%  不错  班加罗尔（亚洲）
  124.395 ms  丢包    0%  不错  孟买（亚洲）
  135.742 ms  丢包    5%  不错  东京（亚洲）
  142.924 ms  丢包    0%  不错  硅谷（北美）
  166.422 ms  丢包   50%  丢包多  首尔（亚洲）
  167.877 ms  丢包    0%  一般  洛杉矶（北美）
  169.760 ms  丢包    0%  一般  西雅图（北美）
  190.318 ms  丢包    0%  一般  芝加哥（北美）
  194.915 ms  丢包    0%  一般  墨西哥城（北美）
  196.977 ms  丢包    0%  一般  法兰克福（欧洲）
  206.194 ms  丢包    0%  一般  多伦多（北美）
  206.638 ms  丢包    0%  一般  新加坡（亚洲）
  208.827 ms  丢包    0%  一般  檀香山（北美）
  211.126 ms  丢包    0%  一般  斯德哥尔摩（欧洲）
  221.194 ms  丢包    0%  一般  阿姆斯特丹（欧洲）
  222.143 ms  丢包    0%  一般  新泽西（北美）
  222.551 ms  丢包    0%  一般  曼彻斯特（欧洲）
  235.946 ms  丢包    0%  一般  墨尔本（大洋洲）
  238.854 ms  丢包    0%  一般  巴黎（欧洲）
  252.098 ms  丢包    0%  一般  伦敦（欧洲）
  252.488 ms  丢包    0%  一般  达拉斯（北美）
  272.841 ms  丢包    0%  偏慢  米兰（欧洲）
  277.032 ms  丢包    0%  偏慢  马德里（欧洲）
  281.400 ms  丢包    0%  偏慢  特拉维夫（亚洲）
  282.038 ms  丢包    0%  偏慢  德里（亚洲）
  283.881 ms  丢包    0%  偏慢  亚特兰大（北美）
  286.481 ms  丢包    0%  偏慢  悉尼（大洋洲）
  289.347 ms  丢包    0%  偏慢  迈阿密（北美）
  299.740 ms  丢包    0%  偏慢  华沙（欧洲）
  309.188 ms  丢包    0%  偏慢  圣保罗（南美）
  326.820 ms  丢包    0%  偏慢  圣地亚哥（南美）
  375.621 ms  丢包    5%  偏慢  大阪（亚洲）
  398.036 ms  丢包    0%  偏慢  约翰内斯堡（非洲）
```

</details>

## Vultr 各机房测速地址

脚本用的地址在 [`targets.txt`](targets.txt)，一行一个机房，可以自己增删。每个测速域名都能 ping，也能下载测试文件 `https://测速域名/vultr.com.100MB.bin`，标了 1GB 的还有 `vultr.com.1000MB.bin`。33 个地址都逐个核对过能打开。

<table>
<thead>
<tr><th width="226" align="center">机房</th><th width="477" align="center">测速域名</th><th width="229" align="center">测试文件</th></tr>
</thead>
<tbody>
<tr><td align="center">东京</td><td align="center"><code>hnd-jp-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">大阪</td><td align="center"><code>osk-jp-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">首尔</td><td align="center"><code>sel-kor-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">新加坡</td><td align="center"><code>sgp-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">孟买</td><td align="center"><code>bom-in-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">班加罗尔</td><td align="center"><code>blr-in-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">德里</td><td align="center"><code>del-in-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">特拉维夫</td><td align="center"><code>tlv-il-ping.vultr.com</code></td><td align="center">100MB</td></tr>
<tr><td align="center">悉尼</td><td align="center"><code>syd-au-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">墨尔本</td><td align="center"><code>mel-au-ping.vultr.com</code></td><td align="center">100MB</td></tr>
<tr><td align="center">洛杉矶</td><td align="center"><code>lax-ca-us-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">硅谷</td><td align="center"><code>sjo-ca-us-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">西雅图</td><td align="center"><code>wa-us-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">达拉斯</td><td align="center"><code>tx-us-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">芝加哥</td><td align="center"><code>il-us-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">亚特兰大</td><td align="center"><code>ga-us-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">迈阿密</td><td align="center"><code>fl-us-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">新泽西</td><td align="center"><code>nj-us-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">檀香山</td><td align="center"><code>hon-hi-us-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">多伦多</td><td align="center"><code>tor-ca-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">墨西哥城</td><td align="center"><code>mex-mx-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">阿姆斯特丹</td><td align="center"><code>ams-nl-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">法兰克福</td><td align="center"><code>fra-de-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">伦敦</td><td align="center"><code>lon-gb-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">曼彻斯特</td><td align="center"><code>man-uk-ping.vultr.com</code></td><td align="center">100MB</td></tr>
<tr><td align="center">巴黎</td><td align="center"><code>par-fr-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">马德里</td><td align="center"><code>mad-es-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">米兰</td><td align="center"><code>mxp-it-ping.vultr.com</code></td><td align="center">100MB</td></tr>
<tr><td align="center">斯德哥尔摩</td><td align="center"><code>sto-se-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">华沙</td><td align="center"><code>waw-pl-ping.vultr.com</code></td><td align="center">100MB、1GB</td></tr>
<tr><td align="center">圣保罗</td><td align="center"><code>sao-br-ping.vultr.com</code></td><td align="center">100MB</td></tr>
<tr><td align="center">圣地亚哥</td><td align="center"><code>scl-cl-ping.vultr.com</code></td><td align="center">100MB</td></tr>
<tr><td align="center">约翰内斯堡</td><td align="center"><code>jnb-za-ping.vultr.com</code></td><td align="center">100MB</td></tr>
</tbody>
</table>

## 结果怎么看

<table>
<thead>
<tr><th width="230" align="center">平均延迟</th><th width="193" align="center">脚本的评价</th><th width="578" align="left">用起来的感觉</th></tr>
</thead>
<tbody>
<tr><td align="center">80 ms 以内</td><td align="center">很好</td><td align="left">远程操作没有迟滞感</td></tr>
<tr><td align="center">80～160 ms</td><td align="center">不错</td><td align="left">建站、远程管理都够用</td></tr>
<tr><td align="center">160～260 ms</td><td align="center">一般</td><td align="left">打字能感觉慢半拍</td></tr>
<tr><td align="center">260 ms 以上</td><td align="center">偏慢</td><td align="left">换个机房再比比</td></tr>
<tr><td align="center">丢包超过 20%</td><td align="center">丢包多</td><td align="left">连接会一卡一卡，隔一会儿再测一次</td></tr>
</tbody>
</table>

- **丢包比延迟更要紧。** 延迟高一点只是慢，丢包会让连接一卡一卡。
- **晚上 8 点到 11 点再测一次。** 晚高峰的结果更接近实际用起来的样子。
- **下载速度看线路通不通畅。** 几十 Mbps 以上说明不堵；只有几 Mbps，多半是晚高峰拥堵。ping 丢包多、下载却正常的，多半是沿途对 ping 包限了速，以下载速度为准。
- **“不通”不等于机房坏了。** 有的网络会挡 ping。在浏览器里打开这个机房的测试文件，能下载就是通的。

## 不用脚本也能测

Windows 打开 PowerShell，macOS 打开“终端”：

```bash
ping -n 20 hnd-jp-ping.vultr.com   # Windows
ping -c 20 hnd-jp-ping.vultr.com   # macOS、Linux
```

测下载速度：在浏览器里打开 `https://hnd-jp-ping.vultr.com/vultr.com.100MB.bin`，看下载框里的速度。把 `hnd-jp-ping` 换成上表里别的机房就行。

## 买了以后在服务器上再测一遍

测速地址和你开的服务器在同一个机房，但不一定是同一段 IP。开好以后先在自己电脑上测一次：

```bash
bash vultr-speedtest.sh 你的服务器IP
```

下载、看网页主要走服务器到你这一段（回程），ping 看不出回来走的是哪条线，要在服务器上用 `mtr` 往回测：

```bash
apt install -y mtr-tiny          # Debian、Ubuntu
dnf install -y mtr               # AlmaLinux、Rocky
mtr -rwnz -c 20 你家宽带的IP
```

用网页多地 ping 工具测、在 Vultr 测速页上让机房反过来 ping 你的 IP，做法见 [Vultr 机房测速教程](https://www.vultr-cn.com/cesu/?f=gh-speed-repo)。

## 测完怎么选：在售方案

**机房按宽带选：联通选东京，电信选硅谷，移动选首尔。** 方案按用途选一款，以后不够再在控制台升级（只能升，不能降）。

> [!TIP]
> **拿不准就选性价比优先的 1 核 2 GB：每月 $10，2 GB 内存装宝塔、WordPress 够用。** 只想先测线路选价格优先的 1 核 1 GB，测完删掉；几个网站、程序放一台选配置优先的 2 核 4 GB。用下面的链接注册，新账号有最高 $300 试用赠金、30 天内有效，30 天后没用完的作废。

<!-- 推荐方案三款表：由 businesses/vultr/github/cards.py 生成，改内容改 cards.json -->
<table>
<thead>
<tr><th width="400" align="center">价格优先</th><th width="400" align="center">⭐ 性价比优先 · 推荐</th><th width="400" align="center">配置优先</th></tr>
</thead>
<tbody>
<tr><td align="center">普通型 1 核 1 GB</td><td align="center"><b>普通型 1 核 2 GB</b></td><td align="center">普通型 2 核 4 GB</td></tr>
<tr><td align="center">$5&nbsp;/&nbsp;月</td><td align="center"><b>$10&nbsp;/&nbsp;月</b></td><td align="center">$20&nbsp;/&nbsp;月</td></tr>
<tr><td align="center">1 GB 内存 · 25 GB SSD</td><td align="center"><b>2 GB 内存 · 55 GB SSD</b></td><td align="center">4 GB 内存 · 80 GB SSD</td></tr>
<tr><td align="center">每月 1 TB 流量</td><td align="center"><b>每月 2 TB 流量</b></td><td align="center">每月 3 TB 流量</td></tr>
<tr><td align="center">测线路、练手，测完就删</td><td align="center"><b>装宝塔、WordPress 够用</b></td><td align="center">几个网站、程序放一台</td></tr>
<tr><td align="center"><a href="https://www.vultr.com/?ref=9644905-9J">领 $300 赠金开通</a></td><td align="center"><b><a href="https://www.vultr.com/?ref=9644905-9J">👉 领 $300 赠金开通</a></b></td><td align="center"><a href="https://www.vultr.com/?ref=9644905-9J">领 $300 赠金开通</a></td></tr>
</tbody>
</table>

价格以 Vultr 购买页为准。按小时计费，关机也照样计费，不用了要删除（Destroy）才停止扣费。要高频、GPU 这类配置，[用新用户 $300 试用赠金注册](https://www.vultr.com/?ref=9644905-9J)，在控制台里能看到全部在售方案；赠金最长 30 天有效。

## 常见问题

**脚本会不会改我电脑上的东西？**
不会。它只调用系统的 `ping` 和 `curl`，结果写在一个临时文件里，跑完就删。全部代码就是 `vultr-speedtest.sh` 这一个文件，可以先看再跑。

**为什么有的机房显示“不通”，过一会儿又通了？**
晚高峰 ping 包常被丢掉，同一台机器连测几次，“不通”和丢包多的机房每次都不一样。隔一会儿再测，或者在浏览器里打开测试文件看能不能下载。

**延迟最低的机房，就一定选它吗？**
不一定。延迟低但晚高峰丢包多，用起来反而卡；再看看 `-d` 测出来的下载速度，挑延迟和下载都稳的。

**IPv6 能测吗？**
Linux 上把 IPv6 地址写在命令后面就行，前提是你的网络本身有 IPv6。macOS 自带的 `ping` 不支持 IPv6（系统里另有 `ping6`），脚本没有做这个切换，所以在 macOS 上只能测 IPv4。测速域名都有 IPv4 地址。

## 更新和反馈

- 测速地址变了、脚本在你的系统上跑不了，欢迎提 issue。
- 想加机房：在 `targets.txt` 里加一行 `地区|机房|测速域名|100MB 或 1GB`，提 PR。

## 许可

MIT
