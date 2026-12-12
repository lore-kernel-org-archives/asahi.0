Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.70.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073223;
	b=0cqOhXWIdkVJZFScAbx+eQ6ty2jIf6bIo4C15XFThHsTzNX8dQfo0/utTudl4n0jLyDg
	 2hlC394u8UIF0ai9VmegS9yUWQyjZWjtqBtoR4jONEY0bKf4U640mV2dk8nBixkpYuPx/
	 9avDQacwhkP8XdB1lNsuyqStjOBIHnHl6fkL7btVqlQ8IaxAPKaa2RPfUrNWQgu40UxDF
	 e8ni67k+m17FjiK6RnFBakTdCFHf5T5ObGp5t1jIVZDQD4j4EqXUPetERPrK25QzWPjz8
	 G0Fn8niCmZo0MDmssfIl9dCoO8y78NAcVn4t/qAbK5R01JtEalxqcKqnwte79tRKPoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073223;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-JNJ;
	bh=ePLZVaeZYDd3SzEfM7i6Idr4hgy2RQb2reM6Y/hZ+dU=;
	b=AtYmTt6Pg6k3t6Vv1hzT1HAGgOl/z66qH3fkson5V439g65eT8M8fIauihkK8q9T1Z8/
	 VwfwTPErZ2HMtHnLU0/fW24hRgtc1Ue+0eYxMNnW4anGgxIKdUa5mbF0pQHMRC54HmGa9
	 cBVfNkmPBusmTa/z+VT8t4h7kLr9kcBeFnwbIuLbKf1HhciYVHDblgubmr7z5Vvcxgv8+
	 B4creWpjb1iZ5kyYeGykG+BVzU+0FteWHPBzKXMneMxBNdAConxd6iH3yKP8x6+Hw9sRw
	 CTEzPHt0XFHVft7NgQLF/MtdX4NpuHWL27AGsEtP+bAdHwkl33VbzMYpPpIrucBuwpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aurorasilicon.org;
	spf=pass smtp.mailfrom=aurorasilicon.org;
	dkim=pass header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=MRT+VxFT;
	arc=none smtp.remote-ip=57.103.70.92
Received: from outbound.mr.icloud.com (mr-2006i-snip4-10.eps.apple.com [57.103.70.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80112606A684
	for <asahi@lists.linux.dev>; Sat, 12 Dec 2026 11:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80112606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=MRT+VxFT
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id 14E5D1800299;
	Sat, 12 Dec 2026 11:00:19 +0000 (UTC)
X-ICL-RepId: 01a269e9-3185-7b89-8143-7bfa0c70516a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073223; x=1828609223; bh=ePLZVaeZYDd3SzEfM7i6Idr4hgy2RQb2reM6Y/hZ+dU=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=MRT+VxFTcgUZhD4wNnkR+cbi1vj98dpGXhwLdbsVNXVTu9CpalO4ophnfIzaIxH13ik5jd8i/K3GTOZPbH0BwX4MOfbqt4216JfBP6IHZU1N2JltckqdI1L/MAqEhci6wZ0BS9S8RmVD0a9FfcHfHKLxJF9+dXJEzaoj0vlYtPcPoz32241XXx5025nC9C/AU52xqp5mFcVnC8i3mtFs7q8OIUU548VYFFBLEPFMHgILM3QT5jJDlzi2DHdFVPU1DVMpzDAxw+1B57EDGymNDIkwuX+FHwkkMgMsttdqtU/pFDmU0odf9yrWu8aOdA9YqN4fbMWIgcAm1M1QKEjtzQ==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id EF48418001D0;
	Sat, 12 Dec 2026 11:00:16 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:07 +1100
Subject: [PATCH 4/9] arm64: dts: apple: Describe the full UART0 window on
 T8140 and T8142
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
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-4-54315d7a72ec@aurorasilicon.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX/OliXieyEKYY
 hxPz4Tcb6LUMMm8pG5QFvV9bmoua9lVt6NCnQLQ2d/lnKac1MQk6Ys/N1S5rdLrKKc/a3YL0AT0
 bcG/q7tMO3/fwV3zGoX89iqAwYLHqvI=
X-Proofpoint-GUID: AkbD16cVr3t-KQDDS415sO6pbhs6Pcpf
X-Proofpoint-ORIG-GUID: AkbD16cVr3t-KQDDS415sO6pbhs6Pcpf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX9BOd1TCjefaY
 CUVy+edjDbnERYDj8C7ig3Rzaqp9gdgUJcNuGnh7IGN7509G+3rC/AJQ+6elmKbViZ7h2WwWK89
 jQQkIhJ29hXm7SjeU59GvMtjlyCFWzuCBvxZV1I2gxKY1wcinsYBh2G72GtSRupzlAPvCHJ0/Wr
 hobwEss6AA03F3Jk6BdRStHzrc9gj2xEdDciXQA/jvPTeTmZmdyn0+8rjQz1mq4rufdKU5oysxV
 nskXJkUM+WtK3khvu3Q096jFy47qWZTkiHKE75F5hxDRIyU0NLV3IPYJ7QBAi9uUHPsSWY3Wozs
 kW6v+9GPZQF1azU7obTOobhXg0+GlGExXWaQfaDMCLpTweHpF6Lp53Dmrre+FA=
X-Authority-Info-Out: v=2.4 cv=NsBE4MdJ c=1 sm=1 tr=0 ts=6b1d2945
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=HyWmBYG6KLImvtiC:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=NVRLzpS9o0UsCidzZbzm:22 a=CKCxWeCRAAAA:8 a=udSwG9jpmKF8nq_KZq4A:9
 a=QEXdDO2ut3YA:10 a=98DSvwJP-PC3Li7B9DIO:22
X-JNJ: AAAAAAABOpXbOMc23aLw0HtwVrUBJ1JFvysAAbmz5BPbK3dPLtCx4bxuniuhZ+CJn2ElnM
 kpIssUE+rSubiQSNOX9DSho056xBeCDhk0OhQYQOSJmd3pHGX5/eGNAeqKS0fkYkfn3ZsS
 0iDpXm7UFa5CJS+oTY0WuTebzP/8Z8DKOyjB1aip1oFAqkS4j9UbKv4Hvcif73USAdEpsK
 /mf2KH4wQ28efJqBeCUiPov4HG0kcqC1azwaIJMU9dBQeBFx5a5Zp07xxaPjMYwTbJ8r+P
 hhdVgBqrKWhZHrWwiJpoHdseOrnznFNVlYiVzOgND4gmszDIx/jie1f3PQ+fXi8ljykdyl
 QUm+0d7ia+Yeqbgn5/dLfGW1UBIVex80ioYOqIanAk/wGxvKpn8burmdwy6O38O3D6nYTz
 F3VXOHwiN3FO12r19WDLbpiCxLPtyraHkEc1t6gGTdxHUWQ30TOO8rW3+TXA8va0dvfqab
 IOi55RM0n3MovT/WY++w0z2U+etJkF+rGKj8KlElvR72c9up7UtjLpNyDA8qEdX4deD0uV
 RBDiYMH8Q7yD3ozrz55+DiOD8/N+kXRINjb2GM8zU0dj/SHgfAI3WY9D9dshLYzGf7Jm9F
 Rn/euGm0QtjMNNT8n9r46BNw9UfoMZtN5eSkf/yYAHjyWOsIgRmLeWEeyNHOO9jRHLwsJy
 5KIzSLtj+HrqbVT0MWnVCivFFdVksdJoP3qXpSP3h1VDKPXEDjO4h1b0fhVmVbvQxluqKw
 wazXoloBaKIFk6N7t2LCKy/fAvcaIytyulU9yxoHAMVa6sBiW+7F0u7ITFL+AD511KcD91
 WcMvxrS+erCWN2U1owp3MnQZShZ9/Ir9MI1NZX5phbTyIffFgYtAzk6ifnA5aPDVoXfPr7
 p9XS6GRThKuEf06V7gHXU8yg==

The Apple device trees give UART0 a 16 KiB register range on both
SoCs. Describe the whole resource so that the last three quarters of
the window are accounted for as well.

Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8140.dtsi | 2 +-
 arch/arm64/boot/dts/apple/t8142.dtsi | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/apple/t8140.dtsi b/arch/arm64/boot/dts/apple/t8140.dtsi
index 8d79c9f8a..091b65df6 100644
--- a/arch/arm64/boot/dts/apple/t8140.dtsi
+++ b/arch/arm64/boot/dts/apple/t8140.dtsi
@@ -341,7 +341,7 @@ i2c2: i2c@385018000 {
 
 		serial0: serial@385200000 {
 			compatible = "apple,s5l-uart";
-			reg = <0x3 0x85200000 0x0 0x1000>;
+			reg = <0x3 0x85200000 0x0 0x4000>;
 			clocks = <&clkref>, <&clkref>;
 			clock-names = "uart", "clk_uart_baud0";
 			interrupt-parent = <&aic>;
diff --git a/arch/arm64/boot/dts/apple/t8142.dtsi b/arch/arm64/boot/dts/apple/t8142.dtsi
index eb0ffc6ea..b331865a6 100644
--- a/arch/arm64/boot/dts/apple/t8142.dtsi
+++ b/arch/arm64/boot/dts/apple/t8142.dtsi
@@ -477,7 +477,7 @@ fpwm0: pwm@3a5040000 {
 
 		serial0: serial@3a5200000 {
 			compatible = "apple,s5l-uart";
-			reg = <0x3 0xa5200000 0x0 0x1000>;
+			reg = <0x3 0xa5200000 0x0 0x4000>;
 
 			clocks = <&clkref>, <&clkref>;
 			clock-names = "uart", "clk_uart_baud0";

-- 
2.56.1

