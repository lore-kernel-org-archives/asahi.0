Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287912;
	b=N9RPy9J4Ddv4KeLcsdJIAMPuRujzRNNfcLun87zaqlG8a45FCI7eiCq6DqGKXxLT/ARE
	 IgH4TYtjfWzFXoIqh1fRDAyA7GF8NEhqskUwXZlpL02WqyYgfeURpynTnvI7tl2eSAw94
	 HZQfcHNngkb7A0Tvh0sspZ5hF5itGoPeNuH7/ywYGH1m71hLazWHu8jQMFu6uUPZwVfGT
	 eHgo+PUAJqL87zvVqDjPM0nZSdmdTyCq9g9xh4gWtydddQaX6ErRI5vy+F0JdU2ieUZxe
	 A9/64wTyQ0rLDHI/Q7sASpoeXm/UT7LUW3z1Jm0DWDsoTLoeOwjpL9vlRPq9kze2XAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=eH9fEIIWFfSNtv3D41dIGLGngG/JNJPelZO5HeTwr10=;
	b=jUzpZb9m5jNEzU/ecUEUdZ0VluGwS6933NmJOxs/wqsTxbOO6DlpELZsBKDfZYEdR1Z6
	 OnWsQWd/Y0qBw/T/lDesOu2mX+B5dhz2corWZoJ3lVdqnZJbX/rMBCh9eOa52jWvk6v7w
	 Ce9WmMeic0qp0fUrFz5W7h3k5+xvjve9UuaNNIzleJD8wd0pMMzIZaSQzYpgIxhUm+S5k
	 bQpCCMDxViGJsMyuUK8oHkC7ZgIcgJb0RpSMJE3aswFfJtrZ6DIXpiktwrfv6nopsmvoF
	 3tF10kLrgdloU/+Nl0eSWs6yws5G4P5KwtqWOHDoQOayYZadEzzGlZq7j91uV9Ba5mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=IwCr3pxY;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B31606A322
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 08:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B31606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=IwCr3pxY
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so128819575e9.1
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 00:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287910; x=1796892710; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eH9fEIIWFfSNtv3D41dIGLGngG/JNJPelZO5HeTwr10=;
        b=IwCr3pxYAYFR9tcSSHqZ28JzVYY9YTnBdBTtLXK2QOcvEAEcjgXv4mG6/X/seKo5Fk
         2nbNjY3yPp9L44IO1JlKMWCtx2xAGwx7Z9ydjCcqdUhWsTonsDfrdjatV/m+FEU1RNh8
         H0t3ODDJXyg6xeJrOEU4T7fJjJVdPHjF1Aa6E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287910; x=1796892710;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eH9fEIIWFfSNtv3D41dIGLGngG/JNJPelZO5HeTwr10=;
        b=GkE/200XdOSf84IAvk3pujs1bQX9YwV2uv8x9cKYP5P5hs/Qi73dq1zLcmguNS+GbB
         VXWu+bUgOWmzsldH7Kuk6WT6CnH7skpbuniuzOrhNdGPCufushLNeBOtXdS3lWUIP5fj
         K0u7s9cGpWoWWtHBrFjY2PIZ5xxd5liYSGU7M5JAoK50LbZeA/anLNbRFxYHrUjyrMLC
         nObfFraWf9U+N0aogk0+gDlCqEcKlvjUzVeZ8GndmBH7rpUlPqDF1zNEN974dojvh/zD
         zK9ovFvunXgSQWnWrwr2TOsaUNvC+OVFrE6YDAkEJbCouSUilod4hemssXg/qFRcAOZ7
         zQjw==
X-Gm-Message-State: APuU4Z9xVegeHlhqkWN4BbYmGK1ZnOmCOZYPE2HcMbh4bp0j0oAb2qCs
	P61vsUZ4OqVGVU41JiWdC6IuGi2vzHhbOkFAXY9Rx2JUfWwyhIBrs9RUjPvLSVDMsSc=
X-Gm-Gg: AZFdTZcZUYrXqX5wT2EhJuKQxa6pWf65962d01bJ0pSpdJx758XLQA/wbdyy332Sc65
	7CDeASet6bcQPNX4jqNH7HYLYf/Dtxgiax/KF3Aa+Huu7893TGg8fJ86g5nrzfq+vfz/dff+EW7
	jjclsjCghExAgcggO3+LG3OiuMgvC/P4muOdkJynZKqC0+iL/r4ZwurSxsDjRnl/ge9FHpT6jhv
	FpLDlG/QDLm4yYtgB6j4T02gZp5Htir4Vo8eD4/mE0jhg5qbZVQ3XUgc3/dRqqQoMrN/hTgrqXm
	7yPI1h/05gp7+jZdzD1lwmmwhYSw/YUlLIA40r7u/Yrohe50bXSm0DW6KLOURfhy9nXPGitl7Hs
	j0GnqPUprfnw9yD6OiJ0kXSvz0qhXlCEOk8g5Xak/7AS26HwL6WqHAq/dBjboscMkVgUYjWV1XU
	tX5p4JHPvYjq4zFJ/1e62sWm1JEy3RtvP0WQ3dOCG/HlpnAykh2q+ozQwABdjie5aSVJ4VkX/kp
	Yx+YBY47OltQIqYDP8I7xH3ZxA30xqSqAf/dKiNembnZx+Rr4sPCDLOpqean+pSYfou2AI99ohN
	oyyVIRgCwZDxDt4vT9TLW5wbONr61JGHSAApe4ggp7Y+tq27hEYfwcjZqe0JpSRVirveCOiws6N
	KH61RpRlmTA==
X-Received: by 2002:a05:600c:4fd6:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bbca9a47f9mr203333315e9.0.1796287910462;
        Thu, 03 Dec 2026 00:51:50 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm62650705e9.2.2026.12.03.00.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:49 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Subject: [PATCH v3 0/5] ASoC: pcm179x: Add support for pcm1795 and pcm1796
Date: Thu, 03 Dec 2026 09:51:27 +0100
Message-Id: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOwQ7CIBAFf6XhLGaB0lpP/ofxAAgWtcVAi5qm/
 y5UD8bE40tmZndCQXurA9oWE/I62mBdnwZbFUi1oj9pbI9pIwq0IgAU352/4Bq4oSAroJsSJfT
 mtbGPJbM/vHcY5VmrIbuZaG0YnH8udyLJ3E8yEgzYgOZMqpoxYnaiE368iuCu45C+CmvlOpTrk
 X75pPr4NPkNK0E2nHMj5R9/nucXVw5LCPUAAAA=
X-Change-ID: 20261002-work-705f20b60284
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
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

This adds support for the PCM1795 and the PCM1796 to the pcm179x driver.

The PCM1795 is register compatible with the PCM1792A, but it encodes two
of the register 18 FMT[2:0] values differently, so the format encoding is
described with a per-codec table instead of the width switches. Only the
PCM1795 has real 32-bit formats; on the PCM1792A and the PCM1796 a 32-bit
container keeps the 24-bit code, as it always has. Left-justified, which
the driver accepted but never programmed, is added on the way.

This series is based on a work done in 2016 by my collegue:
https://lore.kernel.org/all/20160311232856.GC27257@panicking/

---
Changes in v3:
- Fixed entries in pcm179x_spi_ids.
- Use the same FORMATS list for all variants.
- Removed no longer needed startup callback previously used to apply the constraint.
- Removed no longer used format field from pcm179x_model struct.
- Added missing left justified 32-bit format for pcm1795.
- Link to v2: https://patch.msgid.link/20261016-work-v2-0-9340b9555fbb@amarulasolutions.com

Changes in v2:
- Added missing entry to spi_ids.
- Added SND_SOC_POSSIBLE_DAIFMT_LEFT_J as supported format.
- Updated description of devicetree bindings commit.
- Link to v1: https://patch.msgid.link/20261002-work-v1-0-f0e53bc7331f@amarulasolutions.com

To: Peter Rosin <peda@lysator.liu.se>
To: Martin Povišer <povik+lin@cutebit.org>
To: Lars-Peter Clausen <lars@metafoo.de>
To: Nuno Sá <nuno.sa@analog.com>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Shenghao Ding <shenghao-ding@ti.com>
To: Kevin Lu <kevin-lu@ti.com>
To: Baojun Xu <baojun.xu@ti.com>
To: Sen Wang <sen@ti.com>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Cc: patches@opensource.cirrus.com
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Michael Trimarchi (1):
      ASoC: dt-bindings: Add ti,pcm1795 and ti,pcm1796

Roman Smrž (4):
      ASoC: pcm179x: Refactor regmap value lookup
      ASoC: pcm179x: Add left-justified formats for pcm1792a
      ASoC: pcm179x: Add compatible string for pcm1796 and spi_ids entry
      ASoC: pcm179x: Add support for pcm1975

 .../devicetree/bindings/sound/trivial-codec.yaml   |   2 +
 sound/soc/codecs/pcm179x-i2c.c                     |   2 +
 sound/soc/codecs/pcm179x-spi.c                     |   4 +
 sound/soc/codecs/pcm179x.c                         | 103 ++++++++++++++-------
 sound/soc/codecs/pcm179x.h                         |  10 +-
 5 files changed, 88 insertions(+), 33 deletions(-)
---
base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
change-id: 20261002-work-705f20b60284

Best regards,
--  
Roman Smrž <roman@amarulasolutions.com>

