Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370213;
	b=GyzY6SqWeZyGTFuCcI+XFLX61swqf2oFbz90dN1uPd6y6FeZ6F5dJNsAzUCMtCIrD9zb
	 RT5yVhkzvEOU2v5sVHnP1i2sXOJ1fA7rsQK2iRHK/scWhR9SfAcLFWcGHLlouS7mGuyew
	 xToUo4qZiEkJHOnBOqfeI89DMn6C2TgO54mTKqPgeIxEV6qvQ+JEA+4BR78zSfqxn2DWp
	 LOcPmyXaL7zNShSYPrckBP7UO83B5APnC+jjLh3pNpknJKWcjzvdCFDaOCgG9RKnLUzI/
	 6FtFjZ0+suXXaShlUcko9nICO5DraW1whlNHGHc16219u0ESc8uiCUfeETpegef1HzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2LyOnJtTRyZrW1XA+WsGzz98ClmnRlzQRPMbLLkNDmM=;
	b=2iokalBTgZABR8tIH/koeNtQaiTUALzLHTPOlxbKccR9PJbnU3J6mCgpXyS+3ypXX5g9
	 hElEhZYDwzxGzvr55eb2wxtoX03ab3LTpTN65hptmK7bp4kszUpy2Ii5ZkrSilm+xUiH9
	 PyIbinGWfCEaJaxtdqc3zGde9VorJXcj1/rYyyGYMzUn0+CI8wUUtOVraPubEElpus9mF
	 W0L9cq2awV6wI44smZH0Usw6Z0i23AwYY/w75EYBTuFDv1qfjBwlBw1mCt2kNoiMC3Lx6
	 zxD/R+10wZtHbem6nKZLAp9QCaUCa6OoN9vMSzTJuWIIuI0eF4WflRdXbXHtWAQPZjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3hPfm95;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CF9606A684
	for <asahi@lists.linux.dev>; Fri,  4 Dec 2026 07:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CF9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3hPfm95
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so5714995e9.2
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 23:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370211; x=1796975011; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2LyOnJtTRyZrW1XA+WsGzz98ClmnRlzQRPMbLLkNDmM=;
        b=y3hPfm95J7RBqUy3FHxh/FzcQsLkU8EAnO9PQr1TdGOOphTo+gUL4YsKZUe975C7FT
         E3QvofIpC2bt8UYryUYbJ1jhitANYkhKHkNFBUoyH2YxVW/ZguWNUXDqhCVu+Als/WtY
         BwTOlSAL6H7AuIZ16qinZMCV7Fgb0T3+BM3b6gWVutGwGq2ZzEuk9NUoEC589t7S/g39
         pgRFF/yxEpa8UpN0Ah/S5jGq9wjCnCaXXWhtCjIOnCfpGT19+oSw6yFz5cU1bIStDKKZ
         SJrRKwgS/bD6C+OTvPomBCEbyKifCmeEGDveYi1/XMJkj4Qoz50IFmMPs7zndIhVKAo1
         eJmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370211; x=1796975011;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2LyOnJtTRyZrW1XA+WsGzz98ClmnRlzQRPMbLLkNDmM=;
        b=Lyutk86Rd2p5HzSG7zi+wRRZp6gD48hd7oS0/V4rmr6Lx3hTXAiRrFxhWUwwE8jAxd
         UqXpARO5anLL1h3/QCphWUieQBoh3/Z9L0DvRuzNSrtZ1ky72c5GU8qFGZe1Jtd1XKpB
         lkdrSXOCqJpbSfjW9SiHZJqeaOyOE1a/dulttOcCyeZFb5hOaDn3CJ0EW8lnw3XAiAb6
         YKjUJYDcrMD1pTstmJNSQlLOB0/ZTrRKp0KH/hgkkGFBqBV4EqY+d0YWXcpWx15Xf1C0
         wIZFCq5Tky299/pW/e1PfMcYh6VhL82bZ/8Ue2PBxiZpznumUNuTHCsdwo3/tG/DZ4+f
         JbLQ==
X-Forwarded-Encrypted: i=1; AL+hErE7qRW9PkvcYIRNyZLniFuHUc+sr6K+Kkgs3g8EuGLKcWX4Rjf2rNaqDMK/Sd8ErQfoCmFKwg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/oKgz7lbMZq/mchywCaeyoTIJGLhr5RwGb8VSF/eIvcQJDkCHj
	MsN6kUZk0NL7OsoCkHKkK+baYrSrayeL1epuCaXCy4IpsShtZTxcx2X6
X-Gm-Gg: AZFdTZfSkf1aFoUyt12HIqMsrTXXdQVU798YdJXCblQpKt77jxke7lZC5J7FD66/g9h
	ICbmnbeWpAc2PS3n3jaMf3W7a453U4fC1kCsfnDrFFHRxlH0yxhLuGEI2qQYGsnbbaJIHI8UtZi
	fkaMnVdxznHwhheyRcagM2SxjOlTWjSQtwE/3Lt8zw2YaSw/16mXQzCPXcGM/kNFlmQPI0ze4gH
	3o+hzpNjb5v/tApHyth4N5nt/gJA/KvPGZ4yay+XxXoKFDcpDzgZtlERsIrTogbhGeTktJrG10P
	5D68pOBhOQEECLPC4GxtdP9/bbjOix8/P5LpZQ0Pj2N3X7Xrm4q0naPtzNEvoMHecR7FBZpwpVH
	HPBnJuc+xJ2wymk/fWdHhIa9pUYGsvUZt73MdeVu3T2dtMeErpnn9KPy23qnsfQW7yZJYKyZSZK
	+gLXBTHznIb9QlHv4VdC/SADlFreegIkF4Q9qWxG1XnNX2LKQ1QLOBP1suoDOASlqYZqDJoG9n/
	ncMXQKt1sXUlyaOk/mVTHeggE8u9RdhjsAASiwVM/MIG2JW4U8wtlom6IEqPefdkyM1FprVBorW
	o/z7nf30BHZbbz7xOLX1jUtYSFde/EbQfOL6ytUEU+l0DlpSfH/TddPfdqp430sbcMvOzFWtddP
	lw2BlWVGBMQ4rBsZrx0w0s3yV5JiSLyfEqnERH6CD8IOL
X-Received: by 2002:a05:600c:8b33:b0:49f:e8bf:8f9b with SMTP id 5b1f17b1804b1-4bbeb6ec9c5mr17768435e9.4.1796370211022;
        Thu, 03 Dec 2026 23:43:31 -0800 (PST)
Received: from thinkpad16.ts.appmire.be ([94.110.48.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm129692405e9.1.2026.12.03.23.43.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:43:30 -0800 (PST)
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
Subject: [PATCH v2 0/3] Apple T7000 (A8) die temperature sensors and thermal zones
Date: Fri,  4 Dec 2026 08:43:25 +0100
Message-ID: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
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

The Apple A8 has no thermal zones in Linux today. Unlike Apple Silicon
Macs, it has no SMC doing thermal management in firmware; on iOS the
kernel reads the die sensors itself. With nothing reading them, the
only protection is the hardware failsafe (SoCHOT) at 120 C.

This series adds a binding and a driver for the A8's five die
temperature sensors, in two blocks: two sensors in the power manager
(PMGR) and three in the CPU complex (TCC). It also adds thermal zones
in t7000.dtsi on three of the sensors. The zones throttle the CPUs
from 70 C, with 90 C hot and 100 C critical.

The register interface is the one iOS drives (AppleT700XTempSensor):
 - only 32-bit accesses;
 - a freeze / read / restart of each sensor's accumulator;
 - no writes to calibration, alarm or SoCHOT registers;
 - the per-sensor offsets from the tempsensor0..4 nodes of the iPhone 6
   device tree.
The driver is adapted from Berkay Kösebay's out-of-tree A9 (S8003)
driver for the same block.

Changes in v2 (all from the Sashiko review of v1):
 - Binding: each block is its own node, with its own compatible
   (apple,t7000-pmgr-thermal and apple,t7000-tcc-thermal) and the
   sensor index within the block as the cell. This replaces one node
   with two reg pages, where the TCC page was optional.
 - Driver: an accumulation interval is never cut shorter than 100 ms,
   so fast polling cannot starve the accumulator. In v1, a read that
   found no sample still restarted the interval.
 - Driver: a sensor without a valid sample for 5 s reads -EIO, and one
   disabled since probe reads -ENODEV without being restarted. v1 kept
   returning the last sample forever.
 - Driver: a sensor is only started once a zone using it is
   registered. Sensors no zone uses are not written at all; v1 started
   and then stopped them.
 - DTS: both CPUs are in the cooling maps.
 - DTS: the commit message explains why TCC sensors 0 and 1 get no zone
   yet.

Testing on v2, on an iPhone 6 (N61): the driver is byte-identical on a
7.3-rc1 based kernel, the iPhone 6 port this work comes from. That
kernel's n61 device tree has the same two sensor nodes and zones, plus
a GPU cooling map for a GPU driver that is not upstream. The v7.4-rc5
tree itself was not booted.
 - Both nodes bind after a cold boot. The zones read 31.5 / 29.0 /
   29.8 C idle (CPU complex / SOC0 / SOC1).
 - 2000 back-to-back reads of the CPU zone return no errors.
 - The unused TCC sensors 0 and 1 keep the CTL0 value the boot chain
   left. The three used sensors accumulate while bound, stop on unbind,
   and start again on rebind.
 - Two busy cores take the CPU complex sensor from 33 to 62 C in 5 s.
   It is back at 34 C seconds after the load stops.
The 70 C throttling step was tested on v1, with the same zones and
trips: the CPUs stepped to 1128 MHz and held 67-74 C. It was not
repeated on v2.

On v7.4-rc5, all of these are clean:
 - a W=1 arm64 build;
 - checkpatch --strict;
 - dt_binding_check;
 - CHECK_DTBS for every t7000 board.

v1: https://lore.kernel.org/r/20261203155600.3911447-1-jeroen.trappers@gmail.com

Tool use (Documentation/process/generated-content.rst): the series was
written with an LLM coding assistant over a longer working session. The
assistant drafted:
 - the driver, adapting the A9 driver to the A8 offsets and the iOS
   register sequence;
 - the binding;
 - the device tree nodes;
 - the changelogs.
Under my direction, it also ran the on-device tests and the build and
schema checks, and made the v2 changes. A separate LLM review pass, with
the review prompts Sashiko uses, found an issue that was fixed before
posting. I have reviewed the series and can answer for it.

Jeroen Trappers (3):
  dt-bindings: thermal: Add Apple T7000 die temperature sensors
  thermal/drivers/apple: Add T7000 (A8) on-die temperature sensor driver
  arm64: dts: apple: t7000: Add die temperature sensors and thermal
    zones

 .../bindings/thermal/apple,t7000-thermal.yaml |  57 ++++
 MAINTAINERS                                   |   8 +
 arch/arm64/boot/dts/apple/t7000.dtsi          | 130 ++++++++
 drivers/thermal/Kconfig                       |  13 +
 drivers/thermal/Makefile                      |   1 +
 drivers/thermal/apple_t7000_thermal.c         | 295 ++++++++++++++++++
 6 files changed, 504 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
 create mode 100644 drivers/thermal/apple_t7000_thermal.c


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
--
2.47.3

