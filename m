Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.86.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903380;
	b=K1qLHktajnhDGBsSty5X95n0+V4Nl/AQEKODYTu5vAlKW3tHWjwGB/7lgVl2QHMc/TPB
	 qqJZSmG+y/KgRa0MFGKt8CfsYFTS1NputWZDjTdsH2jptZAXvKdwQz63vAdiqjwoQ4CJT
	 UyHefUFphgZu4Y8kUXC8CsdnYA5nQJVgSuTsS1SpBYECcjUISohPj7fnrAsD9Onpxo9ph
	 HGbwlTlzCzCXMJXn2N+DhyJLiiS5tE86vtudeBy7dkreXa/TF2D0+c2AA3gIz384XZu+O
	 sszpnVE8eBjx3ODg5k3Itm5xZ5w5s7sdiTmVwjccXq/58gL+Yzq7tEgYuBaf0orBI5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903380;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-JNJ:
	 X-Apple-Category-Label;
	bh=viMGcTYq/oQhX+gEjhmu/gv9pYmESFXqS75O2R4ZFyY=;
	b=5eZWnJ2WTT15bjow0OLNKNfECbSFm2ZT5wVz1mfSf5KsUvge19SxogzSOBbPXOYHeHr0
	 0yolgnQIsUe8bPr1GFZ5pJ6/dsGovYqpp+a6LZqs0Oyeo09oxobVecjbsuvNshQpV1DNO
	 fmK4g1UKzobuHcIQK58VDRdW0hv/RULu4kyi4ZdptX87B7NcE7vm0MENmq6Ne+r6BgIIk
	 tLaH1rqcf8NLxsEwGeUHdijKuzZy+JMrWBOq7Qvwxgl3S61O0nr8AzE09Ia/PxXQqEIgx
	 /8I8548kmLdGm5TBepxrIjQkpwKr4Fv4L4CBh4EiNoaD/8/ITAaVE7dh9Oe4xemFwOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=HqcxBoou;
	arc=none smtp.remote-ip=57.103.86.181
Received: from outbound.qs.icloud.com (qs-2005e-snip4-11.eps.apple.com [57.103.86.181])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0584D60A5BC7
	for <asahi@lists.linux.dev>; Sat, 28 Nov 2026 22:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0584D60A5BC7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=HqcxBoou
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id BEA8C1800296;
	Sat, 28 Nov 2026 22:02:55 +0000 (UTC)
X-ICL-RepId: 01a2242e-c959-741b-87a5-6f361f0e0a10
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903379; x=1827439379; bh=viMGcTYq/oQhX+gEjhmu/gv9pYmESFXqS75O2R4ZFyY=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=HqcxBoou9qGGtH5MERRAQS3xpZG8G3HqNvjD50rZel3m7p0c9BTYbGgbiIQKuMHYCIWD8xYpaOHM6CEMG2j659HDvkJsfiYqfwv4lZssKWcYJSdVB8tS2JOpjSWdBLYGn/0nyKro3E5Gw/r0sLUINc4CZEg4F+KQ0CefpYKqVsjVaa1V3X+bVRUObqx/XmoX4ZyMurr42ZRqItmiiofjLQ4QWDRnpgUlkkiHD5fRJh+3FobnJQFDwZHkI27l0yMgp7x4LjRvXm0WXf/nVSMIx+dR1PfEbN3hcWQLP/oHgnFoz96fYfrjy4XX/a6TER2XNJR+5oglACi976ssYZi2Bg==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id 96CE1180021D;
	Sat, 28 Nov 2026 22:02:53 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:33 +0100
Subject: [PATCH v4 14/17] arm64: dts: apple: t600x: add avd nodes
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
Message-Id: <20261128-avd-v4-14-35ad7d52c842@icloud.com>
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
X-Proofpoint-ORIG-GUID: yiVUYO-FqP-f2gfjc30eL04GEo5Wn9OZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX4L6W5nBUWrNm
 BzTWIT61frgoQhWTkvYwdLbmCSUxz3K1lg/pPdw/HV4zqlK+2JZj92G1Dw91PvknE3hZ8xGkJCV
 4llZ8hR/5z4o9XMD+/TyqYkDAhKHhrvqHRs2eXREGahihpE9CKU5foRvGOqLmvuodDYQYISkc/+
 d6/4n/NvowOBNgzMZlP6u1m0aS8KCDr0PElaY/P5LxhsRXUvOZSB+3NUTVE2oYozhM06uhplFp2
 RqpzZaVS4xdUFsdUhGXEN4W2c/0dQXPvMGm1msb7m/kffo+UGBudk1hQRNcFS9IAN/Jh33vh3Iy
 5Wb8LiZdZZU5Auvr9tmyuWAQsY9cmXk+uG7XGZ+N/uwkBtU8koRlC1M87Edx5c=
X-Authority-Info-Out: v=2.4 cv=F4vC5ahN c=1 sm=1 tr=0 ts=6b0b4f91
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=HxOO8S7qDNDRVQTpMkN7:22 a=0OSefl1wAvM1iDVUJ7Ah:22 a=v3ZZPjhaAAAA:8
 a=oI5ehSekA3XTy-s6cLkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX+sJZsUq0fjjf
 S2ElUmh14t6KKuKG0UDIlIP9WvdC7nU/MP/ha/2ZUq5xoF83vRfizmPAGJ8qaMq8T2y73uQR+mu
 GYQvw3uKNysMuJeqfOyBpJfXKgrCELU=
X-Proofpoint-GUID: yiVUYO-FqP-f2gfjc30eL04GEo5Wn9OZ
X-JNJ: AAAAAAABykK6G+OHQQOQrk+YtZHtSuBuKGmG/jlwWjK2FVXsWs+iIJdRMpb/0x/Su38Z/C
 3YoSnQd+/B8jSQ7qMF3dZaIATzg2zepDU8R6YxTiSWVrGWs9TYOcHYQ8VzwQAWNSPmRW9S
 Y2YicaQjRc6VKAA4GVg7uKiWeoOgf5BqFuQNqTdueLf+ubTgGLWWO4d/DsvidVLCBgofjg
 WItNvnc5aFYG6A1Zwe0EmTuHC/Nlkb7orkWRsuXROldppanmK5K0oCMLOV0ka1oHZaVluR
 9eObL5/os1KSylE9P3FLcnXg8dYsfrhoWuceMUHBmo2DgLz4kfwyeXZOgLaMvFB2oQXc6c
 DMbJlZjpMJAsUnBq8/1Ll6Abeb6XV3eah27Tb2vK1hFJAVAqY84/iU3rTVtvFaPzYr0rd1
 40GrYSAS+bStHrZvHrqheu3+zDydR6T97oWti3tRHd3vhNFHfUoW2Ea7AQknIN/LrXOsuB
 9bLBMhKOvzR/iO+F0nZuhg3sn/31VT+NuCzkbz59AXjJ9hDvDH1+zZI0TPjG63aF9gJbwj
 lkg1sCkILJpavCgN3RvXPfjshmXAK1pBc7ClzObUVtBnnaX8aMzRvT0yRpIy8DFsb0oX89
 ZApRsMEMDVdFk4MmA92KGoqoLMbPuC/1w+XpcOBQaY1bWbRPaeembY5Y+k31vNlJ7nH0GR
 IrG4TEt5Lp3Ewb9XG/LEF54T3qi1sQdNGMwXhcQwF1wW7GHkb7IxEXjgwA417Qq1hBiy+Z
 TfXgqrSy5hiei9iZsiFj3/6X5t9SBuw9pt9auCbEtSD7SXEsBLkhP8j+ZeLAtDnTwrPf37
 Zkh4X3TjTRATbZHPriNDVUQZPHchC1R3oQpB5gNe4Z0ZK/48c4pCBBXMOOJiX12vkfkzSg
 2iJNN2/jsG2eeOnzs=
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws

Reviewed-by: Neal Gompa <neal@gompa.dev>
Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>
---
 arch/arm64/boot/dts/apple/t600x-dieX.dtsi | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t600x-dieX.dtsi b/arch/arm64/boot/dts/apple/t600x-dieX.dtsi
index 7ab60873faf1..77e2772e5a4e 100644
--- a/arch/arm64/boot/dts/apple/t600x-dieX.dtsi
+++ b/arch/arm64/boot/dts/apple/t600x-dieX.dtsi
@@ -25,6 +25,39 @@ DIE_NODE(cpufreq_p1): cpufreq@212e20000 {
 		#performance-domain-cells = <0>;
 	};
 
+	DIE_NODE(avd_dart): iommu@287010000 {
+		compatible = "apple,t8110-dart";
+		reg = <0x2 0x87010000 0x0 0x4000>;
+		interrupt-parent = <&aic>;
+		interrupts = <AIC_IRQ DIE_NO 1018 IRQ_TYPE_LEVEL_HIGH>;
+		#iommu-cells = <1>;
+		power-domains = <&DIE_NODE(ps_avd_sys)>;
+	};
+
+	video-codec@287070000 {
+		compatible = "apple,t6000-avd";
+		reg = <0x2 0x87070000 0x0 0x4000>,
+		      <0x2 0x87080000 0x0 0x10000>,
+		      <0x2 0x87090000 0x0 0x10000>,
+		      <0x2 0x870a0000 0x0 0x4000>,
+		      <0x2 0x87100000 0x0 0x10000>;
+		reg-names = "piodma", "code", "sram", "mbox", "ctrl";
+		interrupt-parent = <&aic>;
+		interrupts = <AIC_IRQ DIE_NO 1011 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1012 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1013 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1014 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1015 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1016 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1017 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-names = "mbox0", "mbox1", "mbox2", "mbox3",
+				  "flag0", "flag1", "piodma";
+		iommus = <&DIE_NODE(avd_dart) 0>, <&DIE_NODE(avd_dart) 1>;
+		power-domains = <&DIE_NODE(ps_avd_sys)>;
+		resets = <&DIE_NODE(ps_avd_sys)>;
+		dma-coherent;
+	};
+
 	DIE_NODE(pmgr): power-management@28e080000 {
 		compatible = "apple,t6000-pmgr", "apple,pmgr", "syscon", "simple-mfd";
 		#address-cells = <1>;

-- 
2.56.0

