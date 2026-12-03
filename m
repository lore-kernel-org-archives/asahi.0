Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302064;
	b=SnuCNy8O+D//mn0nC7ypyV3POKB9bk6xrjbRCERIwAZTTmxAFOK+7GsgxsLOpHFh28sq
	 e8/ZLiWewB8ujqkgvtfkfQvui3BextEAW9AMObAtpSTWfBQDaCUgYwBjSJSBSvaXBZzlH
	 qB5TN4qTKM2cwWNBuIcEvinDl4vRjFz/3mKHCXww6RRMDjwa6VnnZGHjmehqj4xBMSOlU
	 PVL2LKYkBtuwacjOXsBdMC4OPYrd8ZcauAhBkK4gZHA6+pZL3NU1K1RiAut/lrkdejqJ8
	 tO93enNVgW4TxPl9wkqq1dnFHw73/FvBFWlIqEGHhzqqLPwHYCFufZHAlH/ZxFE3ylQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YNu0EvafrzHxrrCp3PkXBWZQHW7taJsfmj0v+JAO0wI=;
	b=5mP6TH6N/FigMQUFvUrUqU9nmpcIO9QcCF7ZeNWI4a1KIAJ+ccuRkc1j/Hk5zoYoEG8c
	 u7kWxDRPETxx5ExhyajEhBGxrS5B04EeLVcOA2N1M+71vOT2wuf5li2W4b1sWqqXg/k4R
	 FYa09FnCaQiA1dsS3x1cq8jGXSooihcP/s6to+RUOjUHms8IZ81kNMF3yp0V66JwPexyZ
	 UJC9wuL1swLTDnIBs+bOhu07MQfzhtQie5qR92lu8IhnBPMBiCiQgJ/TZ3Ex5NELSdSTi
	 nlei9Yu+A4E0F5GEubqVuJAN01xH7XcYfp/gTapLL+v2I+FwZdND6bosWZyUz4i2PbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lKptcQgA;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8385A606A69D
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 12:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8385A606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lKptcQgA
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so8510176f8f.3
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 04:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302062; x=1796906862; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YNu0EvafrzHxrrCp3PkXBWZQHW7taJsfmj0v+JAO0wI=;
        b=lKptcQgA2xP9A3iPs2hru4JgDr54Lna1HVlc9SN6s2vJRbRCi608WUuk72ZrRK99yY
         w1FZl290ZIXHG4mQKleFiu4Dq9XlYbKXWro6/mg9OF4q8n4HmKI43DvKcKA0YNEWQTdD
         AKd5AbSj/6ITrAZD/gBqmmqe1Ef8JQ4OkF/eyXdecvShZVx0RzVyfl7XuuF2s8uUBkLO
         nGfO6LCU24ZM+NlIDl2291aevDIJJnpvN02YxODX25NToBspxM0bW8WGEMUXHUepFQ51
         Nd/ZosSPzPSZRESH9qLHfL6K/LiL7uNETgzUV6OqAy52yiILP74v8mXa3+v2YvpcOFHA
         hvFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302062; x=1796906862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YNu0EvafrzHxrrCp3PkXBWZQHW7taJsfmj0v+JAO0wI=;
        b=P76G5UJS21wg32nGMsev3AaBI0MOoLRXoMBbT2G2sxB4zEp7U4+D4Ir+WbgYTmroC6
         g2rQFzFm1OehReGnd9SuDjjwlcsgr/SxqnXHGvvAKQILZeCf6Ap3COpcrKJfWvCS9lML
         3dOjp6AS1yar35gR0fktnpRHFtktuZ7Lqhv9xoDMoo4Ka8Jd48QDXf3BWXKOT6ZKq+3/
         pnQPPfRfA39JFCKg5qolvbTkrasM2PRZwk/+EHX/DAwdV/AMIgRnZ6ZiVuE56paYuJYs
         6D8KUMW8mzhH5mdd71kmG97nmTjqgf94++S+eyaoJfuvqNxSRb4ZB/w1CuD566hsemtr
         mxEA==
X-Forwarded-Encrypted: i=1; AL+hErEsdSlCRXO4Bl94cgJe5hEO21KRWcM0sbud+fK3a8JSv+zk+rC1N1Ig1Cw7v7xogak5WZJGLw==@lists.linux.dev
X-Gm-Message-State: APuU4Z81JQaq1xcm0tnXIAA6l66yTIIPD9hUwMn4EoXSOraSO3wI7xIm
	h9iAy8ZtzueY+fnuWUMxNsv7QB+Zp4LaLpVlxCEZRe5IwZBusyaouO3G
X-Gm-Gg: AZFdTZdgG7sTh3F1YUheQx8Jrpu0IYSkImSC+zw9nw5ZZWQ+1NnOOx5SlBVStzKWczT
	D7xBZkljR0HWHdGiXBP2jOOi+NyfYIF9BKE+z0QnWIa2cv4/uwoPf9AznnQfDDaa5sINDp+Yb80
	VlasRg1Ed1sN8d6Us0tlPn9W4VDfUDo7e9+/XxTWTuJKuzW/KfDherH1dcqt7a2hO+n3nJ5Gwpj
	uR1pjPn+E7I5vCO4c0lcTnJVycSFlCXKuBetLXZsjLUUvEoQc0p8yEgRLeydqPxG/Q6ftgjLJlW
	RMGcvYJH9qHCwVewFyeTINJ6o9wg+bc7RKxUndiw3N2Zz5Xvy80ViIJt0NjOGyN27+333Y+D12t
	CgYuUw0andkgN2uPbqAFGw8h/XUi03yd9fa7u2jqb3lgGfUy6hgeROYiHLLFcgxNTCoypgoDwTA
	0zTkLghZP++emv/zTzAf7ud/6n/3+gapDkuUb/EPM4ARQbi0xmGqV0XFUdOQthXoSzMwge2aDss
	C51mdxXQCHW0Mp4rZz+GT3pwLdGvRdviamCY6T1hU4mJbnnlzVK0IZbLRolcWPz7WSiEZvmSHzy
	KtzRu1JzUOww2G7bHLmZTMdpHlxeRs0kpvo=
X-Received: by 2002:a05:6000:2990:20b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4abb0e46a25mr63334154f8f.18.1796302061886;
        Thu, 03 Dec 2026 04:47:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:41 -0800 (PST)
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
Subject: [PATCH 6/7] ASoC: nau8810: Don't reconfigure PLL to the same values
Date: Thu,  3 Dec 2026 13:47:32 +0100
Message-ID: <20261203124733.2101884-7-mehmet.fide@gmail.com>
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

Record the input and output frequency of the PLL and skip programming
it again when asked for the same values, as nau8822 does. As the PLL is
then not programmed on every stream, hw_params() selects the PLL and its
prescaler itself.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 14 ++++++++++++++
 sound/soc/codecs/nau8810.h |  2 ++
 2 files changed, 16 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 1a309d5c7454..a27fa63a2887 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -561,6 +561,10 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	struct nau8810_pll *pll_param = &nau8810->pll;
 	int ret, fs;
 
+	if (freq_in == pll_param->freq_in &&
+	    freq_out == pll_param->freq_out)
+		return 0;
+
 	if (freq_out == 0) {
 		dev_dbg(nau8810->dev, "PLL disabled\n");
 		return 0;
@@ -593,6 +597,9 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	regmap_update_bits(map, NAU8810_REG_CLOCK,
 		NAU8810_CLKM_MASK, NAU8810_CLKM_PLL);
 
+	pll_param->freq_in = freq_in;
+	pll_param->freq_out = freq_out;
+
 	return 0;
 }
 
@@ -772,6 +779,13 @@ static int nau8810_pcm_hw_params(struct snd_pcm_substream *substream,
 		ret = nau8810_mclk_clkdiv(nau8810, params_rate(params));
 		if (ret < 0)
 			dev_err(nau8810->dev, "MCLK div configuration fail\n");
+	} else {
+		/* master clock from the PLL, through its prescaler */
+		int sel = nau8810->pll.mclk_scaler << NAU8810_MCLKSEL_SFT;
+
+		regmap_update_bits(nau8810->regmap, NAU8810_REG_CLOCK,
+				   NAU8810_MCLKSEL_MASK | NAU8810_CLKM_MASK,
+				   sel | NAU8810_CLKM_PLL);
 	}
 
 	return ret;
diff --git a/sound/soc/codecs/nau8810.h b/sound/soc/codecs/nau8810.h
index 6a7cacbe044a..33cf0d599c17 100644
--- a/sound/soc/codecs/nau8810.h
+++ b/sound/soc/codecs/nau8810.h
@@ -273,6 +273,8 @@ struct nau8810_pll {
 	int mclk_scaler;
 	int pll_frac;
 	int pll_int;
+	int freq_in;
+	int freq_out;
 };
 
 struct nau8810 {
-- 
2.56.0

