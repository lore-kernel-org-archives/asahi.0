Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313452;
	b=FXQ1SHZOxKapJyXhpXmMlc0AzFsYdrsot9lpjhVUgoQCwvIs+xPPESDaDRxkJkPtnc2E
	 sWsJ8huZDNqz0t7lD+HT6z7w5TgUEUJ4FvjzjSrYfX8JRfQASPOMy9J5/wInFjy0QORXl
	 Ft/j6nbNE2ZeGfpTFmoOaY7dP/ElH2hQMeCFIA6SQcRJP4bdGev9f9Avf6gB2y5id5+vC
	 Tr0NZn4o4ETwPxMZC1rZx5ckFGIfmBxIgce1htrvbqTgEzFlMfonf6lp6agvubM/HFE7v
	 rpetzvw0jyOz8Mrb/jcjO/vlRMEMd42c2TISan0eC9WAwiq5VJF0nBxGUDOxDqMBiPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fcHKEpQ8d/bE82uNf/B3T/xARUwqZyVhLdS8EbRnxJc=;
	b=wGFPoP/y+7fSartIoaG3VApioMBzdKv81hLSd8UFU+lP/NCz8MWanuIwS8qlEtgWzVOv
	 0uJaXfeka+Zml/tX6lfdXShCyvX/3h+qPLS+DvmXlQXsIRRc0hYQzfhsXxTwEcMeK1GMb
	 7Ab3vjZXhsDeI/19IZRscZPN/zPILW/D2dHEz8Lov+PLK743sYshJ78yGJkuY2WQVo9TT
	 /Mcyj1Htl5KmpcJY5RRMXCgtUsux36/C06FWYWI4ODiAzAN0r3j8zlQomIu7f6iPx/Hsg
	 WZ8C51ZyEEVNeha5mEWHCFpype3sinKA060c/rdZw3rW8Qqp6pX9lt011Kp4fMf4fLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnd0UyCD;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F31606A322
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 15:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F31606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnd0UyCD
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so16939236a12.1
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 07:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313451; x=1796918251; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fcHKEpQ8d/bE82uNf/B3T/xARUwqZyVhLdS8EbRnxJc=;
        b=hnd0UyCDBCTGvGxzp4rrU8i1BIjbZGEF/XS6rDJ1fOZ6rAtu0MIrxPyaaO40FCddAY
         0LupalopWPKZrsrfJR1tEtDgBiB3icpiKk0IJfPfDwcwljBp/0rMkAVYu7DPcZbgS530
         2YebHOJ/HvX6DBrp2nXvPevyPcazlIugtOs268D6XFmB0iFvrRFmETGdcHA6O+e61y/3
         eh/1JIKWvCuEjsPdQ99iqa0b5E0OePrDdfK6q8VbYEXGg+d4lYCUebO+k1i9H90RFrSH
         tiXCp8Ca8Z0cfsuIyF3YmJRa4bLWvkrkyFk15icXpAJuJsctqXiIpIHuw2zc2CqGL1BM
         O9Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313451; x=1796918251;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fcHKEpQ8d/bE82uNf/B3T/xARUwqZyVhLdS8EbRnxJc=;
        b=b2rg43DGuFA7aYAZvF1jpM2LkgSxz3WEopMYZsfXRSO3DftS6dJjZeFklRsko2Kwmd
         95wjGkZBs9bhwnaIQ2+0iKfMLQYoNV7Qr5oUOZZ7+FUwFc/PFaDw6luw1Nz2mG8pDIfm
         ihtf+u6AqQw46KJUaU9fcQBDO9mfjb+LlhkQbYnYUiM8J9VJFyXsK4Z63Q/YwI0zBNKJ
         VxLTm7/6ykeRMBDan86FpECNR8axxF55IsrYj8+LNomkqFLdOhU5bHJeU/hTLWdi4c0l
         aIxSbSPZMXngfsL5a0Sc9e422AwSFZAx5Da3phc1etUyA+O/veCi0otnxn1HwrO3Jbpr
         NKdA==
X-Forwarded-Encrypted: i=1; AL+hErE7wvcOz/JkhFZJq+XkCUB6fF1WwIiz3yAwtA1XmKaP+WOsHJbTXg+3mgiV2xr2Qc1HF5TadQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+1B2MF6ssVnYVXLRgmPNW0PYqVSQPQ8NYzwk3PjVn9uDn1f7b0
	vUchAMKlO+YeRGARZ6kyVmyFs4/LsFDYVR142W553ln9F1xCIzsBQnxv
X-Gm-Gg: AZFdTZe/dzyKNQFO6ZGatw3jHtT+2BNvDJSxveJr2AHRnMzzX005yXEw/94xCkOFxEV
	IfNQSoGo5YHdDMSQSvcIiB4nD/8i9DcAb9t/vw58K2qGYxQ/q9hi0relVoOkAPi/sg7QreQON5o
	IS5GeeETPPanpywUKBTvCKOU/TmEwUCkKJwtq91vr0SRzeZk/lK7vZAVdyYDzc3+NnxI/vunI7p
	OEaS38uz+o26FRFS96shv6WKRj7HatHqYRbfcFVcJ7d52CvKnrkInQJ2/TjzkPYFMmZpIzFNGi8
	oetVhjvw+uJEN2/3j7m4PzF2bDc/0pyEyWvyB98nJjICJ4yTGD0cHt3e6gew7N2/z9KpvXo6kUQ
	DiyzoRP1iyPriNf1xtpPz0lIXzk1jKwmJqNQzYDvVNBpylELiQY/XkNif1VYxrx8m1q+UQmXAol
	GZw5J8Mv8smv/0X6JsynDhORWz1epKyZVBugeqZMGrlQPSxPRdXWDMPbCcSW2BE1kof7ThNR1D/
	PflXj9Ofl/N9f59UDqMNXv/0QERSR3KQFlVFjc5xF3g9r37fKcq9oFaMxbyluaKyPAGO3+ZKajC
	SZu0d98AxiGwMc2w112uSeVqLlFciGUYjfDZPSV2r8xzVUfmTtwBKohAIQNNJe3HvhO/6HIlk0Y
	+gt4ExhNzE7Au7VNXI2ZNLrFgfJq436VLxMtBNxfRmPd8
X-Received: by 2002:a05:6402:274d:b0:6ba:92c3:ff04 with SMTP id 4fb4d7f45d1cf-6ba92c40932mr26037226a12.26.1796313450601;
        Thu, 03 Dec 2026 07:57:30 -0800 (PST)
Received: from thinkpad16.ts.appmire.be ([94.110.48.221])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc65ddf159sm1896383a12.10.2026.12.03.07.57.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:57:29 -0800 (PST)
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
Subject: [PATCH 0/3] Apple T7000 (A8) die temperature sensors and thermal zones
Date: Thu,  3 Dec 2026 16:55:57 +0100
Message-ID: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Apple A8 has had no thermal zones in Linux: unlike Apple Silicon
Macs it has no SMC doing thermal management in firmware, and on iOS the
kernel reads the die sensors itself. With nothing reading them, the
only protection is the hardware failsafe (SoCHOT) at 120 C.

This adds a binding and a driver for the A8's five die temperature
sensors (two in the power manager, three in the CPU complex), and
thermal zones in t7000.dtsi on three of them that throttle the CPUs
from 70 C, with 90 C hot and 100 C critical.

The register interface is the one iOS drives (AppleT700XTempSensor):
only 32-bit accesses, a freeze / read / restart of each sensor's
accumulator, no writes to calibration, alarm or SoCHOT registers, and
the per-sensor offsets from the tempsensor0..4 nodes of the iPhone 6
device tree. The driver is adapted from Berkay Kösebay's out-of-tree
A9 (S8003) driver for the same block. The A8X (t7001) has the same
block; a compatible for it can follow once it is tested there.

Testing, on an iPhone 6 (N61), with this driver byte-identical on a
7.3-rc1 based kernel (the iPhone 6 port this work comes from), whose
t7000.dtsi has the same sensor node and whose n61 zones use the same
sensors and trips (plus a GPU cooling map for a GPU driver that is not
upstream); the v7.4-rc5 tree itself was not booted:
 - the used sensors (IDs 0, 1, 4) accumulate about 400 samples a
   second; the unused TCC0 / TCC1 are left untouched; unbinding the
   driver stops the used ones again;
 - 37 / 38 / 40 C (SOC0 / SOC1 / CPU complex) idle after boot;
 - two busy cores take the CPU complex sensor past 70 C within 10 s;
   the zone steps the CPUs to 1128 MHz and holds 67-74 C, while the
   power manager sensors stay at 55-61 C.
On v7.4-rc5: W=1 / W=12 builds (arm64, and x86_64 with COMPILE_TEST),
checkpatch --strict, dt_binding_check and CHECK_DTBS for every t7000
board are clean.

Tool use (Documentation/process/generated-content.rst): the series was
written with an LLM coding assistant over a longer working session. It
drafted the driver (adapting the A9 driver to the A8 offsets and the
iOS register sequence), the binding, the device tree nodes and the
changelogs, and ran the on-device register checks, thermal tests and
build and schema checks under my direction; a separate LLM review pass
found issues that were fixed before posting. I have reviewed the
series and can answer for it.

Jeroen Trappers (3):
  dt-bindings: thermal: Add Apple T7000 die temperature sensors
  thermal/drivers/apple: Add T7000 (A8) on-die temperature sensor driver
  arm64: dts: apple: t7000: Add die temperature sensors and thermal
    zones

 .../bindings/thermal/apple,t7000-thermal.yaml |  65 +++++
 MAINTAINERS                                   |   8 +
 arch/arm64/boot/dts/apple/t7000.dtsi          | 119 +++++++++
 drivers/thermal/Kconfig                       |  13 +
 drivers/thermal/Makefile                      |   1 +
 drivers/thermal/apple_t7000_thermal.c         | 239 ++++++++++++++++++
 6 files changed, 445 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
 create mode 100644 drivers/thermal/apple_t7000_thermal.c


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.3

