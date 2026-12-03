Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302059;
	b=CbAvLxUJQMsQ/bdSeH2ckLFN+Hm0gWvplzxxEEzXHa8rOREo8/C9Z8v6qZsfKM/Z3d/l
	 zUsDQX4QsM2XOkivxy+wSezFkwALm7uMToSxzZfvQaiMRQRU3w3Eq/KQFrCa9FBn71amr
	 5SFg+CANxzKUZ8n8Zjwtign3JbAcVwHHvXKJRLZf3gVS3uIpXn6laEeFr1BihobcMU+Km
	 o2y5VSQT3mpvxY/zi54ktzJwfJ7Henm0egtGuL+VkA+wXaXpM2tkLJ1EtxP7hPdKfKCA6
	 RFqNm3P+ri/+HYljCefLxUSvRD//v8rrc3iqfJsT1t8sD4A/1ObRyLXzxAI8eHR0rKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d/2hEPk/xp8A3vECKGMfs9AVF7xsrOSK+yVEQ1SOKhM=;
	b=Vx6s/JUjGf5E8q/TCgj1ztOsDTjsBzIWqiPZO0VC7M1O5KYBSAl7a/sdTHHfkuuH2Nya
	 u5hirjW1IzH9HLhKpu8AyIYCSHUj23mpvNE6569am2cENkFCSNxhtTEnTD9on8HTwTG/v
	 EwFgTDEHyJ4gLR5Yrl2s1KsRFBGmiOR0pXbtUnGCAMe26ZSpwOicfrkvmZ/3Xbi5wfp1D
	 VOSj/Ou/T5DAv8AaSx/ScJN45zeouw56TRV+dIBsc27IM09zAGBAAB48cJ7q2nJ/lwjwE
	 HoxFvdQRi/k4jnybBpDbrGtlpK/WDEsXx8bdfX36ByIr9qI2QzSpZgnesf7bCW9BJLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJeEAnpQ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AC7606A68D
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 12:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77AC7606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJeEAnpQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so5776455e9.0
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 04:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302058; x=1796906858; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/2hEPk/xp8A3vECKGMfs9AVF7xsrOSK+yVEQ1SOKhM=;
        b=CJeEAnpQ0CIOxKJh6sujnXu3t/HifKNzu/AZodqzJz52Xefq8Ovu5VP/JnC/r8jrSL
         bKRgs0co6fdC1HUtyEuEwwUzZXxu4/IgeirTABJJys/Iwuk2FnfWalfYDY4jrB4Omvj0
         Bv6JPbQvjzl8+8XxmyC9JDbrbQTjqSUxT2J/pxBfP6CKX4UiZx7qk+rDoKSFrMmwM8FF
         Vut9n8ZvQx79phlvHJPpL1nIJfymRLc7tIsnmMpsOLO+4w+7bsvsDcvF/Hlf3fY3bxiX
         ZIyZ73iTSi3KDVzGvbkD+h+xkJertQ6Rz9oh85WQXE0UdnXMwmS8Ptww5iGVYoC0/MfN
         vFGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302058; x=1796906858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/2hEPk/xp8A3vECKGMfs9AVF7xsrOSK+yVEQ1SOKhM=;
        b=o8I4g8xW0z7WqEyH+zI4HwlExoJbz3a1DbLKfFHNu2s3a/ElIS9Bqzg7zcotGh0Kfs
         641TFxe7kkSfjwHUp2ZyZhK2pKwJ8upb1rAQa5Sgf79DPO3Hz6gvSugal19N4YxSlUPo
         gXbHEXPawq6iFQwSp1vduLdVMCfg4Z6X5WFBj7Vg3DGXeqZ8/sVH3n8YdOILNFiDqcNn
         DiiCUnlOdT38ju08gAYq55nUa5QVoriMkfFpSFLrk8wJqto6N2F3wSiGzyc+pag1UHkZ
         zi4UVGY0v1oz9mqfoZ2OBayGxC0M8vQ+OcrOgWte5BeRMMDPlRRfavgsDw1Jr4iS8ALt
         EfxQ==
X-Forwarded-Encrypted: i=1; AL+hErGxaFsBPtu7GbHTt7K3id11rCe7oWzKljrW6uzEYDVYlcQXFCcUUOS5GE10+HVKvZPSJ+1OCw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+iV9DUBjUthe4/BO2k9h0bKuAzCIyiOdYFzTg34IRlumsNBJKX
	rKvU7Q+NF6PVNAfRF+k1IGV31AshMuicrop/YuNn2X45mdaDxAdQJqjW
X-Gm-Gg: AZFdTZdsWoil3oh4oLnS+Ch9f796BC6qmGU7gIOg8h5QKAqUWVHhPaK2afAoeuNC9MO
	9fE8WlsecMXkSjmR62pIYxDHLV63UrkLCJtU2WnsSH2cI9qLwa77fZrwaHE6OQi5+xee5/hKvOI
	YPqD+U2MF1bBT8zlhq/wEEs5wu4zLxsn6J2cKKwVMUK5UCjmCdWdSIrkoMefVO71dhtTkDaLK+X
	mRPx+gwdpzMmdV09pNeb+gTX4oIsiFATIk0J/cD+YdVKrh0U17efhq+o4cupzfBywAhUVdpTk5E
	/2gc6tEvztkkKCesB3+Qey2OXrTs0Br7/umbPON3r0LNUoSGrJLU5LwOA7BUAINSMvZ0UA+xAsp
	0/9NU06G+UT1nog7ySs3hiUDJ1ULJoZaYw7WJ0EGkzvxZoxJ9HrB7TzAzhA/ToC9VPIesou0+dX
	3kPwByTgiLYMZY0Ffr99vAHenbXZUZQt5cnUe0N2c+xwtS/xFMRZ3WmT3GNfd7E7ERoBSN7AYCu
	aPlX2qJD6KGY4wHx9vhU/EHmaoX8laVPm+w7dg7nBFJq1M5wCHU9ul+tSNu68lpwS9TlcpC0aKI
	ffeocDxIwSMqYWwM4uG81EpG4Qoho2HrE9I=
X-Received: by 2002:a05:600c:4102:b0:4bb:b850:15ba with SMTP id 5b1f17b1804b1-4bbe19f2a26mr27520265e9.11.1796302057631;
        Thu, 03 Dec 2026 04:47:37 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:37 -0800 (PST)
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
Subject: [PATCH 2/7] ASoC: nau8810: move nau8810_set_sysclk()
Date: Thu,  3 Dec 2026 13:47:28 +0100
Message-ID: <20261203124733.2101884-3-mehmet.fide@gmail.com>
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

The next change calls nau8810_set_pll() from nau8810_set_sysclk(). Move
nau8810_set_sysclk() below nau8810_set_pll() to avoid a forward
declaration.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index e18439c2b0e1..3ebef741f07a 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -512,20 +512,6 @@ static const struct snd_soc_dapm_route nau8810_dapm_routes[] = {
 	{"DAC", NULL, "Digital Loopback"},
 };
 
-static int nau8810_set_sysclk(struct snd_soc_dai *dai,
-				 int clk_id, unsigned int freq, int dir)
-{
-	struct snd_soc_component *component = dai->component;
-	struct nau8810 *nau8810 = snd_soc_component_get_drvdata(component);
-
-	nau8810->clk_id = clk_id;
-	nau8810->sysclk = freq;
-	dev_dbg(nau8810->dev, "master sysclk %dHz, source %s\n",
-		freq, clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
-
-	return 0;
-}
-
 static int nau8810_calc_pll(unsigned int pll_in,
 	unsigned int fs, struct nau8810_pll *pll_param)
 {
@@ -605,6 +591,20 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	return 0;
 }
 
+static int nau8810_set_sysclk(struct snd_soc_dai *dai,
+				 int clk_id, unsigned int freq, int dir)
+{
+	struct snd_soc_component *component = dai->component;
+	struct nau8810 *nau8810 = snd_soc_component_get_drvdata(component);
+
+	nau8810->clk_id = clk_id;
+	nau8810->sysclk = freq;
+	dev_dbg(nau8810->dev, "master sysclk %dHz, source %s\n",
+		freq, clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
+
+	return 0;
+}
+
 static int nau8810_set_dai_fmt(struct snd_soc_dai *codec_dai,
 		unsigned int fmt)
 {
-- 
2.56.0

