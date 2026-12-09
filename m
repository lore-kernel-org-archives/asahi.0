Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796788216;
	b=nmyqnM3kpLuMTJ2SFaGuRSX1itVMV/st2Ij1A33oFivBV1ma9N0toRiO5JKVvQ7S3Vf1
	 bAcyn9em7YxG1G9jt4ZJkv6WU0uEINe/Tj2UcfrtWsnBBH6cmmlnP6mfscHYfituUD/JG
	 e4y/1r7BaOoF91Xgj1r24OIUQ+HPcVPOiaTNm5OcCHt781XWgiTOIF1C9B5xFDOFybYcM
	 rG+q+dSg54nOtAFxgf/+ng2V9jpnCh+1F5NV92UM03aXcFXl2Sz/w/QBxHa0ZJJQfeLSw
	 hSR6NqM2i6M5S3QEVOvqlStj/dxh0sm2j60sezkH5U9usXVfN7fUtI9cWXs5p9za7+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788216;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WdV8ibcOxDS2xRqqFqxqi5pJmR0bxstfycXiTwi461c=;
	b=OtzcabhwX8H0qC2B+i3t5/m47/B0Vm6ktL2qN3H0di4MJAXsxXLR4hD0iwXPQAbaI7Mr
	 Vj+RVDZ+RMQVHAIOE/8muthx8JB6QwxZo7XSWCTOGfVpJMrnIWm26WPfMulac8+kEUFx2
	 ipxQ8MTKWmCWoWrbjb1xY4s83mlDroqXdqBV18mpFY7MvbdPG151EPEIwqKpUlOTNheP5
	 wFq3jOl+PmbHY6DqtAjR8xEcm8KIbtD2Sg5sdMaN6a5fuWtA5zl8uChrlcUNtCim7KIbq
	 hl30HfF1yQ/gtNtJFBLpENUdxAhyREhT6ChillVZo9e986uBK9Zl8uDKb9lMogVwByw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpAS077e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA76606A31D;
	Wed,  9 Dec 2026 03:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpAS077e
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796788216;
	b=pZAjxDMem9buCO8MR/VfCH70OiGJ4H80w7bSAmciqnzFh6wfLPUyNnQZdTYzD3UYMmWm
	 YlOxdlgera1E9XrOS3oX3EiyBR8BzRCtLxzG2C5MuuGqzgEEY4Su3gh1yZqvm5ogBN22y
	 /8/Bx6kkgTxGMUaJsE+03waGB9YIlCTH/HhNp0qropBKLe7igC20klSYsPuvSVzUcU5F8
	 K3JZiJ4vCiGvQqqRLLefGbitexlSpGTi79zxNrMyX9tgZ3q9nfoGRx0oGoSDfV0cgMgLB
	 QUOvLOCCs0Dam2pkD3Jc/2zb7ad+X2kE1FHgyNk7c/J9XEgFtOrqnB+Tc4IwPB23k5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796788216;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WdV8ibcOxDS2xRqqFqxqi5pJmR0bxstfycXiTwi461c=;
	b=riK8UsHSNrmSMOga/yKOwjMh+SEtltCtWYnCpjxY7F+qlsB+Y8xBMQCT512cQ9LqqWDn
	 iBL8upbh8NKwgIKNMjP6/lOMhgnhUObJ2i3bu/fZhl5WXUj0inZgwatVNes2F2Iss16hm
	 2qEWi7cELQ2X2RK9KPkioeLz9/3LHskgjtlkHdOlac1HeSKwGvSonutXE7rxc+snba6JB
	 qHAU7NdxwFkJZY244KzANTh6cEOG/eLAik0BGEIetUkrWZRlmNcsd2t/teAVSS/UR5Hs6
	 z6ob15s0CTf8k+WPlp/J1R+/Zehko2twJPD3c+XWWbQu7ZTLW9D4b4Ay4/JhxzNG40Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A217E1F0092B;
	Wed,  9 Dec 2026 03:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796788216;
	bh=WdV8ibcOxDS2xRqqFqxqi5pJmR0bxstfycXiTwi461c=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YpAS077eOcraV8ZFqDrLwi3n7IZq/ztkFtjHKq+AOAvfzluEbFnBhxcGLxxEvdssJ
	 a5xmMlEGbRl+g9ephH59m9m4qVcey+b3yCzGQfMlxDsrjeQMA0ZwLz7dOFtEQJTytb
	 u61XI0sQI28q7bBe3UuqcqHTVskt0uDiViWPoEoxtmkvxy26XTCAvhzAavjHUXAn/h
	 pRVgsdczrkmxld7LU+Rpuz1fBZoHpycjmeIKgruvGxOmjXCHNmyz5sbbbuZPSgJTZv
	 LNj1jlh/0xTq2H77Rq8eOMkdQ/xmVNjYHhSRcpOE1m8w5UayNbRbgOJW5g/b0zkb1N
	 yyuEcOzdHDB1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02C24516D9;
	Wed,  9 Dec 2026 03:50:15 +0000 (UTC)
From: Myria Sarvay via B4 Relay <devnull+myrialsarvay.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 14:50:13 +1100
Subject: [PATCH] arm64: dts: apple: t8112-j473: Add wlan/bt PCIe device
 nodes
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
Message-Id: <20261209-m2-mac-mini-wifi-v1-1-6a2e0c0e7783@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Nyw6CMBBFf4XM2hHa+ORXDIsyDDLGAnaKmhD+3
 SouT3LuuTMoB2GFMpsh8FNUhj6B2WRAneuvjNIkBlvYg7HFCb1F7wi99IIvaQWNseddTeeCbAt
 pNgZu5f1LXqqVdapvTPHb+RuBH1P6iqsGtVNGGryXWGZOXSe5G8c7ow6UNxGP2z1Uy/IBclRdt
 K4AAAA=
X-Change-ID: 20261208-m2-mac-mini-wifi-11294bc90c2f
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Myria Sarvay <myrialsarvay@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1590;
 i=myrialsarvay@gmail.com; h=from:subject:message-id;
 bh=O6nyZgs6d0LQYMlUARYenIDZI5mvogk0GTtflfa/KBU=;
 b=owJ4nJvAy8zAJRbk4iixYu2/l4yn1ZIYsiXOf915Wz9woVlamfyFb1++3NzPca7yn0z7jz2Wl
 Sb/4pM/ce/sKGVhEONikBVTZNE3TdOezNZwqXSZ6xaYOaxMIEMYuDgFYCJGixkZplZ5+TxY0BJr
 4pX7kevQjrw8g67SshmrDKylnXlY20+fY2S4Yp+1sqBpGcOa7s233DVfWv1XOiflIXEl7Iiv8B+
 bW+0sACzaSko=
X-Developer-Key: i=myrialsarvay@gmail.com; a=openpgp;
 fpr=2F35662B930680D275A645B452444118A8ADFEE9
X-Endpoint-Received: by B4 Relay for myrialsarvay@gmail.com/default with
 auth_id=1027
X-Original-From: Myria Sarvay <myrialsarvay@gmail.com>
Reply-To: myrialsarvay@gmail.com

From: Janne Grunau <j@jannau.net>

Add the PCIe WIFI and Bluetooth nodes to the M2 Mac Mini devicetree.

Signed-off-by: Janne Grunau <j@jannau.net>
Co-developed-by: Myria Sarvay <myrialsarvay@gmail.com>
Signed-off-by: Myria Sarvay <myrialsarvay@gmail.com>
---
This wasn't sent earlier, as it uses the BCM7388 wifi card, support for
which was only added recently.
---
 arch/arm64/boot/dts/apple/t8112-j473.dts | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t8112-j473.dts b/arch/arm64/boot/dts/apple/t8112-j473.dts
index 105a9d118980..3c18f686ea9c 100644
--- a/arch/arm64/boot/dts/apple/t8112-j473.dts
+++ b/arch/arm64/boot/dts/apple/t8112-j473.dts
@@ -18,7 +18,9 @@ / {
 	chassis-type = "desktop";
 
 	aliases {
+		bluetooth0 = &bluetooth0;
 		ethernet0 = &ethernet0;
+		wifi0 = &wifi0;
 	};
 };
 
@@ -48,6 +50,23 @@ &ps_disp0_fe {
  */
 &port00 {
 	bus-range = <1 1>;
+
+	wifi0: wifi@0,0 {
+		compatible = "pci14e4,4434";
+		reg = <0x10000 0x0 0x0 0x0 0x0>;
+		/* To be filled by the loader */
+		local-mac-address = [00 10 18 00 00 10];
+		apple,antenna-sku = "XX";
+		brcm,board-type = "apple,miyake";
+	};
+
+	bluetooth0: bluetooth@0,1 {
+		compatible = "pci14e4,5f72";
+		reg = <0x10100 0x0 0x0 0x0 0x0>;
+		/* To be filled by the loader */
+		local-bd-address = [00 00 00 00 00 00];
+		brcm,board-type = "apple,miyake";
+	};
 };
 
 &port01 {

---
base-commit: ec881cf8b4bbf8b82d08cd8417e5657ed5bf8ee7
change-id: 20261208-m2-mac-mini-wifi-11294bc90c2f

Best regards,
--  
Myria Sarvay <myrialsarvay@gmail.com>


