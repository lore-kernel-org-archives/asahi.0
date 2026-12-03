Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302059;
	b=z961Z4nicGyiV3liyJeyAupD6aERS3Pe2tqa3GiH1zcvuIBe5uh+aRejAUr9U08kjQGU
	 ZvSyVrKX87tKyYkTXkHUCSIRqaI6Q8zZAzwij5p1vtnEbb3+ai/vGcvpKc0hRmPtGXY0d
	 kazsSJx3SPd0DbnV+RRdhrNVfV9tjMawzXCcNpGZwtXlG3WTR5tPJFIY9mB+gQQpqT7uq
	 v+Gh6eI8Tito00Kuk2ccfljDucKORBHYvQdZhujQFwNSqS5JC68V7Cbw/EkLzr70z3C+N
	 AU8VaHV/LI4yTHCf3kRxvxyjw6lAB0DY+YCBBicH8r+ELVoPE9dLJ2J6qfrVSPayeuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zbevf8ZRdsPN36teUs9N6lUaf1Ik6GkcKqNcJ7nldkQ=;
	b=qg/tjCKRR8GErE5cP7uxE6/k+kO0I1eb3ppH8Zlh6xhmuHpZbsf1MV3sdTCwo60h1Es+
	 MBV7eJ2tDPcB955EJBqAsMLVjSuJy0aQdrQuCt1w3UMbdfV0fZI8RgNPnPASnD/lGTPGT
	 F4j7uqqy148paImGtErn0sLJYp8u7dhpPPvQTXIsosS+sN26PfUgewI58+5QT8wlzKfW5
	 02U+YJUE4468/pU8kn+RlZF9gDGUT2/q+RkJzyupC8KHnDxZRxzrXlLovn08WM9COlpse
	 2bG8qt+lqLAgE3qvpZWeSL2ZOIlfv1uy6lQflerz7837r26lQ3ybFdsXXqRYRoDSVpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNGfPriG;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594CA606A33C
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 12:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 594CA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNGfPriG
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so10114527f8f.3
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 04:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302057; x=1796906857; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zbevf8ZRdsPN36teUs9N6lUaf1Ik6GkcKqNcJ7nldkQ=;
        b=wNGfPriGlQOxpFDaRuMStdTyIqDlnkKQoLHi9NHDpNnK9JU4MFQWghpN13l5TYvB6b
         1un4514kLLRH3jdvXHQvANajDeJdtxA6ptLGENd9y4gW6+qwaQHyd5UKERejgzjwzOb6
         R+ec+GxM2Iqjz6xFTLpWcNOuCGSik2VwGOJubLb3vBSTRflqYMr3BIHetW/gM73HYPB8
         SB45LsKIOdqrkNsr4mzLGVx4/AFEBrEWsj09VqEtid+6qQr3ltsOpqfFXBytmVP/OVc5
         1UB94DBZdFb4k7iPgAgL1B/oIwQVtX+PzLgOWVtkZxWY94R1ix44JY4uheEfH5iFxidb
         7hhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302057; x=1796906857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zbevf8ZRdsPN36teUs9N6lUaf1Ik6GkcKqNcJ7nldkQ=;
        b=NS/rWQk9nitNkCteJBIMmp02aqvONaC/keNqmA7ZqRGijEZ9E3QFmldiuCPPQRGM47
         1fJUthBOdr1IPqEE7XPW53Eo6Rf9xbRI+0t4CyS95x3tvwmYLWGj5XhVLk26Bsq20+QQ
         9RcoiLqZiBwYhxbceZQyHZLIc60QYp/uqRL5FbOOOrLQGUGwsVvVu9J7S1Bll+OIeOK3
         ZeWqOgbtCbRtbAHSHn+72+1fpw4QcjQVxgnbxPDPeYN7Gv2+PsMQncAq8c5ljMEwrXxZ
         BKc0BdIhHY7Wdaihx7tQUi1/wIblM7fpc/XX70edb7jrPCgHewSX0M2Pmq0T2qN+Qbz9
         COew==
X-Forwarded-Encrypted: i=1; AL+hErHCe8ZpcVnjdauOKgo2yzEVerBrFeRyoCvdkkkWC2UsplFe8NZrYLUFUe89V5uKlrR5ljVtYQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8pr6UmgjDXdAmjy7302aniR3SQHNSRl1/rpezaqfnlMgpsjF8a
	Pr3WnM/acD3PCNwksWP1cZIpmiRxgIyjDsM8nLuhTlqH4MrxxwKrnmaU
X-Gm-Gg: AZFdTZeOeNHFMKSocrD41IwQx99OWor/gSHbBv4/ZH6UynH0vMJAVHy6vQYY4TClTM6
	74Ps8NUgnstdu6QyYojrSSlKTWc1hs8fiIgv0GxGtTFCZ8TBW9XdSf1IuGLgZ5XcoUb50Xw0cFU
	okzPFa5M7G+FNm8Sksk9v/ypGAijIE2uralhzuvIH5+t6MjY3PgUymHtcMiw7Vq39awT6Sisi/s
	iB6YGx+pCp5/U1hwJCly53Qj0QSldSAxM96mg1MkdjKMFFUIQU+2vjVMSDOcZtJVEXNbiuf8X7c
	ph1pQzoqAyvcHbtxvwIycr1T+4OdvUu2Lzf4tLDUfwvuDk3Myj6da0sVjzzogj/JU6c4p1fboKf
	xkxS3VH1wQWPHmMZVji+ROzljqOOTFbedxMmvAd5bvmb8hYrXV8icyzpGfjh2Y6UAgOQoh/E0EH
	1D4M4DPC/FZJHp/1wxsbSLQxg0jr7PVGVz2xSFS4GKOnhCupRNZFM8RBgVk2C1FOir3GpUT8+Hv
	95goJHDa3Ma868/JPBzm0N7VjLDXIT7cS8F4X+TG/mLrbF6BW6vPyDX0iC4v6FKgHtEuAvlCSJ9
	1JHaivesELbXQtCAmt+DUgEXqKLvpckvUDeE
X-Received: by 2002:a5d:6f0b:0:b0:4cf:fa10:2d31 with SMTP id ffacd0b85a97d-4cffa103183mr2668720f8f.25.1796302056597;
        Thu, 03 Dec 2026 04:47:36 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:36 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 1/7] ASoC: dt-bindings: nau8810: Add MCLK clock
Date: Thu,  3 Dec 2026 13:47:27 +0100
Message-ID: <20261203124733.2101884-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Add the master clock input. trivial-codec.yaml has no clocks, so move
the nau8810, nau8812 and nau8814 compatibles into a schema of their own.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 .../bindings/sound/nuvoton,nau8810.yaml       | 51 +++++++++++++++++++
 .../bindings/sound/trivial-codec.yaml         |  3 --
 2 files changed, 51 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml

diff --git a/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
new file mode 100644
index 000000000000..285dc08ab289
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
@@ -0,0 +1,51 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/nuvoton,nau8810.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NAU8810/NAU8812/NAU8814 audio CODEC
+
+maintainers:
+  - David Lin <CTLIN0@nuvoton.com>
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    enum:
+      - nuvoton,nau8810
+      - nuvoton,nau8812
+      - nuvoton,nau8814
+
+  reg:
+    maxItems: 1
+
+  '#sound-dai-cells':
+    const: 0
+
+  clocks:
+    maxItems: 1
+
+  clock-names:
+    const: mclk
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        codec@1a {
+            #sound-dai-cells = <0>;
+            compatible = "nuvoton,nau8810";
+            reg = <0x1a>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/sound/trivial-codec.yaml b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
index 9a35dfb17349..9fd2802bf391 100644
--- a/Documentation/devicetree/bindings/sound/trivial-codec.yaml
+++ b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
@@ -27,9 +27,6 @@ properties:
       - dlg,da9055-codec
       # Nuvoton Technology Corporation NAU85L40 Audio CODEC
       - nuvoton,nau8540
-      - nuvoton,nau8810
-      - nuvoton,nau8812
-      - nuvoton,nau8814
       # NXP TFA9879 class-D audio amplifier
       - nxp,tfa9879
       - nxp,uda1342
-- 
2.56.0

