Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.70.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073215;
	b=I8p1Y2ujejeMHq9FMLYwTMm7FCcgneURZUJJ0sytampKhjeZbLX+aX25Kg5n+Wv2YfwF
	 reBcqsTkFukW+KXk3XGjv4X6kfi1Obdm4s7kiVhPQQydDmm1MTloxYV5kIU439/0Bclw9
	 eHd3oqETQNXMuFobwSXh+vOefzQmXPfJ/0fBUfVS3RgO4OyOaUvVqqdRWak+lnFPqXIS+
	 QA0GQNzfE5sVAelHQw1Q7Piita9F8Ap+btomWMZ5sWKS/xg668jQsovo0xBbV4wmt+y8D
	 4QQzbLZEwnKp/kkDOyvhfsOhcuzy0Y3Dy97KSeOBo2GEQ4OKNr6Mq+sJ3ow6ceyhPAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073215;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=kvg53FUk8ZLBbcIV597ULdzKWN6a9xeftY8IRRstcC4=;
	b=iAVUTgw75GEKYLsjc/g/S3vGzyYLyJaxcgm0XScYkWoKPpOZET68IT+yo3CxoRT5CDs3
	 /Swf6BJYcl661FPdGBzoQLHejR5P1XUpF6m35zhlc9RsSsvpYVb0FM94ELF+9eOAPeaUr
	 3e/eLDsXy4wfHRHmyU4rROGaKvjAOlzysoaOV4JatSDdpryweX51XbBuFJaxWung2ssV0
	 T619XrNfIQDfSGqCBg3C4Fr0Ds3G2qdvOn0TrZXF/F1tyeJPj4V52yWvFzUV64b3gPawE
	 DjR/2CzBAGv+8/Fd5hefkLJj1TgPt3xqLp3z4xzC5QeiVixgAbRohl9eSsdqSMe16rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aurorasilicon.org;
	spf=pass smtp.mailfrom=aurorasilicon.org;
	dkim=pass header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b="QGNju/mC";
	arc=none smtp.remote-ip=57.103.70.6
Received: from outbound.mr.icloud.com (mr-2006c-snip4-3.eps.apple.com [57.103.70.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70650606A68A
	for <asahi@lists.linux.dev>; Sat, 12 Dec 2026 11:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70650606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=QGNju/mC
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id 7EDDE180028C;
	Sat, 12 Dec 2026 11:00:14 +0000 (UTC)
X-ICL-RepId: 01a269e9-1c24-7232-98da-31783eafbae3
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073214; x=1828609214; bh=kvg53FUk8ZLBbcIV597ULdzKWN6a9xeftY8IRRstcC4=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=QGNju/mCK7egywB/uUU7TbaozZSvCReS3InFYpnSKUr8Hp3Sb+ufFkHxc0mgOj9w2foUtOQ4isnhEB7X0omLz2q6QBVdRPDyjiGQH+th1uJuYD5g6Yk71Fhp3w3095oF3i+RYW7l+HuuKg74aXncT76C4ZLTMvxXm/mEk04zbKQHCXejd7nGNBjbP0nfqo3hFS6PN3D0lOPRXa7DnWPIPSJm1FnimxviF7DLTJbpMNXdxYC/V+Jd8yWwcKMVrS35SQNxlGtCsegJnEr1wEqrAmLgjOFPOJlkozgtWOBH8Ui9AMIyRKeX/kizKcHyvZ1Gc3ftKmwTnEF8WQCnD+cEdA==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id 5EC6218002B0;
	Sat, 12 Dec 2026 11:00:12 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:05 +1100
Subject: [PATCH 2/9] arm64: dts: apple: t8142: Fix the I2C interrupt
 numbers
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
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-2-54315d7a72ec@aurorasilicon.org>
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
X-Authority-Info-Out: v=2.4 cv=YOgKWhGx c=1 sm=1 tr=0 ts=6b1d293e
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Lz8lNifEoAKVmCoaIBl5:22 a=50o8XvzfaAj-AnhJYp_H:22
 a=CKCxWeCRAAAA:8 a=h_euo9Sb4dAZXZ7L3_UA:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-Proofpoint-GUID: irCZGTWw9psm58sEGivCJ3oTZwUmDh1Y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX2VBjMy+jn1Pq
 qgnP0rL5G5vnnQsnR87blQlU4E+/4ailGhJfGFWKQ/WGQKIdrusQviGVb6GYzsnQLJw34iZtALb
 LOK0TMzlltGdMzy5AygX53jbDYT7F/0=
X-Proofpoint-ORIG-GUID: irCZGTWw9psm58sEGivCJ3oTZwUmDh1Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX0ZZ+tMJT7IP9
 xoAlWai5Mg9EJjGWNaSXe4ByzAjODwDAeJulYUcCNCHkT65RksWv95/7adGV+TQykLdxxvt7An5
 gdFB9jPcljAdWL4kc+Tx0+CInuVgqmny3V1AF62XCydYf2RbFA4NOI11GDAdw07EgQDndHGmHFF
 iQrgmbaJXf1MivoLFSr0R1eo6gj77Nr0R67t/zQnscLZdM7qsHWSzhmTEBZG6IfaxjEHk0e7inH
 KwaCeuF1rJoQTZ4eqUq/6fY1pbCvy4cq+l+9vnuLvFQPFP5/u+52mye+V4HnC+SliBx6R21vp2O
 7nkNbb+r5I78LC0cObtgEj6cIeCFIw/cYeyj9BF8E7Yf69YdrPcgZnrGNfmJvk=
X-JNJ: AAAAAAAB1fWiseW5axzk6vzsTQyeGDpJ3ZaLOw0va0vrpeNqq0wrICL57wHHsXyL+A4X9H
 kb7H/0GSGqz56L+2oWOMBzzCoxDVLVUmoPT5lI4WdXMqG4QiZIUdx2EoWJBHQyrwoKSufn
 EEJUlWdzS/luEz2ZN5Xj+F2Hsx9pbswEsthXlRVG5AXW+WrSY/7Kdg8aBRU4XB+ewAkeTC
 lXmTr5mx/NegHtlMcCW1e0zvyMYPWA2iGccu6cXywA63mJKFsJ/UmxUdZcMI8b72qzIZbJ
 etgUJT7Kc7uAWY1HqXw8DCFTOSMvCpg+5k3LujwW1XPxvoR1noH+SwWlc0sU9OiTcBvt5E
 rHaSw7ufXsukAGn5hdO7vFGu2MOEGB94kalaVGoYrtzdYlXUU7l9vn1acWVQumD6Ailf/9
 AJqlc4bfo2OHQFyCcRHKl1HEP5WIwGhCMb+/+HMOYZUK7kZCO11FTFpOxerfPlti4dJnK6
 PdBHbQ/9i+7o/1aUAJ7c5FfVPwsEHp+XwL+MApOAVPPRzRFZW5+h3AZV7NBtjHRXYJOXuo
 EPplB6SvDY/sqAiNtyu7JLEs1JJNy4VK6sjozYO32/R1rb9MY/PQTHOlxcCVLH8dJUHigR
 h5z022dqfOD6Phe4JBs0nqapoIUu3puuZI4lxbq1luZWnEHgdpIfoveu+wu71vhPnMdk7a
 vgGtNsu3VLWKtvIFe/O9LkMZlX/w9tGN3zf8conJ3Wb0HjCSUuyq5IcFj3UuWxYTumhOUz
 kv6sHQM3E1mamLc6y2G9SjpTscu78DUGNOeR5Ew/QXu3M6oXGSl0PzIMpeEjI2SA2idL1P
 xWRdtJKgmkE+RqA5PHksGZDDjzMHVpxyRwIKD28QEaxYcgFP0tKoW/pwKEBfJ8qbyLuG8f
 a7IEZVHLFwRKQMNpgcTOTK5BX3hA==

The five I2C controllers on J704 use AIC interrupts 1247 through
1251. The three controllers present on J813 and J815 use the same
numbers as their counterparts on J704.

If the PA Semi driver successfully requests one of the old interrupt
numbers, it waits for completions on an unrelated line. It falls back
to polling if the request fails. Use the numbers from the Apple device
tree before enabling the buses.

Fixes: e0856d119ac3 ("arm64: dts: apple: Add minimal t8142 (M5) device trees")
Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8142.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/boot/dts/apple/t8142.dtsi b/arch/arm64/boot/dts/apple/t8142.dtsi
index a8003d144..eb0ffc6ea 100644
--- a/arch/arm64/boot/dts/apple/t8142.dtsi
+++ b/arch/arm64/boot/dts/apple/t8142.dtsi
@@ -391,7 +391,7 @@ i2c0: i2c@3a5010000 {
 			#address-cells = <0x1>;
 			clocks = <&clkref>;
 			interrupt-parent = <&aic>;
-			interrupts = <AIC_IRQ 1062 IRQ_TYPE_LEVEL_HIGH>;
+			interrupts = <AIC_IRQ 1247 IRQ_TYPE_LEVEL_HIGH>;
 			pinctrl-0 = <&i2c0_pins>;
 			pinctrl-names = "default";
 			power-domains = <&ps_i2c0>;
@@ -407,7 +407,7 @@ i2c1: i2c@3a5014000 {
 			#address-cells = <0x1>;
 			clocks = <&clkref>;
 			interrupt-parent = <&aic>;
-			interrupts = <AIC_IRQ 1063 IRQ_TYPE_LEVEL_HIGH>;
+			interrupts = <AIC_IRQ 1248 IRQ_TYPE_LEVEL_HIGH>;
 			pinctrl-0 = <&i2c1_pins>;
 			pinctrl-names = "default";
 			power-domains = <&ps_i2c1>;
@@ -423,7 +423,7 @@ i2c2: i2c@3a5018000 {
 			#address-cells = <0x1>;
 			clocks = <&clkref>;
 			interrupt-parent = <&aic>;
-			interrupts = <AIC_IRQ 1064 IRQ_TYPE_LEVEL_HIGH>;
+			interrupts = <AIC_IRQ 1249 IRQ_TYPE_LEVEL_HIGH>;
 			pinctrl-0 = <&i2c2_pins>;
 			pinctrl-names = "default";
 			power-domains = <&ps_i2c2>;
@@ -439,7 +439,7 @@ i2c3: i2c@3a501c000 {
 			#address-cells = <0x1>;
 			clocks = <&clkref>;
 			interrupt-parent = <&aic>;
-			interrupts = <AIC_IRQ 1065 IRQ_TYPE_LEVEL_HIGH>;
+			interrupts = <AIC_IRQ 1250 IRQ_TYPE_LEVEL_HIGH>;
 			pinctrl-0 = <&i2c3_pins>;
 			pinctrl-names = "default";
 			power-domains = <&ps_i2c3>;
@@ -455,7 +455,7 @@ i2c4: i2c@3a5020000 {
 			#address-cells = <0x1>;
 			clocks = <&clkref>;
 			interrupt-parent = <&aic>;
-			interrupts = <AIC_IRQ 1066 IRQ_TYPE_LEVEL_HIGH>;
+			interrupts = <AIC_IRQ 1251 IRQ_TYPE_LEVEL_HIGH>;
 			pinctrl-0 = <&i2c4_pins>;
 			pinctrl-names = "default";
 			power-domains = <&ps_i2c4>;

-- 
2.56.1

