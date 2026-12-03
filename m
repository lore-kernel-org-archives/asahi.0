Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313454;
	b=F7g+G+DSyacZQ4V3TaCFglHv8Ee0SYy/gQZ33aH6znCN7HFT6JZ3kLwfkM8YToLx/zTV
	 QNAI4E3RpnZjgj/iUq4MtNyft2MdPkYaLsZUd/xOcA/TU+dxoHJ4+L4hwa4WR9P6Ky9Sb
	 Xi5ooG59EGLLX3enrVoSeXRUn3f5d9f+AP0DWISyFeHV6DHBJuY/HSFK0zPEnhEVQdNdl
	 kqkDxHBIPn5Ug3O2lnb6KgxPtk9zd5hl8s6ou8MXuFIIh3EIrx8kMOf953EhHR+G18KSV
	 K5By9Q5u9jULMfrNrHAchsZRzP1qm8dflRvpm8SyxmnxhTw27X5xTV3U+FXrTJeVxzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bq2g9v/f7ZfCZIE+WRUM7Jeo+NW9QM3QQWul+TDVaBw=;
	b=cR4/z78XcWwq7HZ+6tDWsNQujws9AJy4d6Hstj4UyqPxqSCbS/12GW25g+v6pqSOnnn8
	 MPAJJipjubSVnWqDv1rkKGH/SkS7q0T+FVZiIuXWTr5mn2DaFxMiSiaVoyUuEjq/8ICVF
	 pZ7Yi6BORjRi55Q5noec1ImonX3v1voYZfu5rOYEO9lbE5yhwErY1mPSGO4dCS4alTm3w
	 MZLv+XPrESW7/iII/ccuySmR7uAb5Nf9eD7JpKIXJev0sQHKTKThdWTEovyLSz2776yGu
	 xnErILd1HWagKIkaIVaUgAzRJf3yPI1OMdd2pXQ657KCuBXMZAzpLZlYC1rzFTWHeIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCW5qXXj;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCDE606A680
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 15:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCDE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCW5qXXj
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so19506263a12.0
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 07:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313452; x=1796918252; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bq2g9v/f7ZfCZIE+WRUM7Jeo+NW9QM3QQWul+TDVaBw=;
        b=sCW5qXXjnTOe/z3xqsIJlJCj3cx4bk9S6sQVI1AtGZPcx8QcVtdjUoIJsVERELoNNz
         7tYhONINmoyAV+OPPPBc9g9a3UAhMfnvySyF3B68RDdhPlol7hvV1ec0cERSH70SH+LM
         lVFHbfeURIPoX+objXRlkypeey9aiyK055pDsEHyuvyiFaBNo+3JvOm9wCZrySlP8CqQ
         J3kMc/IqwLH4RWL52ur2t+1D8yL/qHjsEAOCtmwsI59UV+cO7oa3bb0f35eHvIF1Y7G6
         +kxomPzI5Qj8cg6QBsxW6Wah13OXIQ8g6MT9v32HxPd03WfVpvfQeEvhhhPzjevA/abs
         BJPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313452; x=1796918252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bq2g9v/f7ZfCZIE+WRUM7Jeo+NW9QM3QQWul+TDVaBw=;
        b=tnpQ3ZdiPJhKVp++jOBDYJ+5fnrGmTiAc5oZuEqcHYa1c9NlSOM9oqyZsjg5rEFnM4
         ESmgsWk/K/4IoIKD1yqWQlJrn5E7jaw/T4DKSRcoVveZnUPi5hRtdDcQ5Yakdq3GGOAg
         +tUtWD1BT7EiyWQkjVDihYTKaOcbjVCWT9MqhlBf256tRQGVM0WuQvSe7YTLYsKRfg+N
         9G6HQtK8l3+vheueLOTygvoGBOcTo83ORbCB0q10MC5MeNMRTqbgfpwNYn/54UtVmUfJ
         lgQ+IIb/JKWjGWEA4UBKbjy1ruPYn54wzmrP8u1QWrZr4AeBitrGBhiB6unlSzf3+Y3g
         iSyw==
X-Forwarded-Encrypted: i=1; AL+hErH5gCGW8PQYN3qvDdLygf5q25hmbnJCfDiFeNnnZKh5hCezLQ6zP6be3V/+COZtegOVEBtJ1g==@lists.linux.dev
X-Gm-Message-State: APuU4Z/aYB1KfFIFeWs7KQ+FzqeyatXdTNr1bd/yN5TuqctQ0PomA4bo
	FrYNhFOfWojjNnm3RW5r7EuhHrnzBv3Z71u/v/FcbVCsxMZFmsn6BoZ8
X-Gm-Gg: AZFdTZeEXZv5774m4OeFVQJvgbhCPmS8XjAjALcGamW5HDCzfhQhTdTnG5+NhQmLaGY
	8VxRZTh3JU9FLMk3jzmRbU4EoRZeqFtan98Ted6JCQSPh9ai7L7gidAXSfjFYsYcdkUsI2+5Ehi
	aGAnh8LaBpdIOcAhAqO21BS92ixA46+3/iIs6+8M95d6iErqXXS8BQjrPC3Ug+S7Ml9YVM1h59c
	YyIc3H/GxYByKzuk1z3cPloOHE401i2BU99SMRxvUYl2/knN/GC1IQwkWsqo7LPc14flhXPBA1z
	d7g1CemmNkZ4ARPRhWlJePar/2G9jiUQMmghp6HLJ41j66PG6uyfVZtV+xwba+ticIgIWB/8ySW
	wN8HOicPo7QoDu21Y9HE3CmeYKtqFd5Fdjo/6ebcgQVzJjg0VJqkqUcxFZwAEox8bQ0PGITVU9Z
	t4YJ7Ec0eGE4AjshItMoTtGsYZoTmHpv3a8tBw9S/nSN/zb82uvgCwL3tT2vE0zRy1o5GP320I9
	0WLtiAxTRFP4EPB8IPuOotoEigtqBXhw5EVisrpCBZRFQ+ZBFfyrxuk6UPza1zWd1l3GvFmhN+i
	lzlsp4MljG4Wi8DuuZUjNtEnEFY9VgvMt/SC7lmhjyLU+SY1hH3025bMsYSBjvHVjTmP82tsRNz
	6ZDyPmENsCxBx4rwf4FZ4AjPNPb3dR5s2n6lLwOiVjftQ
X-Received: by 2002:a05:6402:1e90:b0:6b6:8ed8:765a with SMTP id 4fb4d7f45d1cf-6ba37eb79cdmr30419889a12.38.1796313451916;
        Thu, 03 Dec 2026 07:57:31 -0800 (PST)
Received: from thinkpad16.ts.appmire.be ([94.110.48.221])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc65ddf159sm1896383a12.10.2026.12.03.07.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:57:31 -0800 (PST)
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
Subject: [PATCH 1/3] dt-bindings: thermal: Add Apple T7000 die temperature sensors
Date: Thu,  3 Dec 2026 16:55:58 +0100
Message-ID: <20261203155600.3911447-2-jeroen.trappers@gmail.com>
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

The Apple A8 (T7000) has five die temperature sensors, the tempsensor0..4
nodes of Apple's device tree: two in the power manager, sharing one
register page, and three in the CPU complex (TCC), sharing a second
page. Describe them as one thermal sensor whose cell is Apple's
tempsensor index; the TCC page is optional.

The binding was drafted with an LLM coding assistant and reviewed by me.

Signed-off-by: Jeroen Trappers <jeroen.trappers@gmail.com>
---
 .../bindings/thermal/apple,t7000-thermal.yaml | 65 +++++++++++++++++++
 MAINTAINERS                                   |  7 ++
 2 files changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml

diff --git a/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml b/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
new file mode 100644
index 000000000000..c5418ba9697b
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
@@ -0,0 +1,65 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/apple,t7000-thermal.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple T7000 (A8) die temperature sensors
+
+maintainers:
+  - Jeroen Trappers <jeroen.trappers@gmail.com>
+
+description:
+  The Apple A8 (T7000) has five die temperature sensors, the tempsensor0..4
+  nodes of Apple's device tree. Two are in the power manager and share one
+  register page; three are in the CPU complex (TCC) and share a second page.
+  Each sensor accumulates samples between a start and a freeze of its
+  control register; the result is a signed fixed-point temperature in
+  degrees Celsius, converted with the calibration the boot chain programs.
+
+$ref: thermal-sensor.yaml#
+
+properties:
+  compatible:
+    const: apple,t7000-thermal
+
+  reg:
+    minItems: 1
+    items:
+      - description: power manager (SOC) sensor page
+      - description: CPU complex (TCC) sensor page
+
+  reg-names:
+    minItems: 1
+    items:
+      - const: soc
+      - const: tcc
+
+  "#thermal-sensor-cells":
+    const: 1
+    description: |
+      The sensor ID, Apple's tempsensor index:
+        0 = power manager (SOC) sensor 0
+        1 = power manager (SOC) sensor 1
+        2 = CPU complex (TCC) sensor 0
+        3 = CPU complex (TCC) sensor 1
+        4 = CPU complex (TCC) sensor 2
+      IDs 2 to 4 need the "tcc" page.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - "#thermal-sensor-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    thermal-sensor@e02b000 {
+        compatible = "apple,t7000-thermal";
+        reg = <0x0e02b000 0x1000>,
+              <0x02230000 0x1000>;
+        reg-names = "soc", "tcc";
+        #thermal-sensor-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..667f9f37b824 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2140,6 +2140,13 @@ L:	linux-hwmon@vger.kernel.org
 S:	Odd fixes
 F:	drivers/hwmon/applesmc.c
 
+APPLE T7000 THERMAL DRIVER
+M:	Jeroen Trappers <jeroen.trappers@gmail.com>
+L:	asahi@lists.linux.dev
+L:	linux-pm@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
+
 APPLETALK NETWORK LAYER
 L:	netdev@vger.kernel.org
 S:	Obsolete
-- 
2.47.3

