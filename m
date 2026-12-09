Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907117;
	b=QjsAApq3LWlJLsgCq0C51Qc+woYBJoxVLcqlG6XlodXq+YjYEwd+3SoLbokuFr2R835W
	 m7QaYnHs7L2t8O3s5z5Sw1gR4Zf0X1qDFc8speu4zPt//rEJZZMvxFBVasQ/WD/Us1yK4
	 TJuyPS0jqAF4lWL6QR+ZC1vmFoDmQS0hA7Wwjqzgh0kMsKCHqMSKsmqBaAL2kTV/yOX1G
	 MBJ4b3a8CUtiaxpgOGh+WW33z9Uqq6mYa0+WksM6JKgjqlAWGi0tFzSw6I/IXxdFqUz8Q
	 Hjc6yofTWaXc/kx695tmfWcBvM2Y8qcaMKfjh2ScWIksQ+bzLxNlP81eowMNH6nxo6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907117;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9mWstDsklxRUFoFvlziTVKfqZFbKOpV+tQpDp45RYTc=;
	b=eV+XH41PPuv3/SQXYLDhr6hFzbrJs32tGlCC5yV4FHWt/iI2UfHGN8j7CO+5CWrEaele
	 dfO0p669NE+n+bBETjw3WRs+gwIWrQSP9D7myJz1dcGXFzWt3gHqbD4iKAbbK1NVvoxyd
	 EHgMO9jMNPhjYXZMDeo94IQ6OxfGn65hSwU1sGMda5Htf0odbEPMqLqSD2bm8X6smTnvX
	 nKUsi1BCjJWs9gy/FAp1XXp1stVB1zAuPSg3EImmCBq+3dl/25jq+AS/ZAi2o4dipjgTt
	 pIgag+qAb/25XUZrL0ddznmBSxGnpb3bzYQo25rQozJw3uj0+3AI7Ao7QrwL/jDRcaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUA4SfRy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53A9606A31D;
	Thu, 10 Dec 2026 12:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUA4SfRy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8A71F00936;
	Thu, 10 Dec 2026 12:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907116;
	bh=9mWstDsklxRUFoFvlziTVKfqZFbKOpV+tQpDp45RYTc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FUA4SfRyuEK8RgRf/a/8iSD1jfGKSdpIQsqkaG+otVxCgIZ2KGw13eQeGEPf2J8QD
	 HIaVZFU3HgZZY01nCy+Bb9rZWletJnFdOagFHGddrige/qyW8oadUWEaP6YWhKg1T+
	 a2wg6E61l5gfX8d3CfGXOK834VDCWWW5X1Lcf81S5GubZFgq6iQOUYCF7zctt4FbJY
	 WqcZM4d6LGYwDGIWoFZiUduhZQCOPWQUP8/1eO6a7Lei93A3a4UlypNNM4xQTJbLjv
	 yrJXrns5L+4+aUntMKBlTLfdfP4a8mroG2OIWFEJwTu24nYAKnDBugZkPUWV71LqaZ
	 FI2sBcqdcIxbA==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Mehmet Fide <mehmet.fide@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, David Lin <CTLIN0@nuvoton.com>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 patches@opensource.cirrus.com, asahi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, mehmet.fide@screeningeagle.com
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
Subject: Re: [PATCH 0/7] ASoC: nau8810: add MCLK support
Message-Id: <179685795975.65207.16241233831612629975.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:12:39 +0000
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2037; i=broonie@kernel.org;
 h=from:subject:message-id; bh=9Y+/jxxAsiVT830cnp/hoAzEMx2swbU4Vw+DeX7W6+g=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlFqSbMJgIbwmLPeDVo6ntuS69J7F0yTzG01JLv64/+
 dLpkvmvjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExE4yfD/7wprmdXK3TJZv11
 0vNK3BUYp2ZonSy6z/B95DyN9jsv6xgZtkv+jJxhJHyue1bA4og5+Vzrj2zdIHbTxajaac5Jtf8
 RLAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 03 Dec 2026 13:47:26 +0100, Mehmet Fide wrote:
> ASoC: nau8810: add MCLK support
> 
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> The NAU8810 needs an internal master clock of 256 * fs, which the driver
> can only divide from MCLK. With 25 MHz from the AM62 AUDIO_EXT_REFCLK1,
> 48 kHz and 44.1 kHz both play at 48.8 kHz.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/7] ASoC: dt-bindings: nau8810: Add MCLK clock
      https://git.kernel.org/broonie/sound/c/39fc148050c7
[2/7] ASoC: nau8810: move nau8810_set_sysclk()
      https://git.kernel.org/broonie/sound/c/76f1de02af57
[3/7] ASoC: nau8810: set NAU8810_REFIMP_80K only once
      https://git.kernel.org/broonie/sound/c/2e8f24a2cce8
[4/7] ASoC: nau8810: Lower debug print priority
      https://git.kernel.org/broonie/sound/c/0febc36bdb9f
[5/7] ASoC: nau8810: Do not configure the PLL if freq_out is zero
      https://git.kernel.org/broonie/sound/c/28f9d67a08a8
[6/7] ASoC: nau8810: Don't reconfigure PLL to the same values
      https://git.kernel.org/broonie/sound/c/2835f9b62e91
[7/7] ASoC: nau8810: add MCLK support
      https://git.kernel.org/broonie/sound/c/04618f0ed2b1

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

