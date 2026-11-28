Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.87.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903357;
	b=BCwCmjCb0HVeIOmoz3pzM1Uxx2mNqouXo2c06N4xrG+AWyFDO1SqMtBKbvpj8w1PO2eJ
	 THPOYErGW5Z+5nDeI5KvliHaHq5elX2Ti0MPQCX/bNGZ2oF2z1WTjPWj7eNexSqA5zxm4
	 xtY6kdmDUV9mOn48oEtp8P54Ia4Nnr7JILWcULncIRVNPk/ex2hno12FF/wJ9EEIYr2Yk
	 ZqTP+6mrfrY1hrnLelBOLZzFMtaSdKUjFy/RB/SLvtMCC2dCyt0Mb1WB/kdXygKr4KcR0
	 jSmO8Nj8D97S+aXhGF4sMPkbqgaaYATap57X1Rf18iDxqFlEwe4ebmFtQAX/w3nQ+sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903357;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:X-JNJ:
	 X-Apple-Category-Label;
	bh=C55kFjvkcv2uK3KDohjD3OZtHWpTzju7Qi/q4RA3e0Y=;
	b=ZSavpqajAnQqUJOuapdSyLBxemj0Zk4x3HJLkxP5xeFkorGcS0yNgFVgGkGJO7Kz9fzd
	 2ECvy8iEPuep2mII32Dzl3ZHRy7xUC5wAIQlog9iZs1FHHwkmJvqnvjOaV6YgWb2uRHy1
	 vC0vtO6DsdlUrAN7sXDkPzju9xDVcu+aR3n+d+PRu/xVYnXIjYn05IbFiQFtO4OpEyHjB
	 bgwTQnhlBEH54t+6dQ1+OFknhuL8zgeatu/WTLzHxsKQn15q9KwlfbfBMjpO+8WCyxQu1
	 ldbZeUk4q/Gkc+UE9PF/rxAv6VdvLpuYFXnn/3qU01x9fzhE+CJc/XojzEZ2qTFKGPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=wHfHuW2D;
	arc=none smtp.remote-ip=57.103.87.4
Received: from outbound.qs.icloud.com (qs-2001a-snip4-1.eps.apple.com [57.103.87.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD6F9606A324
	for <asahi@lists.linux.dev>; Sat, 28 Nov 2026 22:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD6F9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=wHfHuW2D
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id 6C39718001EB;
	Sat, 28 Nov 2026 22:02:32 +0000 (UTC)
X-ICL-RepId: 01a2242e-6e32-7a1a-a6d9-b88eb83dbcb5
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903355; x=1827439355; bh=C55kFjvkcv2uK3KDohjD3OZtHWpTzju7Qi/q4RA3e0Y=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=wHfHuW2DfZRD3w2evU5P1phQ1XGxTvba4qyGzqbOpukRIBw2mJWS923D+pUtvV/JZuRLA2FuIADACtFqRfDBXBgrTQAsNXIAFYh4a/QDo/JdeoXoEzQz8GHCMC/h/+o4rj2lAMVBOhuNECPp8otFTRxf11Xo7BNciM4naDdVNXtRFqEJwOBf//XSluFdjaLg8eSWp0jbFoGBW7looQduWy1xxOIBkVggYVe66UOfE6oL9Iyc7mOldWL4G1tAU225hSHncnd8g0txsZozBfp2Hts3ECqDVTswHeGi/ZBsvrbU/wkmvDWoptIK8O2fCbFjr7qncFV29mnW1dETxSldCA==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id 3553B180022E;
	Sat, 28 Nov 2026 22:02:30 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:20 +0100
Subject: [PATCH v4 01/17] dt-bindings: media: add apple,avd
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
Message-Id: <20261128-avd-v4-1-35ad7d52c842@icloud.com>
References: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
In-Reply-To: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sofus Forstreuter <sofus.c@icloud.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX6uP7n2ljpJJQ
 Mi+QbMtzNT92X0uJBQ93gUcz2fsa9Vyg7BuTBRQkRt3+hOZHhDAqFEHnbnVxQTo5TS59fEh7Ym3
 Py50OoJwu6KcG6RLZf4pdlspzGdyTRw=
X-Proofpoint-GUID: TBulYud36mj-e66NVFIG-abqdDsDkNVW
X-Authority-Info-Out: v=2.4 cv=IuGL47/g c=1 sm=1 tr=0 ts=6b0b4f7a
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=AZoGnDOZhPiq548KR6q9:22 a=S9oidJ0X30WSrBQ5NySO:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=v3ZZPjhaAAAA:8 a=WCOQ0BZNcKcpk45iT-AA:9 a=QEXdDO2ut3YA:10
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: TBulYud36mj-e66NVFIG-abqdDsDkNVW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX6iY02FmU+WbB
 S5j5Vuo950XRJ9uSZVf3W/3yeMVEtPD02g0RU/e1W5CJL3K57gaqH5gdEYnmml5qNxDuEJL7obD
 Zx0oBRtwIobHnL3KkCNhvzQVJ7bXhHI7sYQSvjaGbPSjw+XgzilRtjPOEhVkouqyv662APWzWHy
 Y8trWCVny3vNIXk20NW0UQNsn5EXVVHBHUlIBA2L2XuH4Ksdc/JF25KHHwtiajUzUKcqYjcOeaz
 I5OERlbBdFyRzkYRx/qW5EoDNWKyL7KQ07KuBzAzh2uSvk2Ez0avH8TBbGDsap1tknzE6hX26fS
 PTppqGgTr4SToM3Ylsbz1krkNJ7vU02xEYiFRfBEi8HSXJdIwbVTiuOMpIns88=
X-JNJ: AAAAAAABvDUfbULxnG5z4F+/I6Jeh9LdgwQmQzeRfzait5GBcdB7qYEpUB9NC8XS1DoFBh
 HNFRVCwhUfoobx3qooJJnZmyUF16X5Zczu/VAuJrw1BRPU/4c3XBmWZqsQJ+A8MRDQl6z7
 KrQ2dmDu+xPEFf4KPwGyTXqjRQuJKbalGdD/wAevqP+P0gubbHTBysRzoLPufFfEVzlNUX
 8W6WvMKEnhjGvt1bV5F+yLuSMejCkM94QSpGKxgP3+GGu9wGAQojTXZHNNNxJAdtuFDsIr
 c2Nsx5s83LNiiMkHOxpjS5d7mRpSZGXaAa4EUft8HKxPfRyLmzyGjPL8Hz62vHaaG1SIo/
 QCGL2iFTv9g04NdYgsCG54jGDwROOIuyNcwiCqBzLhmsmvD7FiZd2YM6ecHOcGwjDh9v7a
 o4Lwi2Yxw3dZCXXy9+Y9pphdSgXDQ2Wb+3WYsyL1RtNp7+evfNYkTRnCSZgEkWcFNwhRe/
 xctr/i7TagHlvDG88RWDBy3wIArfHQOKjrW6jamiqCQHs5Q3fLskwxkhCdPuUf6TWFRtqM
 ulQ8Obg0JA9EtJTB1elyATg9FArtWoUn+5KQRFTqLx1c3iU7puZ57VMOQFQLbCMd5pHSsM
 F7Rct6F0TU8QT5eo0PWVxYAgKPu7yO2s9MhJKw1UTsWl5LlMJJEYhcEbRtgtuDexKDwYck
 Hs304RmpnXLiwFZCFkxVXMKtjH/GHZ3PavGiy6CORNSG1fYl736jyZYDuEnr2aMBx7apxu
 cdhD+LzLFnwgYxVErXhJlbgpiRzYKWlhx+DBcpgLJGQ6wgM+w+IT8G0HwYYs01ooMxJrCG
 ncXckMtPIW6mycY/FaQ4gXcT7jEp3asQCcvdtbbyZw/UwzipWG+DOszvUW0dgNi5AQNwEE
 99Hwh1FUIHr82VEviI9h0gg6sXxZNmM/4P2bgy7fwXq0trS/LxpCXG6BFpBbW1
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws

Document the Apple Video Decoder. A hardware video decoder present on
Apple hardware.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Neal Gompa <neal@gompa.dev>
Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>
---
 .../devicetree/bindings/media/apple,avd.yaml       | 127 +++++++++++++++++++++
 MAINTAINERS                                        |   1 +
 2 files changed, 128 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/apple,avd.yaml b/Documentation/devicetree/bindings/media/apple,avd.yaml
new file mode 100644
index 000000000000..108b4971914a
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/apple,avd.yaml
@@ -0,0 +1,127 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/apple,avd.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple Video Decoder (AVD)
+
+description: |
+  AVD is a stateless video decode IP block present on Apple devices.
+  Notably it includes an ARM Cortex-M3 and associated DMA controller.
+  AVD is capable of decoding H264, H265, VP9 and AV1 on newer SoCs.
+
+  The IP does not change much, with changes being mostly the CM3 having more
+  memory and interrupts.
+
+maintainers:
+  - Sofus Forstreuter <sofus.c@icloud.com>
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - enum:
+              - apple,t6030-avd
+              - apple,t6031-avd
+          - const: apple,t8122-avd
+      - enum:
+          - apple,t6000-avd
+          - apple,t6020-avd
+          - apple,t8103-avd
+          - apple,t8112-avd
+          - apple,t8122-avd
+
+  reg:
+    items:
+      - description: DMA control
+      - description: Cortex-M3 code (unsigned)
+      - description: Cortex-M3 sram
+      - description: Mailbox
+      - description: Video decode control
+
+  reg-names:
+    items:
+      - const: piodma
+      - const: code
+      - const: sram
+      - const: mbox
+      - const: ctrl
+
+  iommus:
+    items:
+      - description: Decode related
+      - description: DMA controller
+
+  power-domains:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: mailbox 0
+      - description: mailbox 1
+      - description: mailbox 2
+      - description: mailbox 3
+      - description: flag 0
+      - description: flag 1
+      - description: DMA status
+    description: |
+      Notably there are no decode related interrupts. All decode related
+      interrupts are sent to the CM3.
+
+  interrupt-names:
+    items:
+      - const: mbox0
+      - const: mbox1
+      - const: mbox2
+      - const: mbox3
+      - const: flag0
+      - const: flag1
+      - const: piodma
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - reg-names
+  - iommus
+  - power-domains
+  - resets
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/apple-aic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        video-codec@289070000 {
+            compatible = "apple,t8122-avd";
+            reg = <0x2 0x89070000 0x0 0x4000>,
+                  <0x2 0x89080000 0x0 0x10000>,
+                  <0x2 0x89092000 0x0 0x14000>,
+                  <0x2 0x890a4000 0x0 0x4000>,
+                  <0x2 0x89100000 0x0 0x10000>;
+            reg-names = "piodma", "code", "sram", "mbox", "ctrl";
+            interrupt-parent = <&aic>;
+            interrupts = <AIC_IRQ 679 IRQ_TYPE_LEVEL_HIGH>,
+                         <AIC_IRQ 680 IRQ_TYPE_LEVEL_HIGH>,
+                         <AIC_IRQ 681 IRQ_TYPE_LEVEL_HIGH>,
+                         <AIC_IRQ 682 IRQ_TYPE_LEVEL_HIGH>,
+                         <AIC_IRQ 683 IRQ_TYPE_LEVEL_HIGH>,
+                         <AIC_IRQ 684 IRQ_TYPE_LEVEL_HIGH>,
+                         <AIC_IRQ 685 IRQ_TYPE_LEVEL_HIGH>;
+            interrupt-names = "mbox0", "mbox1", "mbox2", "mbox3",
+                              "flag0", "flag1", "piodma";
+            power-domains = <&ps_avd_sys>;
+            resets = <&ps_avd_sys>;
+            iommus = <&avd_dart 0>, <&avd_dart 1>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index f72ce07a4e38..5dd197078130 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2736,6 +2736,7 @@ F:	Documentation/devicetree/bindings/iommu/apple,dart.yaml
 F:	Documentation/devicetree/bindings/iommu/apple,sart.yaml
 F:	Documentation/devicetree/bindings/leds/backlight/apple,dwi-bl.yaml
 F:	Documentation/devicetree/bindings/mailbox/apple,mailbox.yaml
+F:	Documentation/devicetree/bindings/media/apple,avd.yaml
 F:	Documentation/devicetree/bindings/mfd/apple,smc.yaml
 F:	Documentation/devicetree/bindings/net/bluetooth/brcm,bcm4377-bluetooth.yaml
 F:	Documentation/devicetree/bindings/nvme/apple,nvme-ans.yaml

-- 
2.56.0

