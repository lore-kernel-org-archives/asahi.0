Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.86.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903379;
	b=nIN3fvpmodse1bPTnWixrime4ZZGN0aM04e5uMjmL7SRvUvl/ZAlvjPYrALyDmfsEcZf
	 s7sKx2JVhe9/6wk2sC28giSULsQuiCwVkmZ+7dzqlVFv9bhJcDqd/k4VxxUrp6WlDqnTe
	 bxQ0nFi3PuSMe66ndC0VcpJVhOAfBBBrKE6RlAp5UO097twpKrD4I7blUdxdtG3C0yxhi
	 jea8zDipC9VoJ5Ix2q/tNYZ2giCDInh3zI4nNGk7R8aQtnEBJnrYEFlDs65DzDt9UhQt0
	 rH2GqHvTOHQlrzDfozJxY+smuATYBSRp5iQAYUAhQ04XJZ/zkzthnYcO66kdQh0AuXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903379;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-JNJ:X-Apple-Category-Label;
	bh=Z7HlKZZ73mJ5Je7UbI9+gTP/l7R13/Nq1nEsaj4gR7U=;
	b=aKhjk3w1eSDpWoU3glwYK2rFcmtB3JrZV7Nu7LXcRPleOHDy6n+HSi83sxd96yZTARYi
	 boV959DCPaQ2LoKuHAThFucUAonHZqNC9dxnhLN1RgAGVAzdURIl38Fvq1E4jJG63lQz9
	 kwA3++8X2AHu6nSS4xBYiXiE1fxOF2uqrFWSew4HOL9AXvsREvaPpcoEXKx0ZmKOOOmdZ
	 2Xb3ICNIjLRMj3FwQMEm9EyiL0wh4U49mjcXtz+BVBdmn6xfNNAM9G78pQAk9afhvDC2/
	 oJ7GQLt0dSs/Nc5pbg/kerHS/yMdZ4suU5j4CzseujE0/B5+t679ijQwJ4H/AcXYs2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=PhL+Ob+l;
	arc=none smtp.remote-ip=57.103.86.248
Received: from outbound.qs.icloud.com (qs-2005l-snip4-7.eps.apple.com [57.103.86.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFE460A3828
	for <asahi@lists.linux.dev>; Sat, 28 Nov 2026 22:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABFE460A3828
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=PhL+Ob+l
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id 18DBD18001A6;
	Sat, 28 Nov 2026 22:02:53 +0000 (UTC)
X-ICL-RepId: 01a2242e-c2c1-77ac-845a-94c5f2d83e6c
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903377; x=1827439377; bh=Z7HlKZZ73mJ5Je7UbI9+gTP/l7R13/Nq1nEsaj4gR7U=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=PhL+Ob+ln78Sk8tmAQeAUQkqvV+EV80uh8waWjyrgl1PgISskmgpVeNEc8qFv0CEhiKh3TrW17vxJ42FvJTHT9J7/1zNvRP7FuZNwbwFTTiDu/YhgiA+uZXMkcaXhrtul5k6UV8BDzO+K/yvR8B0eLqFWzqXIhV8CuQJuQaipxHwgKFKRabm20UwbzkpNkm6g8Hiw2WrdqqydiDk1aFUDcJf1SwamOa8AC/8/G4iuIHRv48UfntUQ+Hy1cVlr2xh/vuvHXvQzHnMMmaoeiJ1GDUpAmGCLEvBhkqS8xHbzPSlsvlkD8bvoJTf/uykzmi1Vr8uB69ilMFBl01dXpT/wQ==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id DA703180028E;
	Sat, 28 Nov 2026 22:02:51 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:32 +0100
Subject: [PATCH v4 13/17] arm64: dts: apple: t8122: add avd nodes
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
Message-Id: <20261128-avd-v4-13-35ad7d52c842@icloud.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfXw+MMeo/XI8gP
 YUvixSQe0H8TvfH03nNKfsCZCgpDnalrKKyo0+tt+X4dvN8FSsu8BZ8aX1NukT5j89C3CgdCDxn
 FDJgs0VSoFP4MeMaOWOHw9S0fll7M69x1xi2AACHg20Bsa14eRbDSNyyW5G+IZX94OdeOO9B6In
 pwLyqLifZmUrsGNxRX+o+d4ZMklHQEJSy7CC0uVeZCWak9ZnZWqwKw+Q3kp4ZvZcaf5UQ4j6BZk
 lZ+hUhXZ5ScXaBr+YLPslJqBZyRu0Y4RhiMCxcKSgvFBdcIrrgnH9c0Eq82oQPOCPx6sjDUVjrH
 4GC6FxyorZFAw2pp84aGP3kRQeG+XX+VOBqm2yzZ23Sva7uLMfEg4Cy9VxhQXo=
X-Proofpoint-GUID: -YZAo1rdLVDhvc8AnGnL1437efF2eNK7
X-Proofpoint-ORIG-GUID: -YZAo1rdLVDhvc8AnGnL1437efF2eNK7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX4TtQPRhyBMp9
 ScioEZJTEOkOGYjSlEsyc4K5k+7V40jJHo8Y/sVF8P+jR9DfcKVyzN/mqyE5nioYOJzT1OQpDAA
 SjFEtDi+mM82VwmeKILmzelEcJtCyic=
X-Authority-Info-Out: v=2.4 cv=XZAcX455 c=1 sm=1 tr=0 ts=6b0b4f8f
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=wbbCu9YnSpm8ZdSLOl1R:22 a=_mclknXjrhVi08tC7Eh6:22 a=v3ZZPjhaAAAA:8
 a=rETEL0j7aIRCupOTUFwA:9 a=QEXdDO2ut3YA:10
X-JNJ: AAAAAAAB45DsvgEiMt910zLDxSPNWXy7AmvSRM0usYZHcOhB8rRRzMDtlh9tnSt298KjCO
 p3oey4L4m4ICNHwk0lSszpjNCTdXufNfB19IuzGEp8HUAKSz/K0topl0RUpg6aujZEEw0C
 4+laJaeVIAsoY2rrZMh8qcb+/7n8xjwEuN0UDttKSCo2EvlzF1X04ZNteWBFIrGsAVjSHA
 CVkL62lsqsqvgz5niiw1A2tbPeTPd1HdHGHUkbQsQFxvDG1wCLOhW4LWSNwlRzLRIeauQf
 3fMBgGTyI3osqQRl2wr8EnJsuMYFTOgmuIZ0DfCKTf9SsqVxxfX305ylv/QBrOadmJg7KK
 VRRoJ/1q7ffJK24FtwKJ89uPMXKuBNUESvDaqdslHh9U6oDJ/dG1XkWDwttPuR0KERzuyv
 bJBTlnGI3fRQj77EFrz0Xp4Jldd2d7Qj7eZody7t3dXMSyEXpdlYc2uAsEzoUUXaJQ/Fm+
 sBA9y9pOtAJaoBKBBUglO+YGTbALREuW+Rfq79ETwtbV3EvVwFO4xR7yJ+yCsDx0G3KAHQ
 P5nArm9jyYluo7JXqGyYIPl9bwW6gZJlCdgCPuAB683MEzL6zE2c5n8/cV3ip1SH+YHVQB
 peiuxvm8QdsEqLE3/VavHqTFyve/NlFsQZhXLspV5uEQx9YBLYT4GloUkbibdRMYSbnBdk
 2oJBXiMo3h5SCW1dd8QYPsBJpOiDyuXL3Vhu/y8lJ5zGjj3bvGeaHQtn1JuIvK3Oep2ibZ
 2JXYleuHpMquQEAnX/n1RA9STdhbM45w+6U2/jnA2LVZCnkAFM6HAH3qnKpHKjIcoZj+3b
 k2U9Pn3AWwM49qRT+CkApRQ11Gf6rv2drahsQqGAyuUJI0n4QS7PNSmNIvrluD8FVkDvVn
 rQ6fhNMiT2Pqo=
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws

Reviewed-by: Neal Gompa <neal@gompa.dev>
Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>
---
 arch/arm64/boot/dts/apple/t8122.dtsi | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t8122.dtsi b/arch/arm64/boot/dts/apple/t8122.dtsi
index 52257fa22631..5f73ad9b247e 100644
--- a/arch/arm64/boot/dts/apple/t8122.dtsi
+++ b/arch/arm64/boot/dts/apple/t8122.dtsi
@@ -190,6 +190,39 @@ soc {
 		nonposted-mmio;
 		#size-cells = <2>;
 
+		avd_dart: iommu@289010000 {
+			compatible = "apple,t8122-dart", "apple,t8110-dart";
+			reg = <0x2 0x89010000 0x0 0x4000>;
+			interrupt-parent = <&aic>;
+			interrupts = <AIC_IRQ 686 IRQ_TYPE_LEVEL_HIGH>;
+			#iommu-cells = <1>;
+			power-domains = <&ps_avd_sys>;
+		};
+
+		video-codec@289070000 {
+			compatible = "apple,t8122-avd";
+			reg = <0x2 0x89070000 0x0 0x4000>,
+			      <0x2 0x89080000 0x0 0x10000>,
+			      <0x2 0x89090000 0x0 0x14000>,
+			      <0x2 0x890a4000 0x0 0x4000>,
+			      <0x2 0x89100000 0x0 0x10000>;
+			reg-names = "piodma", "code", "sram", "mbox", "ctrl";
+			interrupt-parent = <&aic>;
+			interrupts = <AIC_IRQ 679 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 680 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 681 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 682 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 683 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 684 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 685 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "mbox0", "mbox1", "mbox2", "mbox3",
+					  "flag0", "flag1", "piodma";
+			iommus = <&avd_dart 0>, <&avd_dart 1>;
+			power-domains = <&ps_avd_sys>;
+			resets = <&ps_avd_sys>;
+			dma-coherent;
+		};
+
 		i2c0: i2c@2a1010000 {
 			compatible = "apple,t8122-i2c", "apple,t8103-i2c";
 			reg = <0x2 0xa1010000 0x0 0x4000>;

-- 
2.56.0

