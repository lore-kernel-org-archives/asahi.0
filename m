Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.86.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903383;
	b=l0TSg5EoA6bdMtvSF9kYvfJF14Wtg8D5S+jtH1UlX6ONDwZcQWlr7HBXTbX3PVU5t9kF
	 9SoGxgzRqiqrKtDEWobGpQ6YXe9VKK4+vM91R9/fwS8OuSDspZXCiPSBG5ttHmr0Ui8rb
	 K6L4JTk6pvciQr6i/CbTKXgAbFxJuv8gsmP6DQ1gK+60h79Rh2KPSpVpJuaqfOtE7a6xx
	 lpbakuVDURUCKKn7q8WkZixxO3uZanIMdl1e4GxDq2OuQvEYDOWtiChEU8Cpr51IGBQgB
	 uziPwzRNkFu8bZH0IA/7kfuXEx4M2fODO3G5EJWKDI0kP0UkWYHmfyyGuP2Hkwtttfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903383;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:X-JNJ:
	 X-Apple-Category-Label;
	bh=K0HTDalcPaAyASMyfDGgc8p0YN4QvD+yZQPbJnRsXr4=;
	b=m9XIRQqeIyrQ++6+l9rF2Lo/GxGc4xYAyvZ3UWruWefkK2G/YcRI4DrqzRYMRbmsqPJC
	 GMy1y+G9TMXrjs3mNIqugQVSZ11aXkBQpuYnfhmZqI6ojEVFD/29HPkisXDQHLgsf+Fx+
	 3E5qrlb/iKTyljS456mkIFXYSzilcH9AM7RjUtDh9d/KlLKL/72GW81z5Gf1lvA4SSN8K
	 wmSVf1rtjiGFYswNDEaC6aTnFNLjrQlo7FgIlJjTKwkqEofOJT9s72MTc0b2Rjmj9NEOz
	 UkCuWEMs5q0R71a1wQsabgV1NsJovNcDrflYsRYLHsqBaZax2c+JSAuTt2EkmsF6vJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=ywz0sPH7;
	arc=none smtp.remote-ip=57.103.86.140
Received: from outbound.qs.icloud.com (qs-2005a-snip4-10.eps.apple.com [57.103.86.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5397860A6F54
	for <asahi@lists.linux.dev>; Sat, 28 Nov 2026 22:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5397860A6F54
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=ywz0sPH7
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id D315B180020E;
	Sat, 28 Nov 2026 22:02:57 +0000 (UTC)
X-ICL-RepId: 01a2242e-d149-72d1-b4e4-b78438a2e2ea
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903382; x=1827439382; bh=K0HTDalcPaAyASMyfDGgc8p0YN4QvD+yZQPbJnRsXr4=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=ywz0sPH7UVfmYxwxqfT0bLeVwE/gTV/jN6jbH6awMaRSkvo7AoGSxe2VIiXi4v4gKivEIjOFdIC6Q7KWC9E7JXf2x40C8kMRCRXrnDTGXsyD0ZYBCa+WfiNOmh1aIbEQkLWqHvp8crrzf3znavsGP4sLo9VxjFaVHJ2AxJ7VO3NMzWyJ1jRbA87an4LAAzbalXPEipTTX+jZxB2UIgSxN8XNZ1qhPCl5tvK4u+OTmpHVS7KcUWtL7cwSHZ4UWIAHAj9QaZKGeunzw6SDMpg+/BEi++qKSkPzj63/E7EbI0XEZc8YDDPFnRABiDl0THI1U7mozFdGnoSvT+w82Ofs7A==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id 562CE180028A;
	Sat, 28 Nov 2026 22:02:55 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:34 +0100
Subject: [PATCH v4 15/17] arm64: dts: apple: t602x: add avd nodes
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
Message-Id: <20261128-avd-v4-15-35ad7d52c842@icloud.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX0Jwg0Bnnw5T2
 YWFnkeYBNLWU/2yqu7VBngZzrv59TKiT8HpBlhMoPyMeAubvxXUbcmELLMKYkDXCa5vCYXLhRz1
 4HxPGhmDjjgSecELwvyyNOuN0mOMmG4=
X-Authority-Info-Out: v=2.4 cv=LsgHWXdc c=1 sm=1 tr=0 ts=6b0b4f94
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=DklAH-oqaN1iciwkUFA5:22 a=v3ZZPjhaAAAA:8
 a=oI5ehSekA3XTy-s6cLkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: F8nlD5_s4nVWcXQpovPK7evW7UlGercj
X-Proofpoint-ORIG-GUID: F8nlD5_s4nVWcXQpovPK7evW7UlGercj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX+YIVow3wYHYz
 54aYcZ6IJSUBHTZyG1LBN11uL7ADqYWGW6v8cIfT8E7rpUfLL33Nj3ZNf0RhSoBFdaggoA5lWzk
 lnev6oPt0wjAvdOm/dO+6t2M2OjShtgHyF+raB7J4szzAvp0DV8/gw8aC7A37LL3U8B3A11GQQO
 uXJrDtsmmZ3WcuUOBRGeqpjOfXXIxqWb1J+nIDfuaEkJHSxNrtEwACswlDAtDhvM6ttKMXdM1qM
 6V/RF10AeGvEQnrGnMDJ6ox0261qBtebkc244fAq/OT5XZb0DsII2o84OQFIbgg2P5dzQZI3BC/
 nZGOs6ZI7QbP3w2TtxecIEuNLo0uk/xNcCbwVmWDtDVqJzt76gEgXGDLVly+TM=
X-JNJ: AAAAAAABKFczg+PGtKOvC70tf9x/9njpFQgncyJrfAcKDYsJFEYP5m0fqIzA47GF2VcB90
 mjxZf+b8p//xGY+PH62xpUMJIXeRYkmUAYnjqdvArg5ANtKKwrcg6vBqG1e400s9Xu5luD
 u0AiY8r0q+7HAUNV2gc6y0cnKl/hLGfvMRpNXGA9sQB8Qek/l9IljWru3TYlEg4PW0WBJU
 ACZP6LSPR/QB3f5XuMavAKUoZeH7VjuheXOMOVjujAkrEowGNKsuw9l6ONFvNaMxy7f2W1
 yloNyCVqn5exF2myu0l4g25vIT3B53IRTTDcfCvC/Clpy3aA6YAWn88heFdEN4nXLm2iNm
 H7sFtKuFhYa4QZSX+AZ+7HixeAfkoMmtH4m3l5vWIbQUYfWqlpbWXQz9gCaUius3rZBARs
 y76s4QtWL0DncLDfnuovecziTXzHekFCw5uDLcuQsfeQp4vvrHziqLWsgUs2w43UJyveur
 5M+ly1qoYQrBzMJe2j/cHmPHFKxf8OZf8VZIOebCG6KqSQoaLUZ92doas5x0qq781vPCMB
 ZbxOe8YAssXMa6Uy7+focxficpMcSXzS2PKPbqRQUA2iTQIog5+hc8/d+VYw7fp9UWueYo
 bw69YwEoTOFKGCrms1TneCBZs3TIxUbS+i172l/VTZbNHLgH9bwmVUbvCx4xxqLdG4La53
 n4sUem0adJwadTfjVCnWqcBYQgDHafk/yc0qhl8TgSH6Hyna79UX1Aa/BsidcT8laBDAt9
 fCJ30xGcHyKfJ4WtBYKIkOfiKeUCQNbgHbj0FfxRbkZqZi6u8j/MCjc69TUoFiGGynQ2P2
 RYxPpTVhmAAf6MdRlcJDOx4ld1yOFidyBO5KisrT3Hr6T0ANLRmZQNAovaAIiifDaMnAos
 P/jbTgdWd9QG60RNQ=
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws

Reviewed-by: Neal Gompa <neal@gompa.dev>
Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>
---
 arch/arm64/boot/dts/apple/t602x-dieX.dtsi | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t602x-dieX.dtsi b/arch/arm64/boot/dts/apple/t602x-dieX.dtsi
index 4044c4f21795..3cccf103375c 100644
--- a/arch/arm64/boot/dts/apple/t602x-dieX.dtsi
+++ b/arch/arm64/boot/dts/apple/t602x-dieX.dtsi
@@ -24,6 +24,39 @@ DIE_NODE(cpufreq_p1): cpufreq@212e20000 {
 		#performance-domain-cells = <0>;
 	};
 
+	DIE_NODE(avd_dart): iommu@287010000 {
+		compatible = "apple,t6020-dart", "apple,t8110-dart";
+		reg = <0x2 0x87010000 0x0 0x4000>;
+		interrupt-parent = <&aic>;
+		interrupts = <AIC_IRQ DIE_NO 1095 IRQ_TYPE_LEVEL_HIGH>;
+		#iommu-cells = <1>;
+		power-domains = <&DIE_NODE(ps_avd_sys)>;
+	};
+
+	video-codec@287070000 {
+		compatible = "apple,t6020-avd";
+		reg = <0x2 0x87070000 0x0 0x4000>,
+		      <0x2 0x87080000 0x0 0x10000>,
+		      <0x2 0x87090000 0x0 0x10000>,
+		      <0x2 0x870a0000 0x0 0x4000>,
+		      <0x2 0x87100000 0x0 0x10000>;
+		reg-names = "piodma", "code", "sram", "mbox", "ctrl";
+		interrupt-parent = <&aic>;
+		interrupts = <AIC_IRQ DIE_NO 1088 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1089 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1090 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1091 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1092 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1093 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1094 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-names = "mbox0", "mbox1", "mbox2", "mbox3",
+				  "flag0", "flag1", "piodma";
+		iommus = <&DIE_NODE(avd_dart) 0>, <&DIE_NODE(avd_dart) 1>;
+		power-domains = <&DIE_NODE(ps_avd_sys)>;
+		resets = <&DIE_NODE(ps_avd_sys)>;
+		dma-coherent;
+	};
+
 	DIE_NODE(pmgr): power-management@28e080000 {
 		compatible = "apple,t6020-pmgr", "apple,t8103-pmgr", "syscon", "simple-mfd";
 		#address-cells = <1>;

-- 
2.56.0

