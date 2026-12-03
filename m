Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302057;
	b=ZXiEv+AbVW94sS26NVGPTvu5RJMiGSW+nM/rYmFo7HuIBNJp198PG60qkOXWD3AIsiSN
	 SJ788uosp+4gkHQEl4Hq6vTRCsxfzH1AdfvL/b8p12sM24EIrqkSiqtNbSw3pbmUH6M+e
	 O55O+FwpTJ1OsbWz67KMPG4fqvIxHSWvVnfdZ4a2wM6+G1ZCZBdFhpSZv0UfGrZwPQhfJ
	 G/9ldJQJ4rYmFtCF6Bjia3ple4sGe6BBumZCnobub/TGUjnK+xV48Pb44g9hCzWMDx6Sb
	 czdv2SVoEDgFPhCXOFLa4bQvC8ODYC5RdQmBkDo5Qtqu3fyaKQ01xBxemU0fU1FEVUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yfsirtqDTEcbptkfdZsJgJD6NOsWRAJkVacJQOQBKSY=;
	b=zj/CtXj9crqXEG8iBVwD8NKGuEkOu2eSPSGHuYLV/TzgSvbOCi5gbOxA4k62L77MOSGu
	 Wi1zE/B7z4e1czSNU+FX+4J49V2Y4FeOvEGsJC2LRL0OC3rcwwkQuMPqniRrugOyAJt2t
	 XkvHXysvDRyQwKuvAev1/FIPV6+OohUGdsx6vMO20T55+sG+inaBSNFvcolzikVLsHwg1
	 nkpDuGntbWxhg7jIG47/pjV1rJ7fI4UkbBR1ySc7deRAKlF/M1XqXLzwbhXjw6+6u4UZf
	 W6kFSE1+NVKUf+6tDaRbBolGW77Lw6DHue41NcwNe8xgtUvQ3iD1z5X6JaAaoDKqH8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6tt6mZb;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626C1606A330
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 12:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626C1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6tt6mZb
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so85041015e9.1
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 04:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302056; x=1796906856; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yfsirtqDTEcbptkfdZsJgJD6NOsWRAJkVacJQOQBKSY=;
        b=R6tt6mZbtiDcO7pw3GaINLkYm4zMCyRS8lIEFyyF+LqWUPq6mq2d6Tkz6oZ3hsQTCM
         diF3tBUARmsKtLcDUniRIbR7FVc6W1g8DUfGqk603hiJY0V9r2aYcAZo3dJN/DITFN7f
         tUWPC78szZwQ3f6hBD/FnUlV4IelDqCK55BKa5D7sdp6Yphzp7r9UPNiFxtO5EzxtW5v
         DYfAkgLlcNe/yJy51QIp0wupXtLl6KT2xbbGvQixfBYhqK+5wpHcNjoGJT+Iw/KSbniB
         eN3wZY4rY0SmDQRlwtw7Ta6pU4zGaMm7Y4g3O4eoAEBg7w+Lbq/cjLmJAC80hKpHzxAX
         IPCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302056; x=1796906856;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yfsirtqDTEcbptkfdZsJgJD6NOsWRAJkVacJQOQBKSY=;
        b=0hYspd4CNiKuFlmAUZ0MCnbNnDin3836WJjS8t6SBqNRhS9VoZtvycTAbaDwehDvnj
         aQ7EG+rPYXuqGX/h+6QR415sRGIvEgVBbuj/iz5ZBafgYjKEF6TAtSkuTIM5fPhVYS7j
         3QDMUH0TubxCqEAy7s7sbK591V9SN314P0wFHa69KfQaG670u5TD+iJ9g0ruduKe7ssC
         Ac025nCaavOEPVwNJo1U5rJJES9jETufw+ZCa2hAfQOOQ3Fka+Lxw+iozGieQwfTcY8d
         1aGGWfP2slHWFQb5vpOAvSUPF64cW6hMGeq7oD2hTpgMk64Y/Zeg1ZzWKYmFf2L55VCb
         yJGw==
X-Forwarded-Encrypted: i=1; AL+hErF0/jEcxMphXEPqtm6925FTP5geQa6V0iY58Na/AfI2aXaI0QIwbuVfpTypqFXBn19AYmA55w==@lists.linux.dev
X-Gm-Message-State: APuU4Z/HetWupXAtYvP0Id+x3UPNvbZSWxC9hRg0q/Okw5EkNk7OxJyo
	BFvmLMeSSE69WiKIBBeRWouPus7xaKnmSuXSlHKQaZr3vTDOpX3wX8st
X-Gm-Gg: AZFdTZfNOcwMs3C/oEol7whe6zrGDJO6oqmUsJzI5lvJtD136lHm8dYmM027WzLvbre
	1WDKPq4BDIU+Gay8dUP3rs6DlpkAofDBBHzmUskaz3mmIc09cGlO8aIq8eEnYpOViG5xrnVZ7JA
	tML4xpvtf8w4X3zVbIt45wwFEQA/pm9oxAH7cOyCe6MfuUp4nhEc+QE1HdQRWTrR6JvRW2cusLQ
	UXl0ATy2gegBq9wkF7AQyds1wsBEOhOossO9aC76QhVDEW7vnf4b8yciHgaII74DUicTwOBPlDW
	aNSIG5yWA090pKaXt26oZ+YuKKuyvG7ppF7rBVxPedsarbcm8e2R5Bp6HVLSqt7OMJSW+eOwnG4
	VfuHZcKIPgToY4SS3QTnFr1AHYKH/CO95W6ztBSWwi5OS8CWUkvzvRD0vewwDvcCFYK5FJNav3v
	dJr298PVooeXlBFZMJIQxfxOdF6v+ZBZkSn8rhmFIHV4i9TF655CJPsQovBxzRO5/gnIHotW26m
	xCjAZwPq3JXrLPdt0veWyarnsF2cwG9qL0qMHsjsRRzU0S3uw4MDzGN5HqNXTIbGOhL7VFUsHjv
	mpykIIO0ugdxwhAH0JwNMd8xOa/U0SLHijs=
X-Received: by 2002:a05:600c:a08b:b0:4bb:6651:9eda with SMTP id 5b1f17b1804b1-4bb88922ca4mr798907885e9.14.1796302055607;
        Thu, 03 Dec 2026 04:47:35 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:34 -0800 (PST)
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
Subject: [PATCH 0/7] ASoC: nau8810: add MCLK support
Date: Thu,  3 Dec 2026 13:47:26 +0100
Message-ID: <20261203124733.2101884-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

The NAU8810 needs an internal master clock of 256 * fs, which the driver
can only divide from MCLK. With 25 MHz from the AM62 AUDIO_EXT_REFCLK1,
48 kHz and 44.1 kHz both play at 48.8 kHz.

This series lets the driver take MCLK and make the system clock with
its PLL, along the lines of the nau8822 changes, with two differences.
PLL_EN stays with the PLL supply widget, so the problem fixed for
nau8822 by commit 390cdd61a947 ("ASoC: nau8822: reprogram PLL after it
has been disabled") cannot occur. And the PLL is not switched off while
it is programmed, as in commit aeca8a329502 ("ASoC: nau8822: Add
operation for internal PLL off and on"): the NAU8810 datasheet does not
ask for it.

Tested on a Verdin AM62 with simple-audio-card and mclk-fs = <256>, on
6.12.120 with the series backported, also with lockdep: playback from
8 to 48 kHz and capture at 8, 44.1 and 48 kHz run within 0.2 % of the
rate, and a board without mclk-fs keeps the old behaviour.

Mehmet Fide (7):
  ASoC: dt-bindings: nau8810: Add MCLK clock
  ASoC: nau8810: move nau8810_set_sysclk()
  ASoC: nau8810: set NAU8810_REFIMP_80K only once
  ASoC: nau8810: Lower debug print priority
  ASoC: nau8810: Do not configure the PLL if freq_out is zero
  ASoC: nau8810: Don't reconfigure PLL to the same values
  ASoC: nau8810: add MCLK support

 .../bindings/sound/nuvoton,nau8810.yaml       | 51 +++++++++++
 .../bindings/sound/trivial-codec.yaml         |  3 -
 sound/soc/codecs/nau8810.c                    | 87 +++++++++++++++----
 sound/soc/codecs/nau8810.h                    |  3 +
 4 files changed, 126 insertions(+), 18 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml


base-commit: b5b604242c1cc418d202d29d73fe8ec2db833a03
-- 
2.56.0

