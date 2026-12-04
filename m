Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370214;
	b=VzdtHibMg3gvL1euSf/Q2PNqpg3W2egYFAXnNygOCTQxMSXTdCe+fiDwEgMU6O3xiB1M
	 lJFG92ecoGCSpjB41xqBA6DMTrIptCG+NIF7iFtos8djDFc6uJ1hT0IKeODNFTtzc7e1J
	 yQ4QNpkpgmePJstwqkVBxKNrJe2fNXrtvlxZJfNqqMJtF+mj3p0WCnF9jTeYkxyEYn5sZ
	 XRpahoSrvVDTfrDdJSNUgiB8CDNqhl4TYLSEziTf1wWZuMjGfXCJWRyTAaIOhzN9XLntI
	 u07OqGvlVQlY8vU6t0dWJDTOpWF34s5yqzAYan2kQhwxvFnXdHLP8yaMOoOYJMMFB/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wgBQGL4z2/9BrUXwvBW5+wq4Zf0ZHVKEnlyMS8q4zfw=;
	b=osv6lOyAHNFtetpfw/gWEJxHYzj9/ITham/xwQq+JORSHRD41gPvA2pf9WePOlrSjFyL
	 rUvIOtJemPlM75NT5TxMNPCd5sUpl2TUMOL9FewqlTbw86lAQoh+IN3QbEmAyvY6QJjc8
	 jQwfuGt/Xss/02lUWUQa9mjUHgD4/wfz8k9IH5BiJ2TdL8V1lr3/1lbI7CT40bQ+/URuA
	 WOTZczLBCNbCeyCVzkV8D0kCwjWJeSaJwvXD7KmJ152ZllRHlIjCPVoWMC5MiJqoavJH/
	 C7QXw4foLn6/Q4aLHuhSthw4JEb5kDdAOP7ATYwhj10o/pHh4iz011O/ri/JML359zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYDSSYs0;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA2D606A68B
	for <asahi@lists.linux.dev>; Fri,  4 Dec 2026 07:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEA2D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYDSSYs0
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so4940865e9.3
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 23:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370212; x=1796975012; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgBQGL4z2/9BrUXwvBW5+wq4Zf0ZHVKEnlyMS8q4zfw=;
        b=NYDSSYs03q9j+A2FD0gRq2cKtX6iwcYtBzV00SiaP3IqWcqqJxqkBiNdBt1tF6Rq7/
         FUNYlnEx2o1pHB3X2nxUNLlxgB/0yfBXNCXpeuWoSuE1cMX3TaVa11LRo1F58YieJWal
         5p0yeQpXxCKwiZtEKPC+IrtbEUSwgGbf2PoqLsNxNiHWclS9jV9TILn2tXSQExLJTbLf
         01PHAM/ugtZ8EmKr37tIgdGK3sGbcFkVXi9mTDAO/nWO5iJX3UQd+1gRH0EjAKPUVSKj
         668W4iKbAFOWLtJaK5bivITp16xDS0/X/v1XZ5CVCn4BCFkESZPhK/eJHdGZ3eoH4lMY
         PFhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370212; x=1796975012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgBQGL4z2/9BrUXwvBW5+wq4Zf0ZHVKEnlyMS8q4zfw=;
        b=eAd9nQ01BrY7XKC45BT7pmSZ4fLZn/W3xELc9WkN3uodAH22WucmiKU2fxlVQypHZd
         FC0mEfvjiWWxnMiib4TjSEV/V9IANJDbEYxipkbbwjC+oLw0RUKgEULhnqTnjbHF+2vx
         ZcgUQ5EPoBQShgewOxRZgBuH83VhYAezFMwyOKPiwRjXcD2lblWf99cWf7HsFC2HW4NM
         XCrCHPnHxcjUuuuSSudDSxkT/N4LleBf7DPPCwsrbHrtAOS3iKqwq5CiuPVOlq0rkDTo
         RLSCAXDhuAdyZzxhG4lIYwRZT/yIIO7GLCjrxHEIYFcmrSC18/WuU++W1dWoi+YvmCiY
         IpLg==
X-Forwarded-Encrypted: i=1; AL+hErFzsPZvZpNWg88MF2tb43hnsRrYDQCDAY2QAiADAJuHOciUPvhA8icL/Q1jjNc1Gm0nG55lzA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9tYBmcDYzolzpwupM/bgYq8xAZk2HilA+W0cv0AdBrM9SHl2GU
	C2Qzh5Y7WVUfxoON4ETosFx2BaFejNySWfoNSliyp0w/xPsml5Gh8Xg5
X-Gm-Gg: AZFdTZe4nmGh1j6PhTFXfzFoq14PPbeDtLrf6c2S9c7rabxqMQSRzuwfWiRZ3k6wkRp
	cF9YLw5q5d1DW8jfJ5mocJxtEqnFG7ASvQYAiQBpd2lEULKx6JOEOpid+PhZMt1HmHleXXJRJ6A
	tdWMnbhKTs3j/YLmpe859ylpSrWyz0RBqIwmPDYmdJuKAxT2bIOHfPftXze4IazaRVHtF5w3Z5L
	IQmRON5sRNs7wkd0SyFtucMkfjDx6L6GBoneHYWaQV6kRabMRGQyfVVGFg7qTq4faml/GnpBMfE
	VVEPhq5B5/5rSNlVpsLeCei3OBb/wwEQiaUxd+lwAIW/NXnusG/Alv2q4uzHqGivoIvjywvtP+7
	kYXhyuXxff0WKFsS/rJItONOe9FL5qijG0yKF/zvfKKR2nSeLBuiUm68BE7zNW6gZdtoIvNBWbh
	dSmy3b7iemkzgHYczpywMNEMetj/0Qrt5qqT6xDBF7Ba3aUwuAa6F2dsFq/dwjJeRmHc3ex0d16
	fTHsFhfrO3b3dimgqfnYBciv9pbI/FM1aF6L/tlH7MC5S9/tYwv3YH51U6NGtmD/oP7ICWVPohv
	QwxgNYH9ZSIC1MqlezfPzg2uh36QmrB8zGsUbGBicXSARmubg4Q9/lUEMhGkejlu39b4oZ7mbFd
	VzUFq8qwDQceJm2QjXqHfECbkSWapFfDTwT3tC77bXK0TuN7kf7lSwzeZbjq6EnzBmw==
X-Received: by 2002:a05:600c:3b04:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bbeb8cf058mr18019875e9.30.1796370212247;
        Thu, 03 Dec 2026 23:43:32 -0800 (PST)
Received: from thinkpad16.ts.appmire.be ([94.110.48.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm129692405e9.1.2026.12.03.23.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:43:31 -0800 (PST)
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
Subject: [PATCH v2 1/3] dt-bindings: thermal: Add Apple T7000 die temperature sensors
Date: Fri,  4 Dec 2026 08:43:26 +0100
Message-ID: <20261204074328.3741080-2-jeroen.trappers@gmail.com>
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

The Apple A8 (T7000) has five die temperature sensors, the tempsensor0..4
nodes of Apple's device tree, in two independent blocks with their own
register pages and layouts: two sensors in the power manager (PMGR) and
three in the CPU complex (TCC). Describe each block as its own thermal
sensor node, with a compatible per block and the sensor within the block
as the cell.

The binding was drafted with an LLM coding assistant and reviewed by me.

Signed-off-by: Jeroen Trappers <jeroen.trappers@gmail.com>
---
 .../bindings/thermal/apple,t7000-thermal.yaml | 57 +++++++++++++++++++
 MAINTAINERS                                   |  7 +++
 2 files changed, 64 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml

diff --git a/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml b/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
new file mode 100644
index 000000000000..1d969a8fbab2
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
@@ -0,0 +1,57 @@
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
+  The Apple A8 (T7000) has two blocks of die temperature sensors, each with
+  its own register page and layout. The power manager (PMGR) block has two
+  sensors; the CPU complex (TCC) block has three. Each sensor accumulates
+  samples between a start and a freeze of its control register; the result
+  is a signed fixed-point temperature in degrees Celsius, converted with the
+  calibration the boot chain programs.
+
+$ref: thermal-sensor.yaml#
+
+properties:
+  compatible:
+    enum:
+      - apple,t7000-pmgr-thermal
+      - apple,t7000-tcc-thermal
+
+  reg:
+    maxItems: 1
+
+  "#thermal-sensor-cells":
+    const: 1
+    description:
+      The sensor within the block, 0 to 1 in the power manager block and
+      0 to 2 in the CPU complex block.
+
+required:
+  - compatible
+  - reg
+  - "#thermal-sensor-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    thermal-sensor@e02b000 {
+        compatible = "apple,t7000-pmgr-thermal";
+        reg = <0x0e02b000 0x1000>;
+        #thermal-sensor-cells = <1>;
+    };
+
+  - |
+    thermal-sensor@2230000 {
+        compatible = "apple,t7000-tcc-thermal";
+        reg = <0x02230000 0x1000>;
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

