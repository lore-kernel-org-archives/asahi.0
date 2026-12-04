Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370216;
	b=0Eh/+iVc3CMJfVfU5ZkzzE/HAsXuxZvKOE0cNcZZwiNVDnjyc5l7Z9hXkx7IxLZjkL6G
	 F4n9pYOzz8aOxzo63AKDRjuLh4GlpLbJx2jkAtzHm2XZgeqoZSSHNvY/xxYdYfRhLsioB
	 eguMI3Y3qlsMgPy95DC9oAJnFOpiE2YT65l9aLZc//SDnk38gCZAQ/nsun5rbIvannQSh
	 djLkr0w+RCZ8LL4/M6K5XHQkguWKgxKBdkFaS7zau8XW+TUwb39ZiHChqu1USxgFl+sQD
	 4rFZeb+1A9iCOib/kBheD+RHIewnYErcJTvkkeKi7MJNvW60a5tlox6NqtvkLPRB6bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tt7ak6u9GvtAMxijtgwhHQA2LRvzO7SjA7pSllb093Q=;
	b=LivfiAYSVtY1O5yEVGcoPoByEVn1NKsuvi+gsa1chuSubwKjRwuiRNnEOfnDKbnyFmY7
	 Ai+Ipqr6J8o8f/eSfsGoMscIasORWH1n5lSKno627gi/4APxCtKoinzSsCFWdf2EOPrj7
	 1AzPDe2yJKPZ2/9jOdD9fit3aAfJa7HfSc+jrcDpKcfyMfLeMLmIAAb9dnQ1VK9aP8AvO
	 rs6eLtOjvI1syImk0htxcQba3aEZCf/e7V4Mu/Hd0nGPv011cSMDT65eeT5cfr27CFLWb
	 lLiuGfY8bRKy3VHrU4G+nE/rI68ue/hSZDD6j8Vrvv+lQ/uW1T6yOE9fhA4NkAkr+qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcI9iQq2;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8148C606A6BF
	for <asahi@lists.linux.dev>; Fri,  4 Dec 2026 07:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8148C606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcI9iQq2
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so4941245e9.3
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 23:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370215; x=1796975015; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tt7ak6u9GvtAMxijtgwhHQA2LRvzO7SjA7pSllb093Q=;
        b=VcI9iQq23ImEG2dClCBjmfdeBqIKDMioRfNbjVQGwQl9cUNxs+Xi6eO3xnwmr7sT/P
         sNerLDBoDICDv2KeFF3/PKJIcoOszK8ia0KdBWN6cKZBMk5P0GH0q5EEZqmx/4lymcq+
         5oD9SoB4WydvueZh8JEIQRPmKbrN4f2mW743Btluo8B7PlgrrwCI0I4zFHlLV7A5hsPa
         L6qXYQvc6HLsA2R2byonEZKjuaNq9AOAXb5ra+2+sVl8kZby84XkMEjsajhpv94DLU4r
         HO0N5wJe6e+GGAvgpT38JFDygHmP0Sue2X37T03ElWolN09flDjCGQAerV73ALfwTfth
         DYGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370215; x=1796975015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tt7ak6u9GvtAMxijtgwhHQA2LRvzO7SjA7pSllb093Q=;
        b=aY8A9/6iXrsFoPIjfeCc6ey8xdJ32SGG+AgeWFlV98L53qAAS5GY4a5blJHGeC6QiL
         NMQBi85Ib2ObDYGON6rdRLkzZVlbkbyg/AKLxBatk+fvRLuurfO+SmcRD36ynoUPnkYl
         Wlb8FhakZq+QkC3XlOPz822bVXwX+FdV5dyvkglc7z1lFZBR8eehGnrqskmcVWRksVfm
         YqpYkMMnGWTVmgS9BlmtFADz/EI3bk3OJibE9aJQabYXlb89kRGlX18IaDn/Q66LXGRQ
         +eGjRyeXiWxEeBKixSW8CrS2pBioM59oX56JL56CchXcFBE8+u/TjnYNV8b86U9dMri4
         okmw==
X-Forwarded-Encrypted: i=1; AL+hErGbAEhZbk1f/UE1ZQTBYAh528Dexzi8ro/hSXfZNIywGbv655omVUg/yur+BV3aoYmvY4BQbg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+uwZGykrujj173kuSI4I+iFSJheu8OPNREhsS4K1/3RR8+jp/p
	I80E7w00vhmaqN6yNW8EqhrWI4XpoZX7aF64llfWuTp+UtyqGO9OidYx
X-Gm-Gg: AZFdTZdOXDDRbLC+8hOkJWSGZlk6PlvnPBR1HEvopvM1QRuKAVzrJoO4geYuggGZfjY
	H4ss+70v2jpRzac/o/wnJ+thXzuT/Xd3D6yk8BOPBr1no+FF2nFjQhXS7/fZMX8CYroc3CUMN62
	m4bZi5NpTQerkNR76kA7orEN1hjoVtqMGDDPfLIWNe15N3I5/RJWcdVb6/J5mujjSpZZJ5/yFrC
	UPKMc4goYZhtRw2YTTWQoLCS2mIkcmxmSVAj4HmU9ojWX8VJSYtfZrbo5jmXtnlwgSYyKRKzccC
	rYiTyUKq2uTidsCXmBTOFz2U9gl9qXp75X8c8XVUFMENq4UmHfwg7wNX6K6ryrG8g46x//4Mkcp
	cWnaG8mE8GKwAL/4D0KQ86mA73Te0qiF6+p2hAchNRzM8KkcDpEV73PL3sU+fa4RSrO9rJ/UBQM
	ZP1QHv79wgbI1uvX8pHEMN06uLKZzB1g8U8eJPkxRJ9JvrURoP/SagkVdmX1RkirnfDtTQXzSBU
	vhFLUHNA8rIpSEQ4aCDOYcuXh9zsdjY4IKrgkPFXtaETCWFyQfLOKu3+5tmRSW3nmOHE+Uma7OS
	rkA1jJBoD96Hxe6MVxQt7RAUT6W0kEGxtQamo+bpNUCWIYx3qdsmsl4getO52kqxr0X/Hdey0YW
	1gfq2nXr6MIIfJkye4WUavSbuUiyDvhqDfIG/j72I8JOw
X-Received: by 2002:a05:600c:1da5:b0:4bb:e1df:7a91 with SMTP id 5b1f17b1804b1-4bbeb6cacafmr20777225e9.3.1796370214938;
        Thu, 03 Dec 2026 23:43:34 -0800 (PST)
Received: from thinkpad16.ts.appmire.be ([94.110.48.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm129692405e9.1.2026.12.03.23.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:43:34 -0800 (PST)
From: Jeroen Trappers <jeroen.trappers@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	sven@kernel.org,
	j@jannau.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	neal@gompa.dev,
	towinchenmi@gmail.com,
	konradybcio@kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeroen Trappers <jeroen.trappers@gmail.com>
Subject: [PATCH v2 3/3] arm64: dts: apple: t7000: Add die temperature sensors and thermal zones
Date: Fri,  4 Dec 2026 08:43:28 +0100
Message-ID: <20261204074328.3741080-4-jeroen.trappers@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
References: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Describe the A8's two die temperature sensor blocks and add three
zones: the CPU complex (TCC sensor 2) and the two power manager
sensors. The CPUs throttle from 70 C (apple-soc-cpufreq is the cooling
device), 90 C is hot and 100 C, the alarm temperature in the boot
chain's device tree, is critical, below the hardware failsafe (SoCHOT)
at 120 / 125 C. The CPUs are the only cooling device, so the power
manager sensors, which also see the GPU's heat, throttle them too. Both
CPUs are listed in the cooling maps, so throttling works whichever CPU
the kernel boots on.

TCC sensors 0 and 1 get no zone yet: sensor 2 is the one checked
against CPU load, and where in the CPU complex the other two sit is not
measured yet.

The power manager page lies after the end of the pmgr node's range
(0x20e000000 + 0x24000), like the watchdog's.

The trips were validated on the iPhone 6 (N61); they are conservative
for the other T7000 devices, which share the SoC.

The nodes were drafted with an LLM coding assistant and reviewed by me.

Signed-off-by: Jeroen Trappers <jeroen.trappers@gmail.com>
---
 arch/arm64/boot/dts/apple/t7000.dtsi | 130 +++++++++++++++++++++++++++
 1 file changed, 130 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t7000.dtsi b/arch/arm64/boot/dts/apple/t7000.dtsi
index 0342455d3444..529083268524 100644
--- a/arch/arm64/boot/dts/apple/t7000.dtsi
+++ b/arch/arm64/boot/dts/apple/t7000.dtsi
@@ -12,6 +12,7 @@
 #include <dt-bindings/interrupt-controller/apple-aic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
 #include <dt-bindings/pinctrl/apple.h>
+#include <dt-bindings/thermal/thermal.h>
 
 / {
 	interrupt-parent = <&aic>;
@@ -34,6 +35,7 @@ cpu0: cpu@0 {
 			reg = <0x0 0x0>;
 			cpu-release-addr = <0 0>; /* To be filled in by loader */
 			performance-domains = <&cpufreq>;
+			#cooling-cells = <2>;
 			operating-points-v2 = <&typhoon_opp>;
 			enable-method = "spin-table";
 			device_type = "cpu";
@@ -47,6 +49,7 @@ cpu1: cpu@1 {
 			reg = <0x0 0x1>;
 			cpu-release-addr = <0 0>; /* To be filled in by loader */
 			performance-domains = <&cpufreq>;
+			#cooling-cells = <2>;
 			operating-points-v2 = <&typhoon_opp>;
 			enable-method = "spin-table";
 			device_type = "cpu";
@@ -118,6 +121,12 @@ cpufreq: performance-controller@202220000 {
 			#performance-domain-cells = <0>;
 		};
 
+		tcc_temp: thermal-sensor@202230000 {
+			compatible = "apple,t7000-tcc-thermal";
+			reg = <0x2 0x02230000 0x0 0x1000>;
+			#thermal-sensor-cells = <1>;
+		};
+
 		serial0: serial@20a0c0000 {
 			compatible = "apple,s5l-uart";
 			reg = <0x2 0x0a0c0000 0x0 0x4000>;
@@ -216,6 +225,12 @@ wdt: watchdog@20e027000 {
 			interrupts = <AIC_IRQ 4 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		pmgr_temp: thermal-sensor@20e02b000 {
+			compatible = "apple,t7000-pmgr-thermal";
+			reg = <0x2 0x0e02b000 0x0 0x1000>;
+			#thermal-sensor-cells = <1>;
+		};
+
 		aic: interrupt-controller@20e100000 {
 			compatible = "apple,t7000-aic", "apple,aic";
 			reg = <0x2 0x0e100000 0x0 0x100000>;
@@ -274,6 +289,121 @@ i2c3_pins: i2c3-pins {
 		};
 	};
 
+	/*
+	 * The CPUs throttle from 70 C, 90 C is hot and 100 C (the alarm
+	 * temperature in the boot chain's device tree) is critical, below
+	 * the hardware failsafe (SoCHOT) at 120 / 125 C. The CPUs are the
+	 * only cooling device, so the power manager sensors, which also see
+	 * the GPU's heat, throttle them as well.
+	 *
+	 * Of the CPU complex sensors only sensor 2 has a zone: it is the one
+	 * checked against CPU load. Which part of the complex sensors 0 and 1
+	 * sit in is not known yet; they get zones once that is measured.
+	 */
+	thermal-zones {
+		cpu-thermal {
+			polling-delay-passive = <250>;
+			polling-delay = <1000>;
+			thermal-sensors = <&tcc_temp 2>;
+
+			trips {
+				cpu_alert: cpu-alert {
+					temperature = <70000>;
+					hysteresis = <3000>;
+					type = "passive";
+				};
+
+				cpu-hot {
+					temperature = <90000>;
+					hysteresis = <3000>;
+					type = "hot";
+				};
+
+				cpu-crit {
+					temperature = <100000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu_alert>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+
+		soc0-thermal {
+			polling-delay-passive = <250>;
+			polling-delay = <1000>;
+			thermal-sensors = <&pmgr_temp 0>;
+
+			trips {
+				soc0_alert: soc0-alert {
+					temperature = <70000>;
+					hysteresis = <3000>;
+					type = "passive";
+				};
+
+				soc0-hot {
+					temperature = <90000>;
+					hysteresis = <3000>;
+					type = "hot";
+				};
+
+				soc0-crit {
+					temperature = <100000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+
+			cooling-maps {
+				map0 {
+					trip = <&soc0_alert>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+
+		soc1-thermal {
+			polling-delay-passive = <250>;
+			polling-delay = <1000>;
+			thermal-sensors = <&pmgr_temp 1>;
+
+			trips {
+				soc1_alert: soc1-alert {
+					temperature = <70000>;
+					hysteresis = <3000>;
+					type = "passive";
+				};
+
+				soc1-hot {
+					temperature = <90000>;
+					hysteresis = <3000>;
+					type = "hot";
+				};
+
+				soc1-crit {
+					temperature = <100000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+
+			cooling-maps {
+				map0 {
+					trip = <&soc1_alert>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+	};
+
 	timer {
 		compatible = "arm,armv8-timer";
 		interrupt-parent = <&aic>;
-- 
2.47.3

