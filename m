Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.70.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073218;
	b=ExTy/9z19SQroTmLe4P2+fxp6Ycwx8wvIFi0tAHI7dwsX5dnhoN5QxKVHKdrBX7Bizrw
	 e7dtCMW9Ea+yWFTHF0b8lk1W03GSYHUxlxL8PSyFYqk4DQLCRq3VcIWdGNiMdlCUF45Ki
	 Avucb7VfZsNdzI0yz7FeaYb9fXSRX9T+lVJXn64wUrJT65BxCCX8i4NSUF4+0Ixm6UzKL
	 nXeCFaTNqQUj2G7fB5t7Rs2+DJLyimorm8mSrUwnqLgGNhL9XfyzfZzf63BR7U6cV32U3
	 Q7GOF6DDviC1LVPIqAYUTDTejjvwHq6lRdXxURdZKYyHV0FhSJF4Kk0Gck07ejuOZhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073218;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-JNJ;
	bh=E7JzbA90SE2lQJ/hv/9GOTeqX6cf8s83o3u7LcjVtfY=;
	b=FKJna3jxZl4lcUM3JPEtNCBh19tReiALKbqsR2+z6DwZR7XcFEQ0mf/VL6pBpfagP+tc
	 YqlEGY5WNYaDllqipPMjN2W4hIJ/SFc6Wecxvn9/oi/9BJtgegKVMyZWu0tgYd+QHb32r
	 atwEwbcCRBS/Sz824z6zlFDEaZDc5gFQAXtC3SI5NdmomAZWE4+K4WRDO0sTrK0iuZbME
	 CS8uJ97V15vlc6izDqrQCYk/Q71+mrcNHT5/BRuZZwZGs6I1LzTtNn+L8XpEgLr90Kj41
	 iVAMWtC1QLsfrN68hgTwJppKLcRBvSSwPXUhaDYy+r0nxaAt8/IRyXoyNkISX6Nm4tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aurorasilicon.org;
	spf=pass smtp.mailfrom=aurorasilicon.org;
	dkim=pass header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=IJ4fS223;
	arc=none smtp.remote-ip=57.103.70.113
Received: from outbound.mr.icloud.com (mr-2006k-snip4-11.eps.apple.com [57.103.70.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5E1606A69C
	for <asahi@lists.linux.dev>; Sat, 12 Dec 2026 11:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC5E1606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=IJ4fS223
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id CB75B18001E3;
	Sat, 12 Dec 2026 11:00:16 +0000 (UTC)
X-ICL-RepId: 01a269e9-252f-75bf-861d-1126a5aeea2f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073217; x=1828609217; bh=E7JzbA90SE2lQJ/hv/9GOTeqX6cf8s83o3u7LcjVtfY=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=IJ4fS2238yJfZLI9u2Yps+T1DPy427bgGqA2uUQExIjLZ0JtNs/lrXQ2u8dQKZluMZsBpf6e9ZFDQ6sMiEBOtunftAvPfw0AnSaY3Ywae6/cSK38ka4iPaGhDEoSm2aprMSu3taTGuXv0xayEFGqcaQYNsqA2Var4j0XqGEUIDBcQufYSas5bAW20FuJs8w8bRDR8fvPY+JXwCqniq3cy0Ti8Ii5PJvsP/8Tru5gtTg2CwzFqjDPwRV9oSGuJbRpKN+ftBnsGcT6NjyFVU1OkPHjvDqSju+wLW2nXSJN82zcHG87f3rmGZoUlnGpKsF4XZ0TeZNrSpTNb76KZOTSHw==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id A703F18002A2;
	Sat, 12 Dec 2026 11:00:14 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:06 +1100
Subject: [PATCH 3/9] arm64: dts: apple: Use the T8140 and T8142 DRAM base
 for the memory node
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
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-3-54315d7a72ec@aurorasilicon.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfXxBkqvOxa0G+S
 QkXNZtZy/aDCRWyU7Bwng11XLqeoIILaRkasmeURvB2U8FKa7TrBtoFvlqTKNexisCGjYbIP9Pc
 vUxLX/2x50WZfO55wZaBTz4Wj3rKc50=
X-Authority-Info-Out: v=2.4 cv=R6KWitRX c=1 sm=1 tr=0 ts=6b1d2941
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=sYGbS-6qQPZkdGeu:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22
 a=S9oidJ0X30WSrBQ5NySO:22 a=CKCxWeCRAAAA:8 a=_qlWH_JVopHehSfXIs4A:9
 a=QEXdDO2ut3YA:10 a=98DSvwJP-PC3Li7B9DIO:22
X-Proofpoint-ORIG-GUID: mak6Z2GN4d8oNfZHOAbl813fx2VWl-Ex
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfXx5RslXoY9iqo
 vhmcWvMY760KtMx4d5AIt+yTj93aVh+fqYBQnnjuf7e620Vo5TeZHojtO5GSVh/5AFWaVS9pAPK
 2ZY75d0k8I0KqQTDAxV99s7Aof5ISmAkTz68WLojc96F0ldfNjk1KLjSrSr+Zry7umhOEDuivuk
 3k3z3JvC2hxNOhSKT256dO1Ywdqo+orc4jXFAWtpnnYXqaV92xigBDSTpGEuuIYbSyCYw8Ug8m+
 jPQ89y9v0eidRNdFr5GXQLKk5mECgqoHGsSDwvckzyZdNl0+JSsUwzlIcibzXnohn6NGptAWrLV
 ILMOUSd8THLHbQPqD8HWCZj1pXf7I7uUVgckcUneJa77euZOAE+m6m4xPsZVXs=
X-Proofpoint-GUID: mak6Z2GN4d8oNfZHOAbl813fx2VWl-Ex
X-JNJ: AAAAAAAB2PqFtN/bzVrZOu10b/RUBWmqhux/2w35iCMvAFUdOzUM7pwFJIWqI3aZw5VIc2
 5RCe/KunPwxH0+J1VA/xEbxgGDcHDYGCpH0T5TzHFs4QEos5E8JulVG4gU4zJibQImfYAd
 l4JoyJQcxNYrlBYEe/8smCyCQdjpIfiE5hxg7xUJwvVCWJ5d1xs9/6SN0pSoa0hxC1h0uW
 BXdtAQc+mdwDK4qtGrROPdGTV6h6/0w2vepvOmvulYdL0t/N0fsoXTWDXv+gkrOeyovBpJ
 O4IiuS+OkcGdSV4mHhPw9ZlCDsiAKKCiMZLJ4iuBu4mBHjcsNYHUQKDMabHzNV7130EERW
 TIJ/ISxKRGgJP8hp/fKl5TGNMsJ6Q2IrnDqXdPslPpRvBQi/kt5KQJimdS9QZXm0kONnlx
 8WN9mcIVGqDWz2+HtUsw5dGL3zBC0DoadUdexK7lg2nnMPgcU21qNHtCuY+oQfXs8l+GbI
 xLaJjX8GUxx0YYWxPKr9N+Vq40f6b+YdEClNQxGxxkrnFZYHzYZd61peIAoaLgh2yXsvFy
 BRrb2INvVW5Hv++K7Z7vw8IarB6og/o7KzuIdEBl210n81POXb4l/qno4wHAKP5tcaTiIe
 Nnyah8SKlx9g4RQmTpr1fzlepHHoc9qhKJ4cJBmwn/bMCC0fmOY9A7YsMozjlx4AqTtbst
 0H8395LIZbRy/LKKNKJ57ojBAW4syLmlW3qy/a01Ap5iwb7T+UTqDxpArUcijAaW9hhtzj
 nZ1oZMqgdy1UlrBzVEZk006VdeQ3mmoXFHFj6iPQDg5lFHigSfm97jIxA3IUiOSiXuZbZf
 sMCp81WFQtRxnsOK0i4qZLdY+tRgk9Xp8yCfOVDFE/begzSS20QVOanM8oWBxtLCCttx9C
 zmwqnGDSi2onFEf07bQbrCxYI=

The MacBook Neo and M5 laptops have DRAM at 0x10000000000. The
boot loader updates the memory range in reg but leaves the node name
alone. Use the start of the DRAM window for both the unit address and
the placeholder range. The loader still supplies the usable extent.

Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8140-j700.dts  | 4 ++--
 arch/arm64/boot/dts/apple/t8142-jxxx.dtsi | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/apple/t8140-j700.dts b/arch/arm64/boot/dts/apple/t8140-j700.dts
index cdcd44e72..c83c31db9 100644
--- a/arch/arm64/boot/dts/apple/t8140-j700.dts
+++ b/arch/arm64/boot/dts/apple/t8140-j700.dts
@@ -36,9 +36,9 @@ framebuffer@0 {
 		};
 	};
 
-	memory@800000000 {
+	memory@10000000000 {
 		device_type = "memory";
-		reg = <0x8 0 0x2 0>; /* To be filled by loader */
+		reg = <0x100 0 0x2 0>; /* To be filled by loader */
 	};
 
 	reserved-memory {
diff --git a/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi b/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
index 28983a524..3fa15aca4 100644
--- a/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
+++ b/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
@@ -32,9 +32,9 @@ framebuffer@0 {
 		};
 	};
 
-	memory@800000000 {
+	memory@10000000000 {
 		device_type = "memory";
-		reg = <0x8 0 0x2 0>; /* To be filled by loader */
+		reg = <0x100 0 0x2 0>; /* To be filled by loader */
 	};
 
 	reserved-memory {

-- 
2.56.1

