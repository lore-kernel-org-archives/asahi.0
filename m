Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646847;
	b=vbKlNi7Fgiueq8qkD6sNn/a9OP5v5g4qn4PONKZ2CbToQeeHgCeOC79/8F27mtfgb7HV
	 z5n80cUiSeHJs85qa9ds2gayhoW0DEP9d6GrXIhMz1rMHXRBxkUQjrr2uvjqnH2/v5w3D
	 YhMD437r2X5pzMLVnknezbi8d0zYlgC5jEsVv+SRewuXJCc82LRch6pbsLuj5ZCkc+3ep
	 D6VeYENEDFo8/cK52QpHMrGultzuqZJCI0KUFE8PHmvjTAuEMQriDXTtdpDtGeej5eR1G
	 1tJ6yrcd4wp3J1E4+RftB/bCoFuTt5ZBo/dERlSRjp84NY/m3YVDoOHDzPENjDNRohA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646847;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NiFSTdtZoz4v1eEwQ3RRgTU+6OhbkOvtKPM+gJ+rMFA=;
	b=qy6LrgCeoKIkOfje1rS+eeJocPkzMA/mNj+exMsnkTvai/COVqTuzsjOjC5+Z5Xldoky
	 iK1ZwdN9LyXBxRGaAjKx8xY0Axv9+vlvrWK1PsqRgSNVnZow6RCFZ3iBz6V6jNuiqckop
	 xwQWcPMBIDHSDA924JOpiVCDNJcOMlfy8lFsOu9XDLlBUMRPTKXeU292fWvpXa/bjh++t
	 W0p5GGLnnxnSDXFKNaxI7qS/+8Al9MKxvRgWXTiToYxTep73snYRMptRAtXhvXQdEloK3
	 F3VuUXokuvCZD9d9j1R1mWUFMCFSu1M8bWVWg9sQDIQGNFQvMk/FMe2a4h17yGTDyJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ggzQbr/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D071606A31D;
	Mon,  7 Dec 2026 12:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggzQbr/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E17D1F00A13;
	Mon,  7 Dec 2026 12:34:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646847;
	bh=NiFSTdtZoz4v1eEwQ3RRgTU+6OhbkOvtKPM+gJ+rMFA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ggzQbr/Uj+IGhwHWp4F1xYUtHSWO2E9ADXr8f7j+2y0BALVabM35vAh4eWylaUS88
	 J2QCd1hCC1WCbM31fnXEJ+fCHN17ZHz28n/v0ePSMJ8eHai5WUnmnZa0oXfY33sfwS
	 FQB7uNe/n+UufZHWfRLPr2B8s/Wia5zFBj9vr4o+C0J+CuU6V7Th3qOL3PZeBKKkxj
	 pLKcV2MdhD7kNO7u3c+tu0PGAu5rjBefG7eJcbv5qwfGWADLvbTZFnZslLwTyr3hmN
	 ru/urkqbclm5Cb1nVfReQOs8uF+xjqD7SJgPO/FaABdECjw324g+FdcRqOdMGi37OH
	 5z8yP74m8Ghog==
From: Mark Brown <broonie@kernel.org>
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
References: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
Subject: Re: [PATCH v3 0/5] ASoC: pcm179x: Add support for pcm1795 and
 pcm1796
Message-Id: <179640195376.164407.2770253175988689653.b4-ty@b4>
Date: Fri, 04 Dec 2026 16:32:33 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2129; i=broonie@kernel.org;
 h=from:subject:message-id; bh=C8QoXtY7lhep9D8rAzRxvSkdralfYveb1hdCW4SwjTE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFlu+c/iC/6HLxmadnda0uqfcuuFt5snnZchv2hf+C9
 53ZdMvNp6OUhUGMi0FWTJElLov7ZX3J6zV8Bxe2wcxhZQIZwsDFKQATkfnCyHC9qk907+IfYXOc
 /IMtAhzvmed3GoX1SXn3/2JZfj2P4TbD/4KLVwqn6rya/fDNvj3f7z29vCitfkPEkQnFrh9f2eU
 z7OcBAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 03 Dec 2026 09:51:27 +0100, Roman Smrž wrote:
> ASoC: pcm179x: Add support for pcm1795 and pcm1796
> 
> This adds support for the PCM1795 and the PCM1796 to the pcm179x driver.
> 
> The PCM1795 is register compatible with the PCM1792A, but it encodes two
> of the register 18 FMT[2:0] values differently, so the format encoding is
> described with a per-codec table instead of the width switches. Only the
> PCM1795 has real 32-bit formats; on the PCM1792A and the PCM1796 a 32-bit
> container keeps the 24-bit code, as it always has. Left-justified, which
> the driver accepted but never programmed, is added on the way.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/5] ASoC: dt-bindings: Add ti,pcm1795 and ti,pcm1796
      https://git.kernel.org/broonie/sound/c/342db5fbe596
[2/5] ASoC: pcm179x: Refactor regmap value lookup
      https://git.kernel.org/broonie/sound/c/c76bcbb68b08
[3/5] ASoC: pcm179x: Add left-justified formats for pcm1792a
      https://git.kernel.org/broonie/sound/c/4b326a883a48
[4/5] ASoC: pcm179x: Add compatible string for pcm1796 and spi_ids entry
      https://git.kernel.org/broonie/sound/c/74edcb114d93
[5/5] ASoC: pcm179x: Add support for pcm1975
      https://git.kernel.org/broonie/sound/c/d81921545ec7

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

