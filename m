Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.70.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073233;
	b=qK2enf1HqwWpRbkwZosoBtwGkxw+ExfgXvHEBud0VcRW2+4O/9YGNTm+2OZZnZprB8Db
	 4Bu13s5Mn4jl28Ntfdu429CiaPrDcmoEQZvalmLOwb73n9u4vnVmg6IzxPXSOdKoWmi9p
	 y6BT+Lz5okukeThxcIvmZ9dv4n/z8AtBOYh2ELBNQ19zmCqdCPWwTJhkrGx3Ox62Jv2TU
	 UMj5kxfp6F9Oot2+DGwO3WwJKMI7GKHWSYUKZVO9+TgdIGkP840BT9oTR9G72Qiemqs8p
	 Hwfz5D1m3x03ZwePjjLEI9GuItb/B+6tuPqiT7O3+/4tOQlbrLOdNO62KW7FowOgrfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073233;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-JNJ;
	bh=bzLeqEdSXI9oBgMKj+uikEJcpxyrF3Iegj5RbKp+dDM=;
	b=MsuXmMqQTsdguHLF8ocFJoN+O760+xoaAKB56Vjzupxn1ddByJKEnd5xoP94umDCZ+pz
	 wVuqCu4UrPM4UQ89VSRy7/86Jqc7AfoyMr7OTFp2Olo1uKISFauGkJD2fZnzhwOVllQhh
	 l0FfWn1aO93fiMHFzGMrVXlSO77vwJcRsgdjQFLZ/+rxtuyTyyQZXmIWcqCSnZh8iZfEb
	 gIzJ1zAbqbEzwdUB6OmDS32sidNoLnnkomCDxeuj0iG88DXBGaxc8ByxNjNy7n9tCYsHe
	 wFlEsYzm9qMIw09UBzNNIOdLCoWZwlJjJDK6Uuay21FfN8amae8H85fR8lCZXKiCcjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aurorasilicon.org;
	spf=pass smtp.mailfrom=aurorasilicon.org;
	dkim=pass header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=XOXDITEH;
	arc=none smtp.remote-ip=57.103.70.66
Received: from outbound.mr.icloud.com (mr-2006a-snip4-3.eps.apple.com [57.103.70.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73CC606A33C
	for <asahi@lists.linux.dev>; Sat, 12 Dec 2026 11:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73CC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=XOXDITEH
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id 5DE6718002BB;
	Sat, 12 Dec 2026 11:00:27 +0000 (UTC)
X-ICL-RepId: 01a269e9-4de0-7400-937e-d4be4a1acd1a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073231; x=1828609231; bh=bzLeqEdSXI9oBgMKj+uikEJcpxyrF3Iegj5RbKp+dDM=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=XOXDITEHUd1PzrGEh2WUY716X57UPhtLuzYclbeHKjF4EH30h8ZyJ6MFbSyu4CQPIvZUUHckL45jKasyV4GGI5x3eT3kLSu+o9W9/d1PC/YdXnvd9dvGwRi+lhRZIPLHxMx+HqwRkUFkmeBdKSEvuQd4tuzGuiAETBHRg4I46xBRshUJc51AwjGmkWMhNPRlqWQC9OOFy+ujjAJr13js2dih1IdY3EBlmtoG1H1FgviJBZVBxyGde8I3zl19+ejoQLe4EmRUAyK9u1ZiZ1I8H5BUKgce/Xh3qGiFkUaVCCM8UUCl5I8b6O10QdxL1BkY5cboXn/yY8bE2RAefHL6Xw==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id D5DE918002B3;
	Sat, 12 Dec 2026 11:00:23 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:10 +1100
Subject: [PATCH 7/9] arm64: dts: apple: t8140: Add the two radio debug
 UARTs on MacBook Neo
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
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-7-54315d7a72ec@aurorasilicon.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfXygy766MOve8B
 gxAJI+AazCksxErLLBGT7ecmyLw5WwboUNEfz1W4Bzg/dnSulRCKtNYXKi6itiyTS/mz+lcNVRQ
 dC3xljvtGPjRblnQ8YWzoFzeNA7NV9U=
X-Proofpoint-GUID: lu9IbvRnxq6_5FXI6bIpEDn2e3UEAw75
X-Proofpoint-ORIG-GUID: lu9IbvRnxq6_5FXI6bIpEDn2e3UEAw75
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX9dWakfDtMiFX
 aLDYxvJDIMB7+3+eBxwYW5DmWjxXv4ziwZyVXCw3gHk779EOw0sB8Y1d8XsEVkVfyQkRG1E/6uh
 iG/bF7UezIDo4IbfEhkn4mdWVawulnGrYcCs7GIbQ2GXp5ujkMZqJQz3OiuQTdd3cXmRHkqZK1d
 InxMHx8S3YXOJz/pnYFEkYyhWytm6+DNZ7mdFfuZPruTIZ9iRNxPhp+qIcOUPSL4dNN7DFs3pRQ
 b23GMgFyiGiymN8He4X6fkrK43/qDeNBRwiQ62uGdCQmN+BMtE2iVa5IRF8rOigYE9NmB6C7M0u
 jqC9bn74JAFmqV/stFH68yLjNDvAYrbZodc8E9Fza3oAMNp1qGzYwOyBCRD5Lo=
X-Authority-Info-Out: v=2.4 cv=NsBE4MdJ c=1 sm=1 tr=0 ts=6b1d294d
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22 a=NVRLzpS9o0UsCidzZbzm:22
 a=CKCxWeCRAAAA:8 a=gK_ts1EqA0MqSu49i7EA:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-JNJ: AAAAAAABPCcshny2+rcOJ1r45GXd+3ZqIOsGAVeyXGur3DHM4ajBA/e01ApZ0OaZr4v0wR
 cqYYKhl5TKUC+kzan5w41w2H//JTBw2pM2/KbufbNPbFpgig5xpDPoH+sprXTweCrrr397
 EipSCkPR0U6N5QycqvYg4XjueobRgd3BOG/Ia5Q7jk1krHdJ8qXaGX4Lp8PkpYPdMTBNm7
 1Ib3pkYI/tE9Oiv+yWc4kmTni9Zq3dLVv4IRVzGUPH+FNge/zAlY+C3Kq60jQ2Fbp2fnR5
 dGMX5jAxILeXuo4bzQSekrq6VycCNi6P9cwWyE7ULbdpPX/LTjtVR7h1USjczALgPFB1dM
 NsbXzFY6s5bjy9ctda4FaPP6RG39t7w/iNdn9SKTCTHcejR3y3ARcaa/FqoON7f/cqCEGu
 5e8rpTtUMZGCn9p80WQFwBWPiKMr+gAgzeDuZfIp0v9eImtY7RZkoSgjlO3vRD10FymV5x
 S5SajlJMqntBuoVGSidCkCt1rfoLSSbUzolEsQTt8KuqzufH328K0zOPD5wvLgIbRLoz5e
 ZUjXMazQfciXqNUEQoif+KV4fznlTSa6fSjRF+WasbSUYg9Wl+JHxeTHJnn0ZF1qcjMl53
 REp09g1/2kqUY4Wt2YwH7iwUOzgNrpXOqir2zpS45dKEck1VuE/rg2k5/62C9Qjqmc+SCN
 VaQFdks+nXCJe3h2VJoQLOnCHxsRAQQY1buDPW3MPxn0k4xfxQqxxT0KSgHUWqyFIHgQP/
 qYylHmu6H0Wh0geYyuQywyyx2y9hwG5HzyEW7Np1sTsjWWoYdjsLvh/YoIirXMd3V120+Z
 K1o74c92SDskUwra7G+nyCTDu8OtKas8dSrjN9/W4OaseEWKbQDubi5tTU1XIGAJAl/2bq
 OAUpUcUDkSpKg8Yo0wpOQ=

The Wi-Fi and Bluetooth chips on J700 send debug output to UART4
and UART5 respectively. Only the receive pins are routed to the SoC.
Describe the two S5L controllers alongside UART0 and select the RX
pins on J700. Preserve the hardware numbering in the serial aliases
and leave the console on UART0.

Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8140-j700.dts | 28 ++++++++++++++++++++++++++++
 arch/arm64/boot/dts/apple/t8140.dtsi     | 26 ++++++++++++++++++++++++++
 2 files changed, 54 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t8140-j700.dts b/arch/arm64/boot/dts/apple/t8140-j700.dts
index 07a272275..8d4ecbc61 100644
--- a/arch/arm64/boot/dts/apple/t8140-j700.dts
+++ b/arch/arm64/boot/dts/apple/t8140-j700.dts
@@ -17,6 +17,8 @@ / {
 
 	aliases {
 		serial0 = &serial0;
+		serial4 = &serial4;
+		serial5 = &serial5;
 	};
 
 	chosen {
@@ -50,6 +52,32 @@ reserved-memory {
 	};
 };
 
+&pinctrl_ap {
+	uart4_rx_pins: uart4-rx-pins {
+		pinmux = <APPLE_PINMUX(85, 2)>;
+	};
+
+	uart5_rx_pins: uart5-rx-pins {
+		pinmux = <APPLE_PINMUX(169, 3)>;
+	};
+};
+
 &serial0 {
 	status = "okay";
 };
+
+/* Wi-Fi debug output */
+&serial4 {
+	pinctrl-0 = <&uart4_rx_pins>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+/* Bluetooth debug output */
+&serial5 {
+	pinctrl-0 = <&uart5_rx_pins>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/apple/t8140.dtsi b/arch/arm64/boot/dts/apple/t8140.dtsi
index 091b65df6..848b881a2 100644
--- a/arch/arm64/boot/dts/apple/t8140.dtsi
+++ b/arch/arm64/boot/dts/apple/t8140.dtsi
@@ -351,6 +351,32 @@ serial0: serial@385200000 {
 
 			status = "disabled";
 		};
+
+		serial4: serial@385210000 {
+			compatible = "apple,s5l-uart";
+			reg = <0x3 0x85210000 0x0 0x4000>;
+			clocks = <&clkref>, <&clkref>;
+			clock-names = "uart", "clk_uart_baud0";
+			interrupt-parent = <&aic>;
+			interrupts = <AIC_IRQ 1096 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&ps_uart4>;
+			reg-io-width = <4>;
+
+			status = "disabled";
+		};
+
+		serial5: serial@385214000 {
+			compatible = "apple,s5l-uart";
+			reg = <0x3 0x85214000 0x0 0x4000>;
+			clocks = <&clkref>, <&clkref>;
+			clock-names = "uart", "clk_uart_baud0";
+			interrupt-parent = <&aic>;
+			interrupts = <AIC_IRQ 1097 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&ps_uart5>;
+			reg-io-width = <4>;
+
+			status = "disabled";
+		};
 	};
 
 	timer {

-- 
2.56.1

