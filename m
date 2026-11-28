Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.86.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903380;
	b=HsFEJdkz4Tltzwzbmq2M9R0movFGfih4KZPHrruC9ni68rbGgD2HHwaTI8g1Nz09rrFS
	 QT0Ry/K8SR1WqmNrU1hYUsXzBByUZQoOpNJo8sB8JkFqlv4kyECdQ0t+opbDpXb7FTqMz
	 ZuuT9NjJrBev3Vqr0zOmvaDvpRqiS3UCsnxSkCrGU5/DTvrt6+sK3sm2GGG8wRFSWTsQz
	 xBaAo/ns53PGt4Y+Js9/hnSk3tHaSa26uTh2X890NQVh4eOUVh9dRD16JW0Bpe+uGL8IQ
	 zvXXqORfWKC26eGne/VBm/RlzV9caNqkWSCQeODWThouVYNc7YLpmHXTJITGijfi7gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903380;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-JNJ:
	 X-Apple-Category-Label;
	bh=bHyAw2MG+oHCIz55hRRvqDwMzcpMBeMCiiGPtY+Eifk=;
	b=M347G99p/II/AsT5qtQCQi6x6E7AG2qZslIibrs7bWpHfzuXoekHi2USjPbMkq85uKWO
	 Q8SRVoeWdKVhpSUFIErJnnreJdhNjCg0uHaLKy1j9qVEbPTv6AAfdg+qIrZsLcS53roqc
	 UxzbZpbr8B+c8Tq+KyyNuyQJarypfTXD1PZ51pf2b9yXE55CwfzIojXmrwAM7le+rxIKd
	 dVYjV1joLicFcqdJaA0KbDQjdW7jmx90WOP0izV5uUec8GaXw/Vh1twnhPLup22L2tJBT
	 5G5XqEqyOzwBjTUsb1q9jaF27VStpR5TcpdoaFlr+fK1H47HeCbvWmQjO0c+lBRliaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=ZPbOuR0L;
	arc=none smtp.remote-ip=57.103.86.156
Received: from outbound.qs.icloud.com (qs-2005c-snip4-5.eps.apple.com [57.103.86.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEDE0606A6BE
	for <asahi@lists.linux.dev>; Sat, 28 Nov 2026 22:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEDE0606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=ZPbOuR0L
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id A02641800294;
	Sat, 28 Nov 2026 22:02:52 +0000 (UTC)
X-ICL-RepId: 01a2242e-bcf5-7c1a-ab50-cad74c516396
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903377; x=1827439377; bh=bHyAw2MG+oHCIz55hRRvqDwMzcpMBeMCiiGPtY+Eifk=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=ZPbOuR0L/vUVw8qOWoHLg9P5HDiD5o/1ULb1cRpqpf7f07dTVlay7dOCWEPkntP5DLJ2Spx77+ZdRML6bF8rFx2W1XvLdjlC9Phq1iyaXZ6NOYqvUuZYAN+h9G+xO14FSwT9Zd1Nd5X9jrUSodjGJSUTdMj1VfG9NsMuNZlcsuCeLE5dDQzN+3ztRF6M/J/y7FTqd7auzET5nIMH6FJhCCEyIe4etexnt65ErInrnMhWntp3U5Pz3mIhyXGwcMjKLghdS8oVZU5vL2N9VAbRVxtonO5gYR8AwvM584KSRn/irTrkC2Pb4oGPntKkCkc2Ni4u5wRWDFcETxvaYgCcnw==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id 2B4C91800201;
	Sat, 28 Nov 2026 22:02:50 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:31 +0100
Subject: [PATCH v4 12/17] arm64: dts: apple: t8112: add avd nodes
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
Message-Id: <20261128-avd-v4-12-35ad7d52c842@icloud.com>
References: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
In-Reply-To: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sofus Forstreuter <sofus.c@icloud.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Authority-Info-Out: v=2.4 cv=MqbHeGae c=1 sm=1 tr=0 ts=6b0b4f8e
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=M9Sav1zvfn_GK7Wt-FcF:22 a=v3ZZPjhaAAAA:8
 a=9kiG86roBcscNhQ-f0AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX+bLomb/30ir3
 xu9n9qilQ6/ih6Cce+PkJTiW2af0oZfiCUAP+5dZK5f1HOzh6HFFyUxWgwWvCe5uMu55VZ7doJf
 OMy3gaWHwJKSOez03JGhnbSsx4g8CbOSP4gj8ioZbNi3kh31t4oprMhzdPzQsmCiw8bySluFXux
 B/0inK3x+Plmv+UddPHCEc4jjfjmiYOWI1KffO7uItcteQ6brSMtHO+ubGVol9rIj/v6r7jHHQl
 ScyBA/RRuizeZAIPAcQ9W1Dyf8tvMP07U2vItS0hFem2eF5E/tHm9Fp8h8EixZrx1MIkhbLvTzU
 nE/uGa9CIaRUechKvh7tyxPBYffIaRWnROd22jUy0rsvKS7rL/ZxgznLxLWWy4=
X-Proofpoint-ORIG-GUID: AL2hN5_VgXuyO46g__APo-TKyRZ8q5Gp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfXyhav62VBHS6H
 issunAKknK3uSr2gv3MCFxWo9O3P88x5yInP9fcd07mdzqiBS04GAFb/tyxWQmT2NZo401tpqwB
 P8yhn7mZdUCgOwHO8hd7Db1nSUAUCas=
X-Proofpoint-GUID: AL2hN5_VgXuyO46g__APo-TKyRZ8q5Gp
X-JNJ: AAAAAAABSY1ugmB6nqmv02VFKFAlnhM7OA54SVivlrCZOP581LZr1+vy1o1OAm10xuYlCa
 Cg0mOvhmvaQ1OKEOdbjxp8anJwyTB0EeNcJ3a6i1eVXTy83Qy1rOa4+wWVqYb0CJSIvd0i
 ZE7SPcNlU7KIwXJ46VHq83t7G0jEg1FUam9Lhaun33a4MpqkNEvhSM0wWPtkeAHIDo8K3r
 o3fVoTajr0sqvSaUHGp/Ras5y2dQv6B+1hATfQPABZLfR1JqIQIE2HRstFEx34YLVLSGln
 qo6PWldSImuIRoyu1XVyK6QuEpi0U8xL4gb265oVusQrRNdPkIEYRx9MwBS5jQEzAHGz4z
 mCCxJSuWaBX9qrT9HbH+5eoUidUsCT36tVowjZBx0rP2fKzXbwWWCKl6jNSdqFBIUVGc8a
 fJ0xq/Qq7GCzCkQ+MOlFLIs/yTPTL3pQWNcPpmo2MYfeYPJyEIJbcmiSOBDn+Uw+/E2+Pu
 ExjnidiSJEOPifBKXdqVCFyA3J0asKhmRpep1v42x8TF1FXTBQFvl/RQeImS/XpcwdvuLG
 F+QWc5+GcUJU+pXnybT442KNst2f16+uQ2jc1/cn1+8RcYTzZD8RqEqXv7E/7iFsr9PATD
 MgIhIhZ5QFAFDNW1SULYSGeCWFNsGMM9h+DnLz6RbMYxwxnyzfP3vNeXijyhD6EfIWCs8t
 tiAr1TDjsvclmKBiFiWshJijopaNZHOaUihY/F3zekNtkwHEyOlA2rKZao67V4cKRfFzu3
 4MbESg8P1SIac0qkYrEQBw58tXenUl5mD3Hnq7k824GpkMjGWDW4zXVcew6SnNlcqauBBD
 NE3wDWWhSA5tR2aXj+iiHwa6PJXw/0DnbMJIRDGv47fO44+RkSzhZ10a9Ud0MDmhlKur+x
 w3Hb3km3WV/K/mlA==
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws

Reviewed-by: Neal Gompa <neal@gompa.dev>
Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>
---
 arch/arm64/boot/dts/apple/t8112.dtsi | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t8112.dtsi b/arch/arm64/boot/dts/apple/t8112.dtsi
index ec248ca052cb..bbf123c8e120 100644
--- a/arch/arm64/boot/dts/apple/t8112.dtsi
+++ b/arch/arm64/boot/dts/apple/t8112.dtsi
@@ -987,6 +987,39 @@ pinctrl_aop: pinctrl@24a820000 {
 				     <AIC_IRQ 307 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		avd_dart: iommu@269010000 {
+			compatible = "apple,t8110-dart";
+			reg = <0x2 0x69010000 0x0 0x4000>;
+			interrupt-parent = <&aic>;
+			interrupts = <AIC_IRQ 674 IRQ_TYPE_LEVEL_HIGH>;
+			#iommu-cells = <1>;
+			power-domains = <&ps_avd_sys>;
+		};
+
+		video-codec@269070000 {
+			compatible = "apple,t8112-avd";
+			reg = <0x2 0x69070000 0x0 0x4000>,
+			      <0x2 0x69080000 0x0 0x10000>,
+			      <0x2 0x69090000 0x0 0x10000>,
+			      <0x2 0x690a0000 0x0 0x4000>,
+			      <0x2 0x69100000 0x0 0x10000>;
+			reg-names = "piodma", "code", "sram", "mbox", "ctrl";
+			interrupt-parent = <&aic>;
+			interrupts = <AIC_IRQ 667 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 668 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 669 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 670 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 671 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 672 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 673 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "mbox0", "mbox1", "mbox2", "mbox3",
+					  "flag0", "flag1", "piodma";
+			iommus = <&avd_dart 0>, <&avd_dart 1>;
+			power-domains = <&ps_avd_sys>;
+			resets = <&ps_avd_sys>;
+			dma-coherent;
+		};
+
 		ans_mbox: mbox@277408000 {
 			compatible = "apple,t8112-asc-mailbox", "apple,asc-mailbox-v4";
 			reg = <0x2 0x77408000 0x0 0x4000>;

-- 
2.56.0

