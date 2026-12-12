Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.70.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073214;
	b=FS6WSIIGK50shdZHaBetmaIsAUCJvrvd8hbmMy5UHK/qo5OPWrXQsdv0UPvJ4LT0IQJs
	 BMvCG9mhj5odqyMt3MUfOnmi/IfaKPF/545njiDyCi8oGLUIDr4Mr5x0PtvHvf/4pJR8U
	 J9iMJzOtYzUlgfucUxQqJpX1HqQEFDxAS9Ba/tNnW7Dh4tdmmBH9ejzybvBnfboKV0lKB
	 Iv8yOx8oHJiFy/qkyLLIPzsvRQoLQczNEwWWrym4KB14l1SCrTMGm5C32+dOJ5wTAKd2q
	 tM/HKkW8pV11oAQbLIS+zEgtfK1INWumXoj5v9OLBSIzof8c7BLsA10R3/wtTw4RuLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073214;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=ZDrkgyRB6cNWSD6mbxHF13FWRsKUXIz3i70IpexXNjk=;
	b=5dHhoA81vPvXL+0b96U98QCZAmIXluhtcemiuUaQnWwUxiEfMxisHxf/h7EtzR5hZKLk
	 C+QWh54yTRE4mAlr5OIwmmCNdpUJUOEdkhWjHhY77uE12fXxg83N7vfTxonxyrkMeoo3F
	 tIuVn2gmBgI6n/t/vdyHIBTtEWrsfTV5NCj74ZmAj9aTGqzIgTXwfg4BPxQy2B41qaGUn
	 E1oN9865/GAS4NiD52WvjtES6SNb896MqpOcFhqVSmK39h43Dvyv+w5zxcPfmKYRqevUw
	 zVRcloy2BgGk2bj5Zj3x44FP5kDXkeUHLKMIkOCeNIK1f+ywSsCWP4Q3Fkk4pAeAeiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aurorasilicon.org;
	spf=pass smtp.mailfrom=aurorasilicon.org;
	dkim=pass header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=ReCag7Mu;
	arc=none smtp.remote-ip=57.103.70.116
Received: from outbound.mr.icloud.com (mr-2006l-snip4-3.eps.apple.com [57.103.70.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6396F606A682
	for <asahi@lists.linux.dev>; Sat, 12 Dec 2026 11:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6396F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=ReCag7Mu
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id 3CE0618002A9;
	Sat, 12 Dec 2026 11:00:12 +0000 (UTC)
X-ICL-RepId: 01a269e9-1345-7358-a5ad-4bf0b6313583
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073212; x=1828609212; bh=ZDrkgyRB6cNWSD6mbxHF13FWRsKUXIz3i70IpexXNjk=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=ReCag7MudHimC20fqbG834l2nKrSQ3fGVE2y3nP7LAZufVuYMFJBQSfpRTs2FSclm6B2LhzN8bW+vPnVVikX8cUtPiv1FsYjLUZa2ZmdoeEaABEbpWz0OK5nMfaPu6nHIZ7G9Df1Q/SoW9gvb28ARey0nPurT/SzHPemkf+/7MoHa0SBuZorRNBBL0BAuThvrCpBv2J57tZdT7rdetZx/dTjPyEgeA0HcCAm4sbNT9ndbUBdJsYIutWpHsIMoDoz+Z4SaWZ6KXQiqcyExdYJSOm8vfzHMi1HTB8HJqhf53oCgS31uqZRVEQpf4Zls0BRQrcEpyFZy3oWYvGsoWuTdQ==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id 14F6B18002AD;
	Sat, 12 Dec 2026 11:00:09 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:04 +1100
Subject: [PATCH 1/9] arm64: dts: apple: Correct the T8140 and T8142
 watchdog interrupts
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
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-1-54315d7a72ec@aurorasilicon.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX6vspnMT4Fmlq
 p3H8rSWw3sVcERKehBoOU3oFvLZ4rmv7tFaGs1hEbaPR6RDFxpfq08kCe39e/fBOmbUeQhfkSG5
 jVap2ZQS/E86THzTssCES7bGExgCzqk=
X-Authority-Info-Out: v=2.4 cv=KfRHIgYD c=1 sm=1 tr=0 ts=6b1d293c
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Lz8lNifEoAKVmCoaIBl5:22 a=EPDU2cQNRbYHwGr9Fgaz:22
 a=CKCxWeCRAAAA:8 a=g8HwdHM67uc5fIx-2GAA:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-Proofpoint-GUID: -jKbe-K1CHaIJi10i6TfJkSypzGOXiQ1
X-Proofpoint-ORIG-GUID: -jKbe-K1CHaIJi10i6TfJkSypzGOXiQ1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX3JOlhBAOqM/t
 2mpuyypTGb9S9mJZColWdKvvoZ+TeD7GX1YMXAbBg5cm4XhFUH/lSI6H1PgTlOjtZQTrslzSvy2
 lX3MNq5X9edwnPDuXIddSUw45TIQ2XROd/R1eZpF+O3ipaA/w1Qt9K+U7AvyQxCTIpe6iqL4TCc
 QLZLX9m5tF0pkmcD/EpOkLZlt8qCLJvssoH/DlovPTp3MdNcyfn19C2qm/VnHw8mmoZg8DnGC1j
 9hMXBld3egPdIdO+hwxxxBCmiM6FbmrDF4DvJzaZ5h9dU7zvzk/fCiX4x/SZz2czvZhKA+QEy8k
 pNQHUvZ0/UL8T9BvsZkgAN7H9WTQ0JjHw7WJjDAFETcGLC3qaZvbueOGEIjAjw=
X-JNJ: AAAAAAABLnXSEb3qWXTBmWOzsmj0dj4KJsGZYdyhCOzh+4zWPu0xPM1BbLNnsGM3v4nTT9
 iJ50GyQSuKypTaNUBhAGJdjH6IJUgyBjLgMr0vAOZIzbZoNo4lhKiTKTc+FOkp1Z9vcwfk
 2naUUFroiBpqFel7v2Ur82eNZG0IQhU7T3TsCPEb6MT9HpTL2fH1WIvEkshww4jDjkrWWg
 WB7pgGoDK2xTaENWVMHP73vkvneM/MCBl8t6gz+UxQJCckNQFc+arvFPgX8eCNj54BAtSL
 enWLbMq3ZtnU3hAmtvKzRm0rAO6DFB1GyQL+Fos/RrA8OVqpij3qa56gApgGXjxn/86RrD
 j52iRZ4VNXhAWAgiAE0NmwnEIC/70j6dJ8eplzqKzPyruRUZQ2VYPx/6kDx4a55S+7tQCc
 wcW0055If2y1UAUW5ziEbvW2xRP+mMltOy80tbIbQVDXr7cbgvH2UrpdR4TksArq9ZHZkZ
 vHOPw1/C0vTqcaX9A+0bU8NVkjamCssPWv8Ufscfv7QKQfqY9s+HIWNCitqI2vgcM5OVLS
 u5H8G1HF+hEBtKY9z+/5ECfDSnaB6pT4dRDdHWmQDCiV7TcAuzLSIv10wUCATE8/Nw9vF2
 8hS4XQdAZfmJNSIxzR+ej3sCkWGCZ729YaZHoP7n8jRZl4p5HoDoQCfqCiEmboQu9C9raJ
 k1mxBD+h/j+WXz8w8kCR6jMYImCYV99O9df13yQrnZJ6RMQi7IZNIy4HsGQddYHy6G8B2N
 9Mu5DTozZPnwNMJ5Ib/9YwCoN1Bqv18P68cW6+71qV+NyVYvuQOLWDI3JhB83/55BkmsBA
 UkHjHaetUzaxNZunz913Fl4H1YZGH1o7t5F43Uh5HyyWLX6NioJzMsGMB62+n18jHC/r+C
 cHttotc9QY

The Apple device trees for J700 and the M5 laptops route the watchdog
to AIC interrupt 481 and 361 respectively. Both SoCs currently list
interrupt 507. Use the interrupt reported by each watchdog node.

The watchdog driver does not currently request this interrupt.

Fixes: ccf16d328c35 ("arm64: dts: apple: Add minimal MacBook Neo device tree")
Fixes: e0856d119ac3 ("arm64: dts: apple: Add minimal t8142 (M5) device trees")
Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8140.dtsi | 2 +-
 arch/arm64/boot/dts/apple/t8142.dtsi | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/apple/t8140.dtsi b/arch/arm64/boot/dts/apple/t8140.dtsi
index 676f6a19f..8d79c9f8a 100644
--- a/arch/arm64/boot/dts/apple/t8140.dtsi
+++ b/arch/arm64/boot/dts/apple/t8140.dtsi
@@ -206,7 +206,7 @@ wdt: watchdog@3082b0000 {
 			reg = <0x3 0x082b0000 0x0 0x4000>;
 			clocks = <&clkref>;
 			interrupt-parent = <&aic>;
-			interrupts = <AIC_IRQ 507 IRQ_TYPE_LEVEL_HIGH>;
+			interrupts = <AIC_IRQ 481 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
 		pinctrl_smc: pinctrl@30c820000 {
diff --git a/arch/arm64/boot/dts/apple/t8142.dtsi b/arch/arm64/boot/dts/apple/t8142.dtsi
index 3befa95fb..a8003d144 100644
--- a/arch/arm64/boot/dts/apple/t8142.dtsi
+++ b/arch/arm64/boot/dts/apple/t8142.dtsi
@@ -285,7 +285,7 @@ wdt: watchdog@3882b0000 {
 			reg = <0x3 0x882b0000 0x0 0x4000>;
 			clocks = <&clkref>;
 			interrupt-parent = <&aic>;
-			interrupts = <AIC_IRQ 507 IRQ_TYPE_LEVEL_HIGH>;
+			interrupts = <AIC_IRQ 361 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
 		pinctrl_smc: pinctrl@38c820000 {

-- 
2.56.1

