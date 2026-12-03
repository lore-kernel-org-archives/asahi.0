Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313457;
	b=A8Q4ErACFxkAZ9ME/SQ6cs1KAZav+WPhm/CvpvZ6VLJcz+ZofRapB3eMKqtPmP/+08YB
	 xd84+N/TyuZFNBETbweF2/G1rNywlcWnKl/cqOP3hVZRy/2+fkM7lNdKlHclyX6I2hfWj
	 hXEbTOALfyJfC+PF8Q3yoenIdEdNF4S2PCCjhWvHdF9uiwkpdFVOwt2bHCUeFIg5wcbW4
	 omo500ZfP4qQru3rztW2zov0wECFiKbg4o7Ne6/B0lJkZLCkDLf9U2Kl9h3dny3BL3LDm
	 Vmy0oneVcu40B6xEulTSRqKkY1Q37qhBtRd4c/wIUmvkAjpiABaW7Ukm/Ir2Qqi5+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/X1/hjIs7oHhkGnE8xLoaZGtPHst9cVuk46qi7F4an0=;
	b=eFha5liq7NcJB4no/z/SG6H69pZbd7p365fcU/Ed4/vlv1iP8G4TE8maRBMYXXXuW/LZ
	 BAApmOJZRTxbMG1xcR+e+V7b5701PaUFIMRVXNJkcvMmEj/+1y88vPcjxj2aVnjhiRqS8
	 O6Sncr5qpXzqy9OQbctFbPEEFEMdNdGzygOg7oxwAM5anyDenx/F25vZ4TcavurCSapmo
	 sIM7o2LqBBYp+oah18A+TrIPtPvxf/Uf33pvX/GFbWdi+SfqQ8J/mPhtHN56oX7TANFty
	 BawrfZHyj9c//MTtAHqyR/deq41K2Yz9eUiYAieDHCixKZjc/oDh14zEYM3FpH6GSgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfwXEWWI;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E55A606A6A3
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 15:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E55A606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfwXEWWI
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so16000706a12.2
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 07:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313455; x=1796918255; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/X1/hjIs7oHhkGnE8xLoaZGtPHst9cVuk46qi7F4an0=;
        b=WfwXEWWIW7VLfuFllNtN6keIzl9l/XsoERiOLR37l+nR72LcJiGwpPDH0gWl1lVOzl
         DtpQ4ucuak7iLgauX33xJrbN+MMeu6L+zUmscTfkW6VMLV0yJNg2khxm+qHq1E+iwGtj
         /79Sey+3+k4q0GGltGWCID4gbKpAguOf6IziERIbcgfNAOCuRq7+yRw2HMchAnYvRCZa
         MrCk1VIknJ2JDLZVUhMPR4DKnvJgFfwLeGGHIDgYtmtxce539CFNExHDEk3IfXxu7goC
         a4oW0MwPHdDxtrLfPKPhLGEqQfllgJFYaS8AnkqWbjijoXUFcG4NZEJo7RxXpvCxcWH2
         KK/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313455; x=1796918255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/X1/hjIs7oHhkGnE8xLoaZGtPHst9cVuk46qi7F4an0=;
        b=Sd39D3zzZqo3ZRLNb2y7nivP2nFiQa4KEIjAanlxJCAl+BcAjyLJlD5+fBQhf7kGN3
         5sT9yMPBwUYPe7h6yXEZAYoHRbr59+tiM3CIJ2KmEFO2ja/qROXd02JlpqQf+iqFwDcd
         P+clAIxW8KI8l+x4Xb7j3O2PNC016KqAc87xvhVzLuY3W6wTLEUou8gR6eYHqhKlTcjc
         U0N1jIqEH0VyGz2/4tSv0PrAhg1qq6thbuPtZ2IToUuLhBRbtgHbs97G7+S59B8JmYfH
         CtgI9wHJzpxQkMODD4MGrtsZsG90E+/k4wL6Udla5PoH2mjC9/MAKR9zGh8Qn2NqV7W3
         gBGw==
X-Forwarded-Encrypted: i=1; AL+hErH6LHYFw7Zc0R+PUlNpg5bmOElc2DK8FVK80qFQmWCpvkAZuB4HzbzGEZDi19vdNtJy3g4B/w==@lists.linux.dev
X-Gm-Message-State: APuU4Z9IQ8nDEsVODOuSEuQPcH3mmrAIwo7DVAKAqmdIsl2Qku1i2DSH
	Z49zk0eSVZ8D5TNb194DdybwcYO+eUQ6TlsixLaO4HKwVZvRmbjplIMj
X-Gm-Gg: AZFdTZc98BvZOu8592tzCiSIKcCbJoB+36iZ39MdyYCPyLcmfTKRPV63NuMXz7SrlCQ
	Ei+96h8JkqpNbBGAkdpSN3AduhABu/knrbgWs/zTAsiZfoLP1/dFoZrSvD4GP+/5lcmEFUGHq/Z
	pR3ot25tfF4W+He/o6608Cu40q1PZ3lxzEOzTyjNoLCz9abE3NjGyh6A6Js5SkQzQr87ehsLBRb
	TaSBJblzgXuLEB+3/krLw2GKbQL7v1Q3afAJB+oGgu5PN3589O9cNRQF68u2MY4xG52+B9wyklq
	FuRbUYL7A0R1AVyXyA4pxfeDvuKKcqXVubOR7T3RcLCsg2PT7T0iK8qsi0ojJzpavnGaEcXtxgD
	0oKGBKwXCGcBq7aYHfc64hcJyG230BasvgV4PaWbOmlFwD1PoQYrezWG/TGZvXK1in/HJlSY+ii
	okDDpSxoAnSLXE4XxrfNlVI2fNrFyAnE9M08xlrvTtgAWXN7A1j8FMsiFv83zpcG7tJ21dVOgqP
	yamZDvqwNi4FnURfMY9T9EPpNm+KaPcCz51a2dRllgxEmcIYOBQAH5gtd1r/LEHwb5ILzmgF5W/
	vVcSTZx040VR0YiBpZaV6FrFFtIETYKFpI2OwN6z39TJ72V5zrmo8lbYduNl91nXfFX9ElZqDC3
	IlQIEoJqhVX9O/Uhxvs8q5/Ptugrwru4K+jujaKaM0G4g
X-Received: by 2002:a05:6402:5411:b0:6bc:6b2e:9375 with SMTP id 4fb4d7f45d1cf-6bc6b2e96f0mr3840216a12.6.1796313454568;
        Thu, 03 Dec 2026 07:57:34 -0800 (PST)
Received: from thinkpad16.ts.appmire.be ([94.110.48.221])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc65ddf159sm1896383a12.10.2026.12.03.07.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:57:34 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: apple: t7000: Add die temperature sensors and thermal zones
Date: Thu,  3 Dec 2026 16:56:00 +0100
Message-ID: <20261203155600.3911447-4-jeroen.trappers@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
References: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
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

Describe the A8's die temperature sensors and add three zones: the CPU
complex (TCC sensor 2) and the two power manager sensors. The CPUs
throttle from 70 C (apple-soc-cpufreq is the cooling device), 90 C is
hot and 100 C, the alarm temperature in the boot chain's device tree,
is critical, below the hardware failsafe (SoCHOT) at 120 / 125 C. The
CPUs are the only cooling device, so the power manager sensors, which
also see the GPU's heat, throttle them too.

The sensor page lies after the end of the pmgr node's range
(0x20e000000 + 0x24000), like the watchdog's.

The trips were validated on the iPhone 6 (N61); they are conservative
for the other T7000 devices, which share the SoC.

The nodes were drafted with an LLM coding assistant and reviewed by me.

Signed-off-by: Jeroen Trappers <jeroen.trappers@gmail.com>
---
 arch/arm64/boot/dts/apple/t7000.dtsi | 119 +++++++++++++++++++++++++++
 1 file changed, 119 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t7000.dtsi b/arch/arm64/boot/dts/apple/t7000.dtsi
index 0342455d3444..ecac3d3b59b4 100644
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
@@ -216,6 +219,14 @@ wdt: watchdog@20e027000 {
 			interrupts = <AIC_IRQ 4 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		die_temp: thermal-sensor@20e02b000 {
+			compatible = "apple,t7000-thermal";
+			reg = <0x2 0x0e02b000 0x0 0x1000>,
+			      <0x2 0x02230000 0x0 0x1000>;
+			reg-names = "soc", "tcc";
+			#thermal-sensor-cells = <1>;
+		};
+
 		aic: interrupt-controller@20e100000 {
 			compatible = "apple,t7000-aic", "apple,aic";
 			reg = <0x2 0x0e100000 0x0 0x100000>;
@@ -274,6 +285,114 @@ i2c3_pins: i2c3-pins {
 		};
 	};
 
+	/*
+	 * The CPUs throttle from 70 C, 90 C is hot and 100 C (the alarm
+	 * temperature in the boot chain's device tree) is critical, below
+	 * the hardware failsafe (SoCHOT) at 120 / 125 C. The CPUs are the
+	 * only cooling device, so the power manager sensors, which also see
+	 * the GPU's heat, throttle them as well.
+	 */
+	thermal-zones {
+		cpu-thermal {
+			polling-delay-passive = <250>;
+			polling-delay = <1000>;
+			thermal-sensors = <&die_temp 4>;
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
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+
+		soc0-thermal {
+			polling-delay-passive = <250>;
+			polling-delay = <1000>;
+			thermal-sensors = <&die_temp 0>;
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
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+
+		soc1-thermal {
+			polling-delay-passive = <250>;
+			polling-delay = <1000>;
+			thermal-sensors = <&die_temp 1>;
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
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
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

