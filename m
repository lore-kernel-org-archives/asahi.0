Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678154;
	b=vboMJ0OU374ilOb+GskuvF9LIp3ba/7GjEJMQUU1pmx+pWYRSR9EHFhx6Xy+dZ7gZybC
	 psdZ592j7CVpqRzFXsDbj0kkE84gAGbKwOTzI9BabESrrF7aRbcf1gsmQXVfSeZEQy9Xw
	 9q6whUZCGczJKi1SExh43VR5b3rPlq94wALyU1aG/KEIvHxjnKJa7/x1Qewmz7AKoZWMF
	 NXP3UW7Ul599kT84uUl8/xc3XPaJWCQ3npKTJ0u8tobDn904QS+LtCCOWpSenI+j5gIzR
	 3LhYKcbw1k6q5kx57B2aP0ZrKxek4pDigY7nWvD4c/2Rgqpj2oikY6f2DLW0HNAcIrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iJP2GyK/N7Bew0heU+/T/3CHMX0JVzw12H/Plj953yE=;
	b=nW0UtSUluo48eT7VjohUnN5xz+iWsWltVBj7PCLAQrl6UAxbpT9sdCSCH2Nyyt09iRVp
	 Jq0z+K7jLMke7QKxyBSYINMxfSqZJCASeCvgEgEMzmD+W5zgAshT6EA9RVYRuCkavOi7S
	 eJJ7n9FfUCfeLzlNZ3f5jDrBhJ3cvw64HzpRJuRKz7m9Xz1KRSS8EAoyAUW1Pz+C/ZiAR
	 ZVHkkGB4KYsEawz2rRoC7XbmgOb3tvXUwur8WxFEd8aSsPQ1gcq3iqqRpvHOBO1SSwuDX
	 tftKg75VftkY5PoSWvUm22rgJsfqU5UNc3vGbu406ild7+yVqSfTkNQeO5wgh1Sg5Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZmIfbyc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55108606A336;
	Mon,  7 Dec 2026 21:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZmIfbyc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA6C81F0093B;
	Mon,  7 Dec 2026 21:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678154;
	bh=iJP2GyK/N7Bew0heU+/T/3CHMX0JVzw12H/Plj953yE=;
	h=From:To:Cc:Subject:Date;
	b=eZmIfbycd3uxFO3QP6nP9OzrWhRDM0R+2d+RqzJIVAfcDFep3UNHQe7TLgNGzF0oS
	 kzY5XcPa0hjxAhIpKA4kDX1YO97ikDqMJtS3ocEEHO5tqA9QrELINr+u2HXahnsar8
	 rge0EHV2E44K1ICWHGXKvFbv+HDYXbpX3Dmz+hSatn6ze/0To1zO0vjKXZbbz9C88N
	 NS4YlzPM7UcyETkcEW/51Di5OzpYTE48AyQBzPmW51KuhADXxpbdgAmvMnRBfrAc3q
	 +fF18YqJRMGNC327ksAv6xhwZcyva+4MRHZHTK99b6PFSIIgIUygsB/agF+lU0lUM+
	 AHKFpnarn6hZA==
From: Sven Peter <sven@kernel.org>
To: soc@lists.linux.dev
Cc: asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Sven Peter <sven@kernel.org>
Subject: [GIT PULL] Apple SoC driver changes for v7.5
Date: Mon,  7 Dec 2026 22:15:36 +0100
Message-ID: <20261207211537.42352-1-sven@kernel.org>
X-Mailer: git-send-email 2.55.0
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/sven/linux.git tags/apple-soc-drivers-7.5

for you to fetch changes up to 6a2cf965b53f24f37cc94c948eb6bcea1aa3461f:

  soc: apple: rtkit: Add tracekit endpoint (2026-11-13 18:08:35 +0100)

----------------------------------------------------------------
Apple SoC driver updates for 7.5

- SARTv4 DMA address filter support for M5 SoCs
- Fixed swapped address and size shifts in the SART driver (which had
  not impact because they are the same for all currently supported
  variants).
- Start the tracekit system endpoint for RTKit-based firmware running on
  co-processors which is required for e.g. MTP (touchpad/keyboard) or
  AOP (always on processor, used for e.g. the microphone)

Signed-off-by: Sven Peter <sven@kernel.org>

----------------------------------------------------------------
Sasha Finkelstein (1):
      soc: apple: rtkit: Add tracekit endpoint

Sven Peter (1):
      soc: apple: Fix swapped paddr and size shift

Yureka Lilian (2):
      dt-bindings: iommu: apple,sart: Add apple,t6050-sart compatible
      soc: apple: sart: Add SART4 support

 .../devicetree/bindings/iommu/apple,sart.yaml      |  1 +
 drivers/soc/apple/rtkit.c                          |  2 +
 drivers/soc/apple/sart.c                           | 49 +++++++++++++++++++++-
 3 files changed, 50 insertions(+), 2 deletions(-)
