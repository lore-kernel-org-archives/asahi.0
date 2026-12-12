Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.70.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073231;
	b=Mfd1VrFD4uxHw2kMhQCI/qhJqmUvn9JskqHVpARcLpbmNYl3GatfOWssYW9/lvVC/hp9
	 tPczhHbVVjKkCamKuAkuU6f2aq4oTkdIos/E8sQwV0wJucyslrRNN0xw/fDUbNJK90u0Y
	 EjPfM8kAEIzq6Ca3ShPoQUldzXlWuoRPR/0+MyiwBqmrkA8sg6bCmj65/6DYO6OnzikDt
	 X8afUjs0T9sLkvlVJ7uFpu24QgO7Zt1YxDe+7K706oyTXJ+RqWjxqgvgDYwe1rbKiKdSY
	 5hsYNHx649QY/xQUqkc0vyacByJC1tF7Efnra7IZ/gM62BpLxJ9mA+oAhYEWME3vHRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073231;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-JNJ;
	bh=5QJ66SRD3spkBSzNaM348p1tq8z86vmf36gbQmfnhRk=;
	b=IhthW5Mhi6Rtl+DNv+eDJLPXBYfhhPR5024yYUyE2Gx9V40hK2Q7bV+rbuhkMYOnvTtJ
	 0LsZDv+6XePDO2vM2oMXsAjDWVe6D5/U8gqSjpp6xT/+Yhaybv/aaRUcGy8RR3dFNFGr9
	 wM7unh8VZfijG7KdEs+HyoqtzsGwi+86n7AX8qt5Ov3Sb2pM0/pflhf+nDJLYjrFMpa7I
	 XQCCiVHoUHGxaSZDXwpUNMLmalHbgeaTilh92+8CBT32c8GSQlk0kYSLHfeNKkiAsaCcq
	 XOZ6nXjVaK22evJNJ3TZGzmT3dPzaN6JCPC2B5qBy3yagJ4M2rdbGtNZ2r56QBU6QPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aurorasilicon.org;
	spf=pass smtp.mailfrom=aurorasilicon.org;
	dkim=pass header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=XxMRG1iw;
	arc=none smtp.remote-ip=57.103.70.87
Received: from outbound.mr.icloud.com (mr-2006i-snip4-4.eps.apple.com [57.103.70.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DFC606A339
	for <asahi@lists.linux.dev>; Sat, 12 Dec 2026 11:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19DFC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=XxMRG1iw
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id B92B318002B9;
	Sat, 12 Dec 2026 11:00:28 +0000 (UTC)
X-ICL-RepId: 01a269e9-5385-7148-8f09-5ce71271ac45
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073230; x=1828609230; bh=5QJ66SRD3spkBSzNaM348p1tq8z86vmf36gbQmfnhRk=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=XxMRG1iwWBPfRQ79OKEhtIVEMEhhgiE2LvCUv9J7RHQ1H9eqDmhhD4cjTQibvuI+v8OakVWF94PD9trsZCwoYBr2OjFQiaYI1M4un3kTMGI6XWJnwaHaYZB8OKGrfB/NEEI3Mh1eoLT5rZ6bvB0MBJsD9jA4/m0fZ/ypRnVtv8cjayec1mgB+/qWdXYdP/XIwNmk8wYHuxGDOG49jFLhkiRolJuZTdLgGs7HvxGD5UKCTU5ky4hnNuAp6HDzsicgwu6MZaq1NTo3g+E5wwacKNIs2NWY6n0eLTteCj7cNjjv0pcu8bF5aqJt6ChHqiMoewBoyJWxYXxBmTQnjHzfkw==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id 2B59F1800315;
	Sat, 12 Dec 2026 11:00:26 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:11 +1100
Subject: [PATCH 8/9] arm64: dts: apple: t8140-j700: Describe the CS42L83
 headphone codec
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
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-8-54315d7a72ec@aurorasilicon.org>
References: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
In-Reply-To: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neal Gompa <neal@gompa.dev>, asahi@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dj@aurorasilicon.org, 
 Ryan Murray <ryan@aurorasilicon.org>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfXwhmwQ42r4/r6
 jXav1mhyxgpPbr2jwqDL+V4Wo1oMZ+j2gFLsGd1+qUpkpQS0d5Fsd1FKUJbg1prkN2tgFvyj5uR
 x7jOlcXlfg2VXt7AXMJ9ON87ox5mwXxVrh9yhKbV+YO7DC8T96QwttKGLGV5julpKayhPi456fC
 poQ0Xw+i8bYw3nUrjt8sr4edah3bc0vPhqDT0fZz6Hni9R84DTQJqURDF/lrieh4k+6FJzGurvg
 Zf6yJMXO3sss7iCuju7VrarPMBIdzFxAwCbxSbuk3Td1l67m3BRgcgUJU8CBiEjhOeDDCuL6Cce
 gcELvUwKRnf4E8xEmElHsWiTRvk0V7ENXUyEWKTwViK3FmaE3DWScV4qPx8Lio=
X-Proofpoint-GUID: QpbbFz21tskjyRwd4vBCPiMr5c42FUNW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX8ojm0gwCE8yB
 SDpPNlBRGx7+XpLx2U+ekmC3JMmRFLZaS/PvENLTaEB5q4I/nJfrzrnajlYaTFEVcslebwmoKDl
 ZOCC5ol6tL/M9exHSY7q45dyLEFNorE=
X-Proofpoint-ORIG-GUID: QpbbFz21tskjyRwd4vBCPiMr5c42FUNW
X-Authority-Info-Out: v=2.4 cv=ItSL47/g c=1 sm=1 tr=0 ts=6b1d294e
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22 a=1eZBntpQQtp-Twv6SD3W:22
 a=VwQbUJbxAAAA:8 a=CKCxWeCRAAAA:8 a=vYYQ3R5SpU4VDMxQ0R8A:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-JNJ: AAAAAAABqn7JCjHZD/PMfDN2fYCDtsc+wCtl+QDrefo4Q7/UvjZOqIyuJzLVq76snEJG+y
 w4B1YtD5q2ZWPC2m/u8S6uRaTg/csk+uL1p4qX22hKnhY5wmF++XycMgduldKyZlX+8Iiu
 m8XGfG6mpXyNKzUjICktKAZ3Iwey+Em/7LpEhMhw8spaRTV8kW5lr/0IrXRhFHtr7o4aCL
 4s/F3LK/vpetdETUB+DnYhknKvCeCo1Ip28+cohj44n73RkKPOfXXIUP20qsfmx7zWLNCR
 HXZCFogYv2KhA6hXEQCb9mZiG7pvJexeD9Qd90L4ilyYDPSI9Mp37eF3leFOxh7d86GfSo
 adDhL+RfDbDjgfLMoIwB/3AlsSCbfiNmt8+wqPP5hGxkwTc1Sa2RfLqVwmX8d82QTHgwC3
 4ygo386rowQIaHvDKyM+mAV8OjLC47EiWe6E1EIUW4Wtpu1Vw8tyqHqCZZLsW6kQyeMCcA
 fdmHI2TlvJFig1EuX+Y9x0THWhRQloGyYjyevQKSX5+oFPMg7V79n9NTcKX145ztBlmcaz
 HOXVlNIjPV4+aJKGflLq8IVXeFANMaCkyFpABd/7bGd0AaFmkclWJSh4W/2t6FgTsaiczk
 zicTSOfzAuQjX4oG5ODFj+q4cAPtCIfacqj1lNegoBpzgMtt8ogobYnHpEw6zYGGYBFLeS
 orZuHGIeHM5wyKvixvXrfDLYaBkUX22cjAYglOiZnn7+djBpDJ+e86c21wQ0blOCuLt4J2
 7y61vuepR+38jbfu299SqFNZnAWgGbjE6AMY8Gbqfh6eLkEL8eq4GzQipbZU2iExMIpipB
 5Awhnxj3AczHevk3+DoAFNYm7xsaa+XcZEDH8xHiCU6xek7p+EPSbD/7SDrE5fr/CvY=

J700 has a Cirrus Logic CS42L83 on I2C0. The application processor
controls reset on pin 103 and receives the jack interrupt on pin 104.

Use normal tip sense. With cirrus,ts-inv set to 1 on a MacBook Neo,
removing a headset cleared both the headphone and headset microphone
jack indications. Reinserting it asserted both through the codec
interrupt. This checks the tip switch independently of ring sense.

No software supply switches are exposed. Follow James Calligeros's
M1 example and represent each required input as always on. The
physical rail sharing and voltages are unknown.

The codec allows a 2.5 us clock period. Use 375 kHz, the highest rate
available with the 24 MHz reference clock and a minimum divisor of 64.

Link: https://patchwork.kernel.org/series/1199888/
Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8140-j700.dts | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t8140-j700.dts b/arch/arm64/boot/dts/apple/t8140-j700.dts
index 8d4ecbc61..801a18e3d 100644
--- a/arch/arm64/boot/dts/apple/t8140-j700.dts
+++ b/arch/arm64/boot/dts/apple/t8140-j700.dts
@@ -10,6 +10,8 @@
 /dts-v1/;
 
 #include "t8140.dtsi"
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/sound/cs42l42.h>
 
 / {
 	model = "Apple MacBook Neo (A18 Pro, 2026)";
@@ -44,6 +46,37 @@ memory@10000000000 {
 		reg = <0x100 0 0x2 0>; /* To be filled by loader */
 	};
 
+	/* The codec supply inputs have no exposed switching controls. */
+	jack_va_reg: regulator-codec-va {
+		compatible = "regulator-fixed";
+		regulator-name = "jack-va";
+		regulator-always-on;
+	};
+
+	jack_vcp_reg: regulator-codec-vcp {
+		compatible = "regulator-fixed";
+		regulator-name = "jack-vcp";
+		regulator-always-on;
+	};
+
+	jack_vd_reg: regulator-codec-vd {
+		compatible = "regulator-fixed";
+		regulator-name = "jack-vd";
+		regulator-always-on;
+	};
+
+	jack_vl_reg: regulator-codec-vl {
+		compatible = "regulator-fixed";
+		regulator-name = "jack-vl";
+		regulator-always-on;
+	};
+
+	jack_vp_reg: regulator-codec-vp {
+		compatible = "regulator-fixed";
+		regulator-name = "jack-vp";
+		regulator-always-on;
+	};
+
 	reserved-memory {
 		ranges;
 		#address-cells = <2>;
@@ -52,6 +85,25 @@ reserved-memory {
 	};
 };
 
+&i2c0 {
+	clock-frequency = <375000>;
+
+	status = "okay";
+
+	jack_codec: codec@48 {
+		compatible = "cirrus,cs42l83";
+		reg = <0x48>;
+		interrupts-extended = <&pinctrl_ap 104 IRQ_TYPE_LEVEL_LOW>;
+		reset-gpios = <&pinctrl_ap 103 GPIO_ACTIVE_HIGH>;
+		VA-supply = <&jack_va_reg>;
+		VCP-supply = <&jack_vcp_reg>;
+		VD_FILT-supply = <&jack_vd_reg>;
+		VL-supply = <&jack_vl_reg>;
+		VP-supply = <&jack_vp_reg>;
+		cirrus,ts-inv = <CS42L42_TS_INV_EN>;
+	};
+};
+
 &pinctrl_ap {
 	uart4_rx_pins: uart4-rx-pins {
 		pinmux = <APPLE_PINMUX(85, 2)>;

-- 
2.56.1

