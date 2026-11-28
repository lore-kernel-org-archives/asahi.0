Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.87.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903362;
	b=D5sUbsNZLpz7Q/1ib05xA+305T7E7bDyNW4JzBscVTEYQOfuFsaWG3K+PQXtdJr15Z/k
	 yN6ix6mVgelqDmuVzRy61RZORmD8NxZZYjKi7kQZcrT0ztfqmvf43buLvq4IWnzh9quSq
	 Cg3t1qUKDCxgghI12DdhmILUhwXqtKWj7/Wcn9iF6D4gxzh4ysoLbW606f1YUDD+cK8GV
	 f1iiTankBL0FYrj10HIJ86dzes7XfQBwMf5Z8wODpo3epMbmNVKcgqg//5eopLo62qJv9
	 p8I8pRAa0E5QgfeSYDQUvafKddyon3EswUO3FHABxRnL3hSV8pLcowpOaE2+YHxIyvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903362;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:X-JNJ:
	 X-Apple-Category-Label;
	bh=0qos7ceKqKH+KW/I7Ewbsi65nUiM85cBqMmt3umB+1k=;
	b=GVrNnOl30dWCdFK9LnHvA/NSzwerSlBK/FMA90J0oE07QscznT4WwuxACRXE20GadKRx
	 Z7G8PHBSQetlNqa+VA9EVIMGlIYJSTQiWVN2XWX5RfjufPMPGi/wq2SSY73zoB0MqEzFH
	 M3DsH/87ObEOgBRrh1qhe/PC54NUXkn8CbOtsfW0CUwaJSmAPD10f5Tf1USSeZwEdtM8f
	 CWqvGiCGyDNTfAnBTRIEFR1rysi6N6+jePLToNRE8pPzWMVEhAPe/xf5iDHx4LKpaCfDS
	 0j8ga6vyUvrFWS9wwKnxkXmdXf0pY+hddz7pLuU+DaiSm3cgOoUuMWk+iLQIGVeJ08Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=oRVF0kJ8;
	arc=none smtp.remote-ip=57.103.87.113
Received: from outbound.qs.icloud.com (qs-2001k-snip4-11.eps.apple.com [57.103.87.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD9E606A327
	for <asahi@lists.linux.dev>; Sat, 28 Nov 2026 22:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD9E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=oRVF0kJ8
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id 0C01D18001F3;
	Sat, 28 Nov 2026 22:02:30 +0000 (UTC)
X-ICL-RepId: 01a2242e-688e-78b8-a438-b35ce72aee3f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903360; x=1827439360; bh=0qos7ceKqKH+KW/I7Ewbsi65nUiM85cBqMmt3umB+1k=; h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:x-icloud-hme; b=oRVF0kJ8diMPx1zOIeMkS2I4ohCA2DfGDMCMSnBVyHuYuyWagIgNWNjqlNe7biTuXLeB7CStkoX4lLnD32rsFBS6cEughPWE30Nm8ioJHDPwAQAZcphzQ3Bl0PfakQPoYw+XnwBsebxeBBPNjI9ERqgYagQbwk/jK/GV7j+Fxyp8rAymnFd7k3zV/JLbd9ZfvJwZyQ7ZCfs+muLlCQAvNZCzfozuAZ4tcNFc+iPb0gTP6AMX8d7ZiNiKj+v85XJgCjyYmM012ghK+2xTc8GpUnYG3M3a7+0TDBP1zNugKhJl53m23UmT9z9Vl3M1O14+feb7inSnPBc434nz1nr9GA==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id 08A421800207;
	Sat, 28 Nov 2026 22:02:27 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Subject: [PATCH v4 00/17] media: apple: add avd driver
Date: Sat, 28 Nov 2026 23:02:19 +0100
Message-Id: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2XNSw6CMBgE4KuYrq3pu8WV9zAuSvsjNQqGQqMh3
 N0C0WhcTjLfzIgidAEi2m9G1EEKMbRNDmK7Qa62zRlw8DkjRpgiBdXYJo81gBRalEIZh3Lz3kE
 VHsvK8bTmOJQXcP1M50YdYt92z+Um0bn3XjTLYqKYYFEUWhecVkLKQ3DXdvA7197QPJnYF2JqR
 SwjcFCCslwJA3+IfxAljKyIZ2SkK61llElvftA0TS/zpsB7EwEAAA==
X-Change-ID: 20260917-avd-7ee5474b468c
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sofus Forstreuter <sofus.c@icloud.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Xiaoyong Lu <xiaoyong.lu@mediatek.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfXxxKnp/E312hy
 KUxbKLcLIX8dBqVVpTt31z7u9Ug5Ouixd4r/R+KPtNO0eeanoTD0SJXzOj1bkbJKPdjrPxN86gn
 gkVvObekIt0zgauNHCt7iPPk6PjPZMI=
X-Authority-Info-Out: v=2.4 cv=LsgHWXdc c=1 sm=1 tr=0 ts=6b0b4f7e
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=DklAH-oqaN1iciwkUFA5:22 a=NEAV23lmAAAA:8
 a=bC-a23v3AAAA:8 a=v3ZZPjhaAAAA:8 a=VwQbUJbxAAAA:8 a=dOLNmq4gAAAA:8
 a=JfrnYn6hAAAA:8 a=heJNy-4494lu-r3jR4IA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=_m6CO-mWuQdSFutSHjXj:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: X7A6IcB4ScH6f-N4CGIHpddX9FWc26F2
X-Proofpoint-ORIG-GUID: X7A6IcB4ScH6f-N4CGIHpddX9FWc26F2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX5ijDGx+CbK33
 RIoOF+Fp1pS7SJyhvSG3lfnvBlTeIIQuO/7XvP96n+C+Oi9JDcz6XshgjN+xMZQjfnBEHLyVTS8
 XfMjk4jzxy8m0tVlxPI9BhQ8ivqjajKIoXFjIpOLsm3CIW/yLgGtEl8iH1xy8qjO5U4dCrE0WGC
 FuaegW6qywD1wPN71I21sh6EYSBAkXQVyE3qe+b0VUblV7k/LGZmvdJ3ro8j7LDI8L8/lc3KBbg
 xx+2m2nEdAgdQovijVcO7w+zqwOBIjLYVW20VYz/FlCa7kCCAsw+tuSr18qObGbsykKjNMnJFFq
 /SJ6z7C9jTnAx0yk44EY27+xbWUkAXLUly2uL4vR+vkN8thLV+FmK0U+sS7klw=
X-JNJ: AAAAAAABNvB4wW9C9AlHAhTEWb/KyN1DRCy2pcqM2JnuV3QglpegDAHwCdsK2fTLwIKHKL
 T4XN87+Iv+G8H3yxavOMnjTGaqjqipbICYywAtP9CdXB9Tp4QQXb+ryvsdw8hqMOQMPQb3
 L1WAixC3/J4PYo8CPRaP/quYMTZComUZIh7yzPo5FkLcxUyM1CkTWyNsdMKEGDZZYwEj4a
 Tbr95koLBwwxXpr1NpG+LflvFt0j+iI3gIIy7dwtywED1Iw1S6aMzD3AABVI9bBrAo+hfn
 AClYpk4pT7sXBeIzu9Aa3ua+JDW9HoIYc9MQbf5beV5kSjxbj3p5Zi1jhc15yJchNrTeLq
 Rk4q9DmADxqkrcE8leuYYsBKX2dnxLFrkBy8N+xnAnFRXyDncAui9+I0l72FHc5t8JfinU
 Cy3XQpNl/o18T3eBj3qldh3pYfVzjxYN5R6soDusF8ljKAFg2J0n8qk0B6x246c6hgHufE
 gDIEHAYH67RAwBF1xT+UBs6qkiMNcEyCClUl6EiTDDWKaJYkX7LbkaiT30iTNjs2zJZgii
 V9/2onHybD1ctQelib+MMwa5Y3DaEIQD4bvWT55unHkUKJ5G3VJAJEEuR1nhS23JsCFd4V
 IDqowlxIFi2qP5C9q/RAQ0GDqumvQRoIaEeWsaCpAWsjJf7nrw4xqyVhbtH6kZAocCLkpK
 cG96BmgPciURg2xHPI3Jfh9SJz8ReteYp0HcMnhB7e/dy0OOXxbtMF7tNKKMkiURHSGfXy
 RSoWWwPbiGDo0pqbBFqt2w2hWWr/XHnwvwrJhCQYdWgZDp4BRXirY/SaQ6fspZSqyFLujB
 IHn7gK+3ITd/lrQRQ3L43Y6dJ3ZIwAWcznsZM9iizhB9VPzkxoqCVRvCSdhQTVbVsSA6Y1
 ZGu6Romf/Z4Bdi/DfbUwxfYI0k/XeiGV0C5hwivhrZTdPpglwaLN+10oNNCA989H+bjO92
 qBa+mQekcuU5YetOtnWaNbzz6RvT2cdsKqZIXix2qptb9oE+TMJJpRZX7k4kIvZcOEOkjk
 WNFqrubO5j2HlonoLtwVZUh4IIbHQe7zeABb9GxaHKN0S2uPF/oTDuLGGDF807G8iEhtMN
 NCdT62Z0B5q7rKwGCmokQSeTqjSG1o8QJ3BDgkshrbQKr5c1vsG3jeePK729M+KkdrsoKx
 Hvk2M8/YGwqf1Bcm6ADT2kvOR/7A434vWVx0Y7pne8soGz5Rfb25o08NrP5njzAXIp8NNu
 lWVIaxNQ0dDBeNvZpym7n1+Uh7PMZ9jwiB5j5Nfbq2fxLooqojlhGqdZ+Raqn3klRMCv9D
 ZnjRFGllBlcPao3XXaq7MVu8ydtnXZ1xPhyiirHvaYwogAsRc8Caatm0sqBiAC+D9r3gsk
 JwckeqaAmrUPdQqcxQpa4lPNt4V6oMRmna2Cg7VD1YlJKd5Qfq4IIEXhfaIHlkhxhlKQu1
 riLOdtrnhU98Qu81D09iN8PX+0S6iMFFcFDzo8PcbafB9cXJ0v
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws

Hi,

This series enables hardware video decoding on Apple Silicon M1, M2 and
M3 SoCs. It adds support for all the codecs AVD (Apple Video Decoder)
supports, which is H264, H265, VP9 and AV1 (only on M3+).

The AVD is a bit unique both as a video decoder and an IP block on Apple
Silicon SoCs. Instead of following the normal "a register for each
parameter", AVD is programmed through one single register. This means
the order of the writes are important, but its also important to ensure
we dont write faster than the hardware can process. To solve this, we
use the included Cortex-M3 co-processor. The CM3 accepts unsigned code,
which we take advantage off [1].
The driver prepares the instructions and writes them into segments,
which are submitted to the CM3. The CM3 then programs the hardware and
notifies the AP when the job is done or if an error occurred.

The firmware is still missing a few bits and pieces, but when that's
settled it will be submitted to linux-firmware. Until then it should be
build from source, which can be found on github [1].

The driver implements the V4L2 M2M stateless decoder API. The driver's
framework is based very heavy on rkvdecs driver. It therefore comes as
no suprise that `v4l2-compliance` reports no errors:
Total for avd device /dev/video0: 49, Succeeded: 49, Failed: 0, Warnings: 0

The fluster scores are:
JVT-AVC_V1: 77/135
JVT-FR-EXT: 42/69
VP9-TEST-VECTORS: 216/305
VP9-TEST-VECTORS-HIGH: 1/6
JCT-VC-HEVC_V1: 145/147
AV1-TEST-VECTORS: 238/242

Since not all unsupported H264 streams are rejected, the scores
depend on the reset working, this only works with a patch to the
apple-dart driver so that the IOMMU attach/detach trick works.

All codecs support 4:2:2, 4:2:0, in 10 and 8 bit. By default, AVD
outputs in NV12, NV16, P010 and P210. Support for 4:4:4 and 12 bit
formats has not been added yet.

Internally the AVD uses an Apple specific compressed and tiled format
called Interchange to store reference image data. This is stored after
image data across all codecs. Apple Interchange is used for sharing
buffers with other hardware blocks (GPU, display controller).
The V4L2 pixel formats have been added to help with calculating sizes.

This driver has been tested on most Apple Silicon SoCs in our downstream
tree [2]. Its expected this driver will work on M4, M5, M6 and the Neo,
with firmware already being written for all except the M6 SoCs [3].

The groundwork for this was laid many years ago by Jamie, R and Eileen,
who through a combined effort managed to reverse engineer many core
parts of the AVD block.
This driver would not have been possible without the work done by
Eileen, who wrote initial support for H264, H265, VP9 and excellent
tooling [4], allowing me to reverse engineer AV1 and make the driver
conformant.

[1] https://github.com/sofus13/avd-fw/tree/avd-next-fw
[2] https://github.com/AsahiLinux/linux
[3] https://github.com/AsahiLinux/avd-fw
[4] https://github.com/eiln/avd/tree/main

Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>
---
Changes in v4:
- Mark devices as dma-coherent
- Updated dma handling
- Switched to vb2_dma_sg_memops
- Updated firmware
- Added the APPLE_AX* formats in pixfmt-reserved.rst
- Fix things reported by sashiko
- Pickup Nicolas's R-b
- Link to v3: https://patch.msgid.link/20261020-avd-v3-0-85cbaa2125d8@icloud.com

Changes in v3:
- Align output buffer (fixes 2 hevc tests)
- Renamed interchange formats
- Fix various bitmasks
- Fix minor things reported by sashiko
- Pickup Krzysztof and Neal's R-b
- Link to v2: https://patch.msgid.link/20260926-avd-v2-0-ecebe6a3648e@icloud.com

Changes in v2:
- Patch order
- Fixed dt-bindings by constraining all properties
- Fixed dts, add interrupts, iommus and regs. Drop labels, fix names
- Add Apple Interchange format
- Add more av1 and vp9 validation to v4l2-ctrls
- Validate more codec parameters
- Use the new CM3 firmware (drop avd-hw, drop submission loops)
- Updated cover to reflect changes
- Link to v1: https://patch.msgid.link/20260918-avd-v1-0-49977931f455@icloud.com

To: Sven Peter <sven@kernel.org>
To: Janne Grunau <j@jannau.net>
To: Neal Gompa <neal@gompa.dev>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Sofus Forstreuter <sofus.c@icloud.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
To: Heiko Stuebner <heiko@sntech.de>
Cc: asahi@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org

---
Sofus Forstreuter (17):
      dt-bindings: media: add apple,avd
      media: v4l2: Add P210 pixel format
      media: v4l2: Add Apple interchange pixel formats
      media: v4l2-ctrls: validate AV1 context_update_tile_id
      media: v4l2-ctrls: validate vp9 tile_rows_log2
      media: apple: add avd driver
      media: apple: avd: add h264 support
      media: apple: avd: add vp9 support
      media: apple: avd: add hevc support
      media: apple: avd: add av1 support
      arm64: dts: apple: t8103: add avd nodes
      arm64: dts: apple: t8112: add avd nodes
      arm64: dts: apple: t8122: add avd nodes
      arm64: dts: apple: t600x: add avd nodes
      arm64: dts: apple: t602x: add avd nodes
      arm64: dts: apple: t6030: add avd nodes
      arm64: dts: apple: t6031: add avd nodes

 .../devicetree/bindings/media/apple,avd.yaml       |  127 +
 .../userspace-api/media/v4l/pixfmt-reserved.rst    |   30 +
 .../userspace-api/media/v4l/pixfmt-yuv-planar.rst  |   14 +-
 MAINTAINERS                                        |    2 +
 arch/arm64/boot/dts/apple/t600x-dieX.dtsi          |   33 +
 arch/arm64/boot/dts/apple/t602x-dieX.dtsi          |   33 +
 arch/arm64/boot/dts/apple/t6030.dtsi               |   33 +
 arch/arm64/boot/dts/apple/t6031-dieX.dtsi          |   33 +
 arch/arm64/boot/dts/apple/t8103.dtsi               |   33 +
 arch/arm64/boot/dts/apple/t8112.dtsi               |   33 +
 arch/arm64/boot/dts/apple/t8122.dtsi               |   33 +
 drivers/media/platform/Kconfig                     |    1 +
 drivers/media/platform/Makefile                    |    1 +
 drivers/media/platform/apple/Kconfig               |    5 +
 drivers/media/platform/apple/Makefile              |    3 +
 drivers/media/platform/apple/avd/Kconfig           |   18 +
 drivers/media/platform/apple/avd/Makefile          |    5 +
 .../media/platform/apple/avd/avd-av1-entropymode.c | 4698 ++++++++++++++++++++
 .../media/platform/apple/avd/avd-av1-entropymode.h |  284 ++
 drivers/media/platform/apple/avd/avd-av1.c         | 1432 ++++++
 drivers/media/platform/apple/avd/avd-drv.c         |  881 ++++
 drivers/media/platform/apple/avd/avd-h264.c        |  849 ++++
 drivers/media/platform/apple/avd/avd-hevc.c        | 1327 ++++++
 drivers/media/platform/apple/avd/avd-inst.h        |  215 +
 drivers/media/platform/apple/avd/avd-v4l2.c        | 1031 +++++
 drivers/media/platform/apple/avd/avd-vp9.c         | 1047 +++++
 drivers/media/platform/apple/avd/avd.h             |  280 ++
 drivers/media/v4l2-core/v4l2-common.c              |    8 +
 drivers/media/v4l2-core/v4l2-ctrls-core.c          |   11 +-
 drivers/media/v4l2-core/v4l2-ioctl.c               |    7 +
 include/uapi/linux/v4l2-controls.h                 |    2 +-
 include/uapi/linux/videodev2.h                     |    9 +
 32 files changed, 12514 insertions(+), 4 deletions(-)
---
base-commit: fb8b2c10a588f1384b98280b1c32307da9db4747
change-id: 20260917-avd-7ee5474b468c

Best regards,
--  
Sofus Forstreuter <sofus.c@icloud.com>

