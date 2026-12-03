Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302064;
	b=sgfCkilaFO5enFXQ1+5A9nTE9mYat7G2P14dvSEeR+3VI7mZQcpdkWppirbjGh4fRAex
	 Ug/lxtS2Sl31WpT/EiHF5ZHUjKYZ4uaPUMvIeAXuQ7oQYxo/rxej3b5+V283cARqDAqOP
	 Yb5iIka+fsFJh3rsUn8l5Ma+Y4IwlEprnBuU4v7FLVqAzKNfv+ompB6A8ZRFgJcY/7qAi
	 Nr1chXIu1fYc7lVEIztrSPCUVCL7oP2s97sDWvCoNm8NQ+4fZaUt8jllVInqy/sQJ35FH
	 6WO2PqKLrQFhdeGUqhhYZFFA4yhgL1SSTwIS9K2Hef5frMKi/0cJOTz4vL/ADeGIUnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=js2z4ZYpODRpIRv3LwT6OYxBdphkEZMHOBzyyHho9G0=;
	b=WmIgLBHcvXjwQx7nCDvbmdEJhKTPksAEuQlDvs0twQXp4ozAeDE8lyIVQuK9x6nSe5FW
	 YOPFz4WzPpX99+y2GmisoYWZGI7o2klLYXnV3ZuhlnmS5j0ilvrcLpDnl2cSfdHq2Gi7U
	 cZxqjlQkxkOImFfq845SOlAFP2pbqV6sBnfZTif64ehAy1RvPCiqzTYA9RXu7Ho3Q8QVG
	 80Sq5fgP+pVgzXjAPqsyR13c9OIS4awBgC8E1c2bE3yCC5iqZk6+VgTp7yYeVnbnmapbi
	 PDyUolBZghfjTNtybWQr/kKVG0Y5UcTL5aCrXRi+bfC/88m4d3ONua4An9nBHh+uqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l04EaY6y;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BF1606A6BC
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 12:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BF1606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l04EaY6y
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so9170872f8f.1
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 04:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302063; x=1796906863; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=js2z4ZYpODRpIRv3LwT6OYxBdphkEZMHOBzyyHho9G0=;
        b=l04EaY6yQDktcKkenNT9JwCz8PiKiTTeuYgU/w/P2jjEFCB96Gstne5blUS573sAxO
         +itQSSzOc7hpASHXgH/eDt7dDlz+8PoDaU0NPlE3/JJ6wJATxF7ZmcuzDZVEkLfOBg3S
         9hrndRU9Az0YL/Zk8Yr/MThC+Zh9RQ4Ze5zOy7tjcEyOVmjGTtu39medUqGnGd5u5yOH
         epvPeCAMz7vSSz1eG6desQFTQrchWNw3syke2noys9mb+KhB0cnz5g62aIU+9k9IaSTg
         /mPCFULmrGUtGIUH59q+IHav5z71IaNlAyuBXvyfRd4LREqpqcj2LvjuqDkt2+RzyIIV
         KGTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302063; x=1796906863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=js2z4ZYpODRpIRv3LwT6OYxBdphkEZMHOBzyyHho9G0=;
        b=Amc57T5E2eREBY9S3rxRmhYkdTHRN/T0/IgV8yyTWsKvW0W3pmNj4iRqKL0o8HbTjl
         cqmYvgebkmhDpbXRm/R+1NJcz91LgxOKor8Ku9ssiE4fGUJ7La6S4lO5wMkqutsWzQjk
         MLTlrwFCslBVqVtCaDriauvw7wV4MQOAzzS3yN1hmRLoHhBSOn/JjWZX4N1ZUIjno0Ij
         aAyEt+7HYSJ4AT+iGUJdcxFTUtjVGHt5RcCO6jTlYzcJKlkoJu29U9XoxzJPRavAIu7U
         OU1+PdCdSKkGcI47dXlBxjmCauYIuO4w76OCQAMHI8XBtQDsZ5/dWMrBOyeybxo74e5l
         ePlA==
X-Forwarded-Encrypted: i=1; AL+hErHiwmIkPiRBk4mXfTBkP/znC5IDJ0fS9IxIq/2Lr2R7cmWwOXxJh/d3LUKEFM7kfvweaq6ezw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9fXxoRRKBBjXolJ/1k04S03jXr9xDo3WDGYcqhRcvxLxGWksXz
	Lwpg2WlUIlNmYW+0K6CSRtga84Z55lgAdvri/3v0QG552ohiTYy8Tp+q
X-Gm-Gg: AZFdTZdqx00WOc0SCRsSgEYGHSkINAQwd9FftMRF0hgNUsaGhlt9VfrbIUXH+g911st
	rjtbl9PaxEIJhfq/OZUQsqJNs9diuQLL7IFqbV9GA9g9hAlBSoDJ242PNWqEoO68Nmqt4r8sWMG
	NY2pAxm6pNwkNYCDzU9VAuhl4uZE3XE5ZTkEILcb1+4xd75fBraYJuggvmAI9jmmRKH8BZYyJOi
	21fwq/ByL2XQd3eJ+wXB8ZEZ3aPHAoAYHhtA2e39lAaHbGLuK93ZsM+DV8Ushpn+cqebcZG+mfZ
	yXjlRIs2GDnM0CWUl+x/tfJY6dLbzwqPU7yvL27P6DGTUFijx8711bvuUElTKCGSdrSbw9oFlRF
	EDUE3sN3OnPcL263RXVIMS/nFhqUkVRAZE7057L+ICKrUvtDBTjRwyotW5L7O9WWoS7EkgZrgTN
	EeLF2wJQ6TFFksxAYo6sSrQWS42vzOqwYmFjf6RG0B2POjo90udW98ZQZPoBdIDB5O+kWOSMNkV
	sIahywE3P9JULtzj67EJIRrtfTETgs4FZpqNUdDrCWjvdyrmdBw362FF7/yd3Q9rpHMkaSI9IQl
	QNCzn8DgH0+dz9O/hOYowV8lBWJbEEYLEa4=
X-Received: by 2002:a05:6000:2512:b0:4b7:75cf:37fc with SMTP id ffacd0b85a97d-4b775cf386amr57090774f8f.52.1796302062920;
        Thu, 03 Dec 2026 04:47:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:42 -0800 (PST)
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
Subject: [PATCH 7/7] ASoC: nau8810: add MCLK support
Date: Thu,  3 Dec 2026 13:47:33 +0100
Message-ID: <20261203124733.2101884-8-mehmet.fide@gmail.com>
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

The codec needs an internal clock of 256 * fs, which the prescalers can
only divide from MCLK. From 25 MHz, 48 kHz and 44.1 kHz both play at
48.8 kHz.

Handle MCLK in the driver as nau8822 does: when the system clock asked
for with mclk-fs differs from MCLK, make it with the PLL. MCLK is
enabled while the codec is out of standby.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 38 +++++++++++++++++++++++++++++++++++++-
 sound/soc/codecs/nau8810.h |  1 +
 2 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index a27fa63a2887..311dfa8eea74 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -13,6 +13,7 @@
 #include <linux/moduleparam.h>
 #include <linux/kernel.h>
 #include <linux/init.h>
+#include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/pm.h>
 #include <linux/i2c.h>
@@ -608,11 +609,26 @@ static int nau8810_set_sysclk(struct snd_soc_dai *dai,
 {
 	struct snd_soc_component *component = dai->component;
 	struct nau8810 *nau8810 = snd_soc_component_get_drvdata(component);
+	unsigned long mclk_freq;
 
 	nau8810->clk_id = clk_id;
 	nau8810->sysclk = freq;
+
+	if (nau8810->mclk) {
+		mclk_freq = clk_get_rate(nau8810->mclk);
+		if (mclk_freq != freq) {
+			int ret = nau8810_set_pll(dai, NAU8810_SCLK_MCLK,
+				NAU8810_SCLK_MCLK, mclk_freq, freq);
+			if (ret) {
+				dev_err(component->dev, "Failed to set PLL\n");
+				return ret;
+			}
+			nau8810->clk_id = NAU8810_SCLK_PLL;
+		}
+	}
+
 	dev_dbg(nau8810->dev, "master sysclk %dHz, source %s\n",
-		freq, clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
+		freq, nau8810->clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
 
 	return 0;
 }
@@ -803,11 +819,26 @@ static int nau8810_set_bias_level(struct snd_soc_component *component,
 		break;
 
 	case SND_SOC_BIAS_PREPARE:
+		if (nau8810->mclk &&
+		    snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_ON) {
+			int ret = clk_prepare_enable(nau8810->mclk);
+
+			if (ret) {
+				dev_err(nau8810->dev,
+					"Failed to enable MCLK: %d\n", ret);
+				return ret;
+			}
+		}
+
 		regmap_update_bits(map, NAU8810_REG_POWER1,
 			NAU8810_REFIMP_MASK, NAU8810_REFIMP_80K);
 		break;
 
 	case SND_SOC_BIAS_STANDBY:
+		if (nau8810->mclk &&
+		    snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_OFF)
+			clk_disable_unprepare(nau8810->mclk);
+
 		regmap_update_bits(map, NAU8810_REG_POWER1,
 			NAU8810_IOBUF_EN | NAU8810_ABIAS_EN,
 			NAU8810_IOBUF_EN | NAU8810_ABIAS_EN);
@@ -922,6 +953,11 @@ static int nau8810_i2c_probe(struct i2c_client *i2c)
 		return PTR_ERR(nau8810->regmap);
 	nau8810->dev = dev;
 
+	nau8810->mclk = devm_clk_get_optional(dev, "mclk");
+	if (IS_ERR(nau8810->mclk))
+		return dev_err_probe(dev, PTR_ERR(nau8810->mclk),
+				     "Error getting MCLK\n");
+
 	regmap_write(nau8810->regmap, NAU8810_REG_RESET, 0x00);
 
 	return devm_snd_soc_register_component(dev,
diff --git a/sound/soc/codecs/nau8810.h b/sound/soc/codecs/nau8810.h
index 33cf0d599c17..c0f81402f293 100644
--- a/sound/soc/codecs/nau8810.h
+++ b/sound/soc/codecs/nau8810.h
@@ -280,6 +280,7 @@ struct nau8810_pll {
 struct nau8810 {
 	struct device *dev;
 	struct regmap *regmap;
+	struct clk *mclk;
 	struct nau8810_pll pll;
 	int sysclk;
 	int clk_id;
-- 
2.56.0

