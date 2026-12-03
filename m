Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287915;
	b=CPgrfxJWKmokBbZvhjxhRSVAUdCo8auDXco9eZVbemocUv1ClUUX3S/PQbi1QvhKiWQF
	 hEXMk1g2mLqMyD86DyLn+T+wTKz7bauVVkibuvQ/oUMxMmV6Rwgf3gbB8dT4Yj9/zWAC0
	 2D8/v0KAF7lHXGB8nyEpzyArFHjmLntT7vSi+s4+9Zag3DXmHx7W4bgGqkdMy3jhh9TOc
	 Ah//SOhNntoPD+3UoKjMkB5m5t70dS16dsKy8acxQkUo/yvihbp5zJgQC8AyvdtZi2Wm7
	 RvOmge6NBWSRY5ORurJE8inmqytMenzYygh2I6ps3xSfwHRD68LKg4kVRY+wWC4mgnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=XoyoSZool1xpO1TrF/dcYjfzZMQ0k3+LpZylELOvZm0=;
	b=2vH/hjA2hXDlbsMGnHK1a5XMagpoi0X1SAINZdMXrOgjma5HZ6T/Ft0gl5Co02/PfOpl
	 nSPM4TiuVxOmNwDotgdqsex0wgZ4cnRCJDfDtem4T7IDe8DDx3h3tfkpF7q0B31wnpznc
	 JZynGsvO93XHyqscL0V1K4RkBAK+uY3vyO/rlGcpO2Y4cVGMlF7x/8zhgt8HDKeGEodKG
	 d3aXR0wwE5Q+jHGkWocO6ln0ZiNSq/DnnxtSDLXf9g+aOllb56Vtm5Y8tecTlFjXKwQ5Y
	 Lgb+CulJNDqVNnXebkEoegiTdGYqM4m8cS5ymbRBm1XV6/AdLLjVNP2sH47xdizWipQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Y9RrONrx;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A686606A689
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 08:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A686606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Y9RrONrx
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so143445695e9.3
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 00:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287913; x=1796892713; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XoyoSZool1xpO1TrF/dcYjfzZMQ0k3+LpZylELOvZm0=;
        b=Y9RrONrxjxLg3Kk/J2A2quDHB9acmSB4yFMtyI6yVL7oaZhBUEKgZJQbCJEcA0u4c+
         zR/Hp0ekkGow9krwkYJM1NHuGAZNyRAYJ2MZ5HygsQnDzaq7wSOc8VE3d63TMnJAaKUg
         UFjR59iJUaQG6mUgNNz/FSybBOWdmJd1Bn0dk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287913; x=1796892713;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XoyoSZool1xpO1TrF/dcYjfzZMQ0k3+LpZylELOvZm0=;
        b=inogouZML4qoWy46ab4bOjzqUbY5+p3OT2cVKlijgJYysmcxHJZ2fm21NmPj3GQS7L
         klS5CrngCE52vwelnJ499jjUw8kXHt84frKyl/XGXXxr2Cki6SaK9sdxWelmWaHcmDtD
         09qkdke0WLlCZ9dsPaYHW52q0clKn4ecL8srlvcLrRirpzAUoadM4Pm3GD8Lcd6SNW43
         9PgZ2ttIVCP6F3wpXOHgMCCfjXEYloUGd1+8sTejvh9JNxgUN9e4VnvvKA69yzjfDpva
         sng4Do+bpCMUvK2woIlpfWTuqBko2myBOK5AXHur/9i5S3mFK+xcEwtGp5AcfamYqgds
         fnBA==
X-Gm-Message-State: APuU4Z/80PCXxXrHYkYZPRwpWWltJf4RPUPCyqlTjjez9QRYzoqTt+LN
	NowAPYweXwvS2Ct9ube1bPlVN3st5nBm6b52MytC+iNSOe26T5O95XRUM/fh9sM1sME=
X-Gm-Gg: AZFdTZcestf7c6hEm2+bWZIrzRXPypMGSEBH21+pbqBx8qGX/+kLlxi6OKt2KLVgfct
	YwZ7Tpow9CNGwJsPu39diawRWTtyWC+gwA0OfBbhfo1YiHzdMp/LEcaw+RhnOpXML89fxqP+cbL
	EUZnVoYHOwG6oD6cnC91uF5H5/JyhWLDpjMGO6GBXGcLzFlWtJp1T3uMkawNAybiE1CWAzeYvfX
	c5rop/ZHY6tXLa360O0WmrPN4e2tR5xKCmE9a7zR1iD/lBJ+F+SozEaPpHrHXbq6rCI/GtL0A8S
	2ukRrjsyMP7rMrFQZYaX5JtJE5aXC6Zko5aHQLaasn9ZKvkPcWKuu6SXl3VAad0KxqqDz1RHQ7/
	nBLCfwAq+pXcPPpoItQ3LGToJljuk2tuPhfK2bv41LLb1Ku+xx2NYwaF3SOCatYvUIp8JWSPL41
	GFKC9NwTq1hYeY7kFUP0fuOrQcVIn2MxTRmignZrkt8z9jBTu4J0ySyMGRligbzEK59vK90CvzK
	SN9LX0XwpRtSnmqMcbP2TCOqup43MrRGcdKsNnuafxJ6o9Mb3rfJ6sY2dyci9bL4tsDXc+WP++f
	nuSAfPcP7uj5a/DE4sE4XHhd08nzdA1OvcwY49vweq+ZeJib7dqKtDlFo+3flBKb5wotlVe6AfM
	Mvi/KYMET+g==
X-Received: by 2002:a05:600c:848a:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bb8880993amr791615545e9.7.1796287913063;
        Thu, 03 Dec 2026 00:51:53 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055020sm112429175e9.4.2026.12.03.00.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:52 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:29 +0100
Subject: [PATCH v3 2/5] ASoC: pcm179x: Refactor regmap value lookup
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-work-v3-2-e8a96f1c44e8@amarulasolutions.com>
References: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
In-Reply-To: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

Use a table lookup to find values for fmt register instead of switch
statements to prepare for additional codec variants of the same family.

Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 sound/soc/codecs/pcm179x.c | 60 +++++++++++++++++++++++-----------------------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/sound/soc/codecs/pcm179x.c b/sound/soc/codecs/pcm179x.c
index c9c4cebf92cc..31083b438b0d 100644
--- a/sound/soc/codecs/pcm179x.c
+++ b/sound/soc/codecs/pcm179x.c
@@ -65,6 +65,31 @@ struct pcm179x_private {
 	unsigned int rate;
 };
 
+struct pcm179x_fmt_table {
+	unsigned int fmt;	/* SND_SOC_DAIFMT_* */
+	unsigned int width;	/* sample width in bits */
+	unsigned int value;	/* FMT[2:0] */
+};
+
+static const struct pcm179x_fmt_table pcm1792a_fmt[] = {
+	{ SND_SOC_DAIFMT_RIGHT_J, 16, 0 },
+	{ SND_SOC_DAIFMT_RIGHT_J, 24, 2 },
+	{ SND_SOC_DAIFMT_RIGHT_J, 32, 2 },
+	{ SND_SOC_DAIFMT_I2S,     16, 4 },
+	{ SND_SOC_DAIFMT_I2S,     24, 5 },
+	{ SND_SOC_DAIFMT_I2S,     32, 5 },
+};
+
+static int pcm179x_fmt_value(struct pcm179x_private *priv, unsigned int fmt,
+			     unsigned int width)
+{
+	for (unsigned int i = 0; i < ARRAY_SIZE(pcm1792a_fmt); i++)
+		if (pcm1792a_fmt[i].fmt == fmt && pcm1792a_fmt[i].width == width)
+			return pcm1792a_fmt[i].value;
+
+	return -EINVAL;
+}
+
 static int pcm179x_set_dai_fmt(struct snd_soc_dai *codec_dai,
                              unsigned int format)
 {
@@ -96,40 +121,15 @@ static int pcm179x_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_component *component = dai->component;
 	struct pcm179x_private *priv = snd_soc_component_get_drvdata(component);
-	int val = 0, ret;
+	int val, ret;
 
 	priv->rate = params_rate(params);
 
-	switch (priv->format & SND_SOC_DAIFMT_FORMAT_MASK) {
-	case SND_SOC_DAIFMT_RIGHT_J:
-		switch (params_width(params)) {
-		case 24:
-		case 32:
-			val = 2;
-			break;
-		case 16:
-			val = 0;
-			break;
-		default:
-			return -EINVAL;
-		}
-		break;
-	case SND_SOC_DAIFMT_I2S:
-		switch (params_width(params)) {
-		case 24:
-		case 32:
-			val = 5;
-			break;
-		case 16:
-			val = 4;
-			break;
-		default:
-			return -EINVAL;
-		}
-		break;
-	default:
+	val = pcm179x_fmt_value(priv, priv->format & SND_SOC_DAIFMT_FORMAT_MASK,
+				params_width(params));
+	if (val < 0) {
 		dev_err(component->dev, "Invalid DAI format\n");
-		return -EINVAL;
+		return val;
 	}
 
 	val = val << PCM179X_FMT_SHIFT | PCM179X_ATLD_ENABLE;

-- 
2.56.1

