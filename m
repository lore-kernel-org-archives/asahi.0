Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302060;
	b=NYUS51L8NKAz2ATBwtutkUl7I3+aWrrxSSqe0+IchdVctrn6WqlYB3h9AfxzzHf++Rjf
	 muKZdc1+Ah1zJps3t4w36s3vFvqVQqkJqlpihajbmVA/A4aexoaB4m2n5BV5Mgb8K399s
	 gVYpj3esYtkY9uhoLtU1wR59GlzaDbp/A9c4BcVapyI+M7UN1Llxwo7ukJrV4FMv3i9P9
	 VlPtnv2Ih4F5CH05pshmaV8rvHyZxpWxxYABSM51/52kWXw1yFHUTHyNXzOGZVHa2uhmc
	 Iho38r21JYADm7gv1ukS0uwsu4vPrIeaVdRhUO/8NxBSALaPsCyrbaBUSGm3jWNYn+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TAvHxaQYezQ9ev2yja0ToK8NJzOOq8xxArlchJc4vOs=;
	b=tHxRnIqudGGD9MgToHoLk5ovO9GdT9uUd+MskVbxvHj+w6pA/DZ44Yzk+tmHYddEW2PR
	 8mHYONt8fYWpdGKmY3HA9bajTil4iGMSccmpZKN7SjBwQBCbYsvfYXLP/YKY9GZLRqLO7
	 wtuJE/nYG5AP0j0C05ualigX2XPunKFkZy9Pqt25GaeozcJ2DbDJ9aF8W5x9cHGTfVMCb
	 4JyDSkCVqsn2RqrtmI5z7sEYQttQz8ncXEC19JNT9ZTp1qLoMRt+nmJ1u51UhYxnfLXE0
	 bXjUPvHfS/h6NMsgIefhX0/ALdfsUnuUXgkx+X8mb7CqzdCHbb33ySfGi6KIQ51IE6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qXKZpEa/";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BD2606A683
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 12:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60BD2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXKZpEa/
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso502937f8f.2
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 04:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302059; x=1796906859; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TAvHxaQYezQ9ev2yja0ToK8NJzOOq8xxArlchJc4vOs=;
        b=qXKZpEa/Xoy3Jj22CMmk+F0LNQNvWPRI/nM6lYpwPG/twHRbNicAds4xFgSoLK3G9N
         FEz41Pq3ccxqYxx94G1qf/56sO/uCcFIhFYE4CYHqc7dh1szUgIwlI9Q8S3VRpfvLIuo
         3Y7yRbGY6dmZ6Jafayy3X4V1mxOzPfba1hNDivFGl1o18R55fC6519xgi6LOfAFN2WVa
         GsYdyKaxlpAo46QJJVOLl0+V4A7L1UR8YjpMl6v8qZL0pGi6YVs7ZXI2gxOFzWhzX7QG
         GK6Ml1gmbQrNF+8kZN75ThcWEtpD+4r4+XtbEgKRjkoDR27KdfNavymgjsHL/BORxgIy
         yhtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302059; x=1796906859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TAvHxaQYezQ9ev2yja0ToK8NJzOOq8xxArlchJc4vOs=;
        b=iCWa4KcxXo20ohoKl+dHaIpE0ZKw9wj69hNo54R5ApXlXmvF1D1XLs0wbXLBwmuwq3
         71POcdw8aSdSyGD0fvMltQs0hUV60xdTN20nsC/XxX3hpnFFa6hVTt5yYX04RF0RQH68
         Gkn5Nwjgk0wZknBhxvQMABVO3KaG/4JGuObheRUmIwRmISSm9arwWftc2il7iJIsq4+Q
         qdrbQK95NuhcwzxEBpLdVmQ+3Fj71v59wHv9gGg1m8RBZgBGWizHRijnBz/nYChZYmMW
         mn1fZSWcGb8D3LRJ9sUBAQHgVfw1XGdZCrReJ0ipJG08VAFZVnFhaAag0gmVWvzyJ2mH
         DS4A==
X-Forwarded-Encrypted: i=1; AL+hErH6eaNI/gcvAw5Py82j9Xl8e3AOkkA4U2DtAZnmS9Q2NbQauVa2v/YczKqv/SQSDKm7JZAJ4g==@lists.linux.dev
X-Gm-Message-State: APuU4Z+0qMq7DoxEZG0I5yyWPMlZITGUN/FXNK64xrF+SylrQ3oh8n9c
	n2pEQe/tpaLNdTNZRX/oZIAG8QvZpMIJckq+yVBAJrUHFlkWMhom5BW8
X-Gm-Gg: AZFdTZc8dB+2WLqgAaLEAXebT7OGO3XpF5mWL46vC7XyyiuotVxV35NRQ/02zVF12vf
	we65LL2+1ikFGsLLfng/XhfqAVprdtwfH+xlEQ8VNClY4gRLiXLQTU5If+ItscOnhYRy0Eb68+K
	ht9saAW2MMHZwj+Fnnm4inYyMi3C40IfzlizBzwriNnPi6Szz9MJmKNJB2IXLXaY0kbxiwjEiuE
	VihTCZZ7PNkTqcyCIk5L/rmRw3/bqJ0UVM1mZm5mR2s/L3rtkx2kTR/bS5wvflPxGSlrYBtaAZD
	zSC/4sMDRhPfVu9unMlbRDUIRGB3M1ID2uhrFng5Ti+/xxO8MFCtCc3YArF/87t4A3Q2lZhMckk
	wVqAJewQr+/JC3F5CbvOst6zjvAEgAgVMj+G/xc/2mfVdu46HwwyLM+o8mkdBxsBN9QWreRk1nw
	yImS4KjYxazxC8okHF6Zw2Huigs64/qP8RMTS2f/xZbn5rclIJ2L6ZXObNaU9wJjVnFXjJW0CAL
	kPTiRes8fk606oF3jU//6a1YrTebeUgxoZI3wa1AwByTIFT7XpCvG+kUY+170P29a54yRsGImPg
	vxp4HDf6OL3DY5fHyn1ml1vdwi1eu69okqE=
X-Received: by 2002:a05:6000:1788:b0:4a9:1649:9eaf with SMTP id ffacd0b85a97d-4abb86e5099mr81554593f8f.57.1796302058831;
        Thu, 03 Dec 2026 04:47:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:38 -0800 (PST)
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
Subject: [PATCH 3/7] ASoC: nau8810: set NAU8810_REFIMP_80K only once
Date: Thu,  3 Dec 2026 13:47:29 +0100
Message-ID: <20261203124733.2101884-4-mehmet.fide@gmail.com>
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

The bias level goes from STANDBY to PREPARE and then to ON before a
stream, and both PREPARE and ON set NAU8810_REFIMP_80K. Set it only in
PREPARE.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 3ebef741f07a..de268eb68e53 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -781,6 +781,8 @@ static int nau8810_set_bias_level(struct snd_soc_component *component,
 
 	switch (level) {
 	case SND_SOC_BIAS_ON:
+		break;
+
 	case SND_SOC_BIAS_PREPARE:
 		regmap_update_bits(map, NAU8810_REG_POWER1,
 			NAU8810_REFIMP_MASK, NAU8810_REFIMP_80K);
-- 
2.56.0

