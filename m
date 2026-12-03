Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287916;
	b=Kx0jN6dliWprd4GuaskXJ+cewaIUCGzcxdQrnjvJU4LXmsJ6bSn/imhfsh+Vzla3CBqV
	 FI2/kDhb4tfG13XI/fsY82W35y9W8mJ9902xqVAF/whnWUYx+i7Swm12Jwv7d3VabX/yK
	 K9mX17/etHTus+cZdAQlVvHiQ3Hk+oyPi4Vjj2/9/ESn0FhL3Eps5doBy/Uq+nW3tRfKw
	 f4Z4oZJoSgWvxw9L2C45hfwBKAYsaBT6xU8n5P5JcjDuIeCtMlxKSPKs6FH5fW3qmIvPx
	 U/rDQPO1BEuIi/NcANYhhUdOFa4y0kz6I35k/YiGeC6d8lmUV9bW/wxZll8HWSrVyMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=1fOmzXn3u9zo0sna15AzAfOlCU75reFcJrhzZETswUk=;
	b=2G0+U4TjGklvw2xvkuNPcalKJxA/uTN5xiH5J5dRLeDtWPl+svDnpt9EsXrSyKPgad1j
	 NMzW66mqyqxxj86xa1/YowydttdJiQ6yj3tD0X2+9w//f1xASVB0b1wC/nnAqnhadQVTC
	 0No6UKWiQy3BLF449xK3U9i8IUJTulf4JdUyeHZ+jRGgRR7MmLkUhqfn2/zWz2jeOKud0
	 ErM+7fj4KhaqPsYy0dxkz4mQQ2QzFWnSHJKkdM1JDP9tD47gcHTpsfCj5DuOAV/f9bpd0
	 hBsOrjNAx/8w5+38+gEuPFOml1GON7j8RhaCLUpoI3K10Xkcy9LTOaAJDI4TvXH50Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ApYVuI+e;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3748606A697
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 08:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3748606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ApYVuI+e
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so146147125e9.0
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 00:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287914; x=1796892714; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1fOmzXn3u9zo0sna15AzAfOlCU75reFcJrhzZETswUk=;
        b=ApYVuI+ek63DVPWpwZymDuQd5MgNly5E7bBcDxma62u/RLfcwEvYy9n9vAGDGszkO9
         vQ+m53E/f1PMtmIBow1cj5IIbPUlemidBb/qFYzcfOMGy3Zc5HfL+kG7l/wKgvhicm1n
         0ISikTu5Vb3W9MyGttVISrgpuWxRkBsYcEvuQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287914; x=1796892714;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1fOmzXn3u9zo0sna15AzAfOlCU75reFcJrhzZETswUk=;
        b=TXN3VStg2de3N0yWj70wexd9AwOd/ZPRB1150x3WbC4l38aX67PYpY4uc00dhUcp6u
         I3uId6Nl9LQfFsD5z7lm8EWActv38OKripsoFORVTxh09qKy09QAeIfddSisROPXWUYq
         +BTBEheteUFSOnF5XeFe5CU7CqKJGTEpBZb57wBYPiBoemTcFJwZVtH874p9fLtXTlyq
         JBHRAaFj8CDtEw7ERGLC69WjoYzaRis+XTqKog2MUb005Icw6fhRbeDjVfHdPsfpRwGO
         ExuDrFTOLDIJE54RDNeY8+iwjlvDm5xpgCQ/O949D/oqQcwNRm+oQ8787G00EUCLzWru
         +pIw==
X-Gm-Message-State: APuU4Z/Dsrq6bTtQwoSc1XVMtjTyvIcUxgv/LusOaOqwUY03/wrYehA0
	rqHxiZv8ZduqJ7ckFQOxoe7kZxnvtfKOcUQttDGYj1R029sXf434E4JYcjhbeZcW8uc=
X-Gm-Gg: AZFdTZfPmiqzzi9bxTNQeLRidia6FUTmdEnlJrxNhw5EfXmuuQsPHtKHJfu7FcLmgPe
	ZwsFt4d9fcALf+wqzzAKSCsAtLBMn6OQ+IVWaMjCVtHrJxyK0+emzRJSAK/eNtkHyaWuGHwOkSW
	fL8056aF7ycl3Yd21YZzc2JFrdxcWZ8umRMIOOSJe/t5bwL0mZ1v8NU/CxHrDMeE9AS3/G6rZkG
	E4Z8s+3s1rdfDMxaHL3XbZ5PB8g2hvWJXCNBnJpPnTZv0SKwge2dfRVEDUuN6dKvse80YKrLOZ/
	8rVCHv7CxGUEQmkbryOVgQVYrhyQ9tkEDWGJd/XBkRCbu/VcYxu9ojnIHoQqptS+4w6meibyULs
	vcXJUGSssv5gPutvIQVSoP6L4gi8naKxnbiu6U5Id3/ShZ4rKN83fu9FizFwT8aZ6SxLKatxr/O
	uTYOLCtA2TtoVFyNbsrAuGKOfL7WlZMohVS7K0sdCmWUXrbRIYg0BFDGedTuPzpKZYy7tC2JUZG
	TeNiuUduq3YeNzVuhy17iUJ/U2jY5jYIEjLgeR6EN5Apmnc4y9AwvjND+npzwudl3KtY6DKAlRU
	lIsnMPFlYW7fKSzZG5W6T8IyPL/Yo/U0Zq7bPjmyVWW6WWiiOgQYuGE2DvpfpGRvY26Z0D80as5
	agxDzuzGCIFw=
X-Received: by 2002:a05:600c:3ba5:b0:4b0:a307:46f8 with SMTP id 5b1f17b1804b1-4bb8880f29bmr928502315e9.10.1796287914240;
        Thu, 03 Dec 2026 00:51:54 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055483sm59493485e9.6.2026.12.03.00.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:53 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:30 +0100
Subject: [PATCH v3 3/5] ASoC: pcm179x: Add left-justified formats for
 pcm1792a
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
Message-Id: <20261203-work-v3-3-e8a96f1c44e8@amarulasolutions.com>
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

The left-justified format is supported per the datasheet, but was
missing in the table.

Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 sound/soc/codecs/pcm179x.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/pcm179x.c b/sound/soc/codecs/pcm179x.c
index 31083b438b0d..559ecaa32f59 100644
--- a/sound/soc/codecs/pcm179x.c
+++ b/sound/soc/codecs/pcm179x.c
@@ -75,6 +75,8 @@ static const struct pcm179x_fmt_table pcm1792a_fmt[] = {
 	{ SND_SOC_DAIFMT_RIGHT_J, 16, 0 },
 	{ SND_SOC_DAIFMT_RIGHT_J, 24, 2 },
 	{ SND_SOC_DAIFMT_RIGHT_J, 32, 2 },
+	{ SND_SOC_DAIFMT_LEFT_J,  24, 3 },
+	{ SND_SOC_DAIFMT_LEFT_J,  32, 3 },
 	{ SND_SOC_DAIFMT_I2S,     16, 4 },
 	{ SND_SOC_DAIFMT_I2S,     24, 5 },
 	{ SND_SOC_DAIFMT_I2S,     32, 5 },
@@ -144,6 +146,7 @@ static int pcm179x_hw_params(struct snd_pcm_substream *substream,
 
 static const u64 pcm179x_selectable_formats =
 	SND_SOC_POSSIBLE_DAIFMT_I2S	|
+	SND_SOC_POSSIBLE_DAIFMT_LEFT_J  |
 	SND_SOC_POSSIBLE_DAIFMT_RIGHT_J;
 
 static const struct snd_soc_dai_ops pcm179x_dai_ops = {

-- 
2.56.1

