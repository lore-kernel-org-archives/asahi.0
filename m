Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302061;
	b=MtuzyB9A3ZyqW356f7Zvk1WYghCtojv6SLIPTyB/NAsq/VumNbr6kUJL9Da4ey/9SKo2
	 0GFHspIN2Ctw9XVUStDDNZKEnbUzL7X7VvetFl31GjOqh4GiUl0M5mY8C74SK5Rl03yiW
	 kzuUUKwtevcCDOle5A3seLusDhZOJy6cjj3siF7XB+lpFIdcBKh90PFaALFHmeZCc7GxI
	 ug+E4MQRKlg0bd/IgVYnao5Gb9lb7aTmZ9wZHfRjpcuBLS5O9LJMquk3IRfTCqEgdRWmP
	 pIwbuEW4BrJ02dM8LBJ0ucnLwU5wRrwPZxgb/jMshvj6c/hD3/apf26yBNyw8zEJzkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=55eFSkncGFA1NcuGD6JtVCubCE1q4ALGAUlQDT4wuck=;
	b=O6I3x3Dd1Rh1SMGsxMvYwOjXwu7XBH2WO3POKmWqCYZOGqMZzI9QIxHHC/wnAnZZHhto
	 Es8GfkptJFiqi8CtPRVbE1p9VOBAxj9vrOTqgpB7S7bpGRkaTsK2Ah0FV2GMqBUN4hsY9
	 xTE2L233+Q8Pev0BcP/Jz1W28KJSDrqk+wps7ulAkunvvQCeOqJ7TQyn8TeZiL1EzB6s8
	 QZy6xnXD5jQqzGk3ufW8vYHBo7FUXXQ3xadc1sA/tNSrY7oAwJ96VVRIHzrCuBEg6ynRh
	 3xxYJVf6YJUHHf+ZRw5ltEooZW794UXyEFweMj8RajMJKRY8Xae7FgQw6Q2dDfXOTZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjLvHmhW;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC1D606A682
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 12:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC1D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjLvHmhW
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492f0a1b685so10378636f8f.0
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 04:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302060; x=1796906860; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55eFSkncGFA1NcuGD6JtVCubCE1q4ALGAUlQDT4wuck=;
        b=jjLvHmhW8v8x5r1puINJbQINbN9wjxZcpyN0jUa5vDDrgiAMn0GkYYXZjlsq+dRtkh
         9W3zKLJQt3aYYCVBpd98jj1g4fAnh0ulO4mVzIadx1wPOI08asHqcjLMQnED2mpQsquL
         0I2LJHkMGRHi7Q16bo6eP+JI39UkPk8dkIT7Bo/L5eYcJJkGBREC+ytoV1VfpxfsSU37
         XUuvvthf3WFOTAJprqoxheFORmytUwoW2xSSi9GuiGfGSrL66s+jDrPpIZ/aOh2Mz8hz
         AKuvBK0NvZufxvEoGSw4huNlhspBnqsBUJ3s5TekN1xb8shEMQJpn0bcSR2UGpjRLmfY
         5MBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302060; x=1796906860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=55eFSkncGFA1NcuGD6JtVCubCE1q4ALGAUlQDT4wuck=;
        b=zNMp9tEKUp1SRCh39pllCushFCN/4x+Iuv5Ad1WDGVUGQyqkBy+NN3OKP0PFbteiKg
         HL8rl2Welhwl9zgD2axj5AKyflfUCmr4ip25gUava4yyXc4UPJl9qDqFCTFstSIrx7dH
         oICiCVgd6s1n1uKC/gl4IE3Gi0+mzNlkHlUOwukS5KBFh/qA//MMqLtTmBlq4Cdua40m
         +dsZaD3PCS6D0Y9WjFAG7l6K03ZJ8bhwkd3n7q0oHUsDHmI3ubeEMYCVJiytKqnkG78z
         ReW2AePVHIW+xQt9FuMloaJb8YVZb2de/1pf6Vnq1aE42LRj8spQtoVsAxlwwHxHoYpe
         8Gyg==
X-Forwarded-Encrypted: i=1; AL+hErHD/OMexI3J7NBcEL/zAlUoQIow6VwGeWeJ5eWnWXimVHHiCbzoCiqnbfkHaRC+k8jYTwwVPQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/VZDpMEUurdUaaoH7y7E2nB/EKrviuioGATCghWUDMXVTEkY1P
	DriAOxSkmshrCr7zaDEDZCPOuI7SjWMaEIwkWkVaO+R/A2F0SBoveSk4
X-Gm-Gg: AZFdTZfEZ+WumHTYad17IILtmukyJYFp/1BzWpHtZvU7HEb4Ak7fe4H5b8U9WHDLxTD
	llmqdxd2uiDx+Sh1C4jVfKD41q7SGWP2AAibqk+F/6Sr4D2Y6c4lytI3blChXD9NYv4we5zBQEw
	9s8BkAkYG+Aqy7S1hUZDZ2lrgUyDxqHuOE9wRjS0UDjPeMlTc+Rq9Yh64jMdRWOfmsma6O07za/
	rCEPuZy+2xDYn6dfLV1Ywh0Hn2L0R+2ENYghj+ImPYXwQuNp6JsO6zGWMHqgwPRAFMmuNDYLCpD
	LARoeG0HzzdE7XErG+Evyqj31nAA2SfZNQz3E53E/d6DSWKyqacfxOTiSVrqOukBI+uS/xYb5A4
	6MHLntRC4W0PA0jajpuuYesJtaYEB3zw8ipmwuv49VXxYsdOzGJp/9ayf1mkujBoPFPjlShggIQ
	BrBRzzybSiC7vCT03DluBc7fq+Egmjq/BaxpsUlzwPTEmyTfNx4E0pUscdPvIFTCLF3z6RN0U40
	8oHsexF0NVzmdacUMSQnIEyixDIoVuv4KfyHtdK3d0yv2fpTcFOnwLlU4GplNQJKdlqU1i6NXGY
	cNgRZf6FkHQGYrPsS69V3MFHs6CzbIof+iA=
X-Received: by 2002:a5d:5d85:0:b0:4aa:e105:381a with SMTP id ffacd0b85a97d-4abb58ec01dmr85959254f8f.51.1796302059812;
        Thu, 03 Dec 2026 04:47:39 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:39 -0800 (PST)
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
Subject: [PATCH 4/7] ASoC: nau8810: Lower debug print priority
Date: Thu,  3 Dec 2026 13:47:30 +0100
Message-ID: <20261203124733.2101884-5-mehmet.fide@gmail.com>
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

The PLL parameters are of no interest to the general user. The message
is for debugging, print it with dev_dbg().

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index de268eb68e53..b5b18994ebaa 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -567,7 +567,7 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 		dev_err(nau8810->dev, "Unsupported input clock %d\n", freq_in);
 		return ret;
 	}
-	dev_info(nau8810->dev, "pll_int=%x pll_frac=%x mclk_scaler=%x pre_factor=%x\n",
+	dev_dbg(nau8810->dev, "pll_int=%x pll_frac=%x mclk_scaler=%x pre_factor=%x\n",
 		pll_param->pll_int, pll_param->pll_frac, pll_param->mclk_scaler,
 		pll_param->pre_factor);
 
-- 
2.56.0

