Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287917;
	b=oJboO9xxCBJXDUK1XZkqBc10/P5NN9OOOfDi76brqFrCwqG11oLKxLfJEWrFkxdB1JQ7
	 ubUAZ2w0yav27ma09hFGvgm6GdEou946DGcNEqzQCiq6CEimznPU8Elclj58kjbnVCh4k
	 CpaonqrbI6NjiuvUdJOTvUYyA4ASOKIPpx+4um9uMnWac4sXEbK2w4V9xzeqOA+/pZolm
	 6T1/6OiJ/OyyA0+IqYHZogYEF/1O4Z2bkA5s77xP5oVnlsCP7ykvp8dpq1oJpujQfnVKl
	 dXPsZDdsaPB7daWl0Y0gVpyEZdTLlVthWvHYJtq4yu5eXZo8TW/fxbpV3DRuApOHE8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=V3YlNhhuf2Yco7e2pUD4j0ggYxqqI3uL3tBoX+88A5k=;
	b=Jp4HdYgpdNBhdxnkc7vot6bQiEU7AE2lZU72mDmf5/f6JTmdkut8HEg7P1zFXHxBCgem
	 JOtaOSfQA0gUzpdWJcjfCJG2gyTV7s5jJAl83xIDXFIhQWiTeQovO08SnnlqLLp9+h6x3
	 GsTPM52vJxzOkNzybXvTEkb7YpJF/wr3tUcuoXhCPUvd2qnvz5M/4Q6py2sRPx1KYx+wL
	 92kTPaQ6CW5iAKix1LsM9+oYRqqD60BKKuSSch2X9FjMzzu5gm6EHC3Bbd2waBzO0gpC5
	 Z6VFJNGtxRbMnbDVjuv7wIwjVTZtD64iHrx89HFXJFyt5GRC23Y21RVVpSqcdnuK7Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ERq+MP9h;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0FBC606A68C
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 08:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0FBC606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ERq+MP9h
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so132604715e9.3
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 00:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287915; x=1796892715; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V3YlNhhuf2Yco7e2pUD4j0ggYxqqI3uL3tBoX+88A5k=;
        b=ERq+MP9hggXRpnaVMQWaQg5U0shPv1lkLbWPZ6TtOhEKyVtkfr1GzIjiO5v2PBy2dT
         ENB+E2R+ZRpzy/4FTOeAUumjdbXc7qAEktapIeyyW8v2IXsp+QZLUV9QZUl4FJMtsPeO
         Evz52ECMRGWgtjwHXH41Lx5RDYSPYiHsrZvtU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287915; x=1796892715;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3YlNhhuf2Yco7e2pUD4j0ggYxqqI3uL3tBoX+88A5k=;
        b=zLQgNrw2Msv+lIYZjASC8/cEa52tL/Veo/n4L7Pf9ZJGZ+8XYr7HUDPIMqVVUI3p9a
         FxTXAhk7a/5FvqfE2DUoJVZ+aOK7PAXbh/wpuw+PLGXxD3WEBd5bBhHEnZJsH/q81FdD
         +tW5pcAvOBx7cf1JyCwefrnLz3C74rqwaQy5LQ7nPTXb93Pr0ZKZ+DjCj9217v9CBI5a
         ghcaOschBnTkf7rCqxGEGCPmCREALc4nAiClZ1eCObzdrFMvUBxtT/OwCIPDe0FB1V1p
         KA8VJ9EK0davxqmBzWqDcwSvQOA4XbcohERs6CB0ClfQxoBOHOdqOvjzgqi9JD7K1Xcz
         98NQ==
X-Gm-Message-State: APuU4Z8myRux7IA/9bEfs4NyTpMMlGkmZTERXb3+755Fyflm/ryvZ0IW
	CSrZ/b0aF/SKjVBuui7luj0zoyifiQzbKIrt5NTeKQ7opHji/cKM76NwbmzWLO5Xmbk=
X-Gm-Gg: AZFdTZfgNSKb1Y26iM2tdb6NzSZ876cir0tNDf3eRTHyDG3x42ksALwXQv6KIbNdPya
	9RuFKGs29taalkJKBxDVNuN5zTrSsBlHHmQ5e9ESF8SKVD8h5rQM6UTnHYIyGdzLmSXivZlzhKf
	YlLgAI2x8uQ8QVy3x5ffgxX5SJ/+yQDnuQIutTifXT4J560gX0LxmeI3aPaP+szVzlqbHJpShzi
	Yod36uWGftALQj5uwsUojGmDV57klG9Gc7ZglL37dRdn5uT4Vj97rtruegTzzn+7rEg4L4juJLj
	2BAj17GfO/k/VN3BMurQSaPJdoFBOjzHWSy0ukT1KeYrBPTUfp3OgP91dd/+UcQmYeIP6v7wdQQ
	+eX4z0PQ8hJS0dQ4jSyIPoP2TLb0XsUnAVC+s6ybRrDaK8MsBnfluMUqVq9JBLi4kHFQXpNZ4Pj
	4X6ELUrkKF0Nzu4tifivUGl+DX7hUfDrwtbdiPeKP6mf6aFWp62zYG7EjKrReoyfYOBZi6jXSR8
	5ygzHtb85GETI76j8h0JaC8a+TV4o9cfouKlPZFibxuOmewUcw0Ywrpxz/+cYxAPolE888MG5bC
	0NGrDsh2LOV57zmO7wuYzzC9rQS7qws7GYnsevm2v1iHGTBBrSlpOxFowfU0v31FecOCrH6jMFm
	Jl+eGs/DnoA==
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr868419535e9.34.1796287915412;
        Thu, 03 Dec 2026 00:51:55 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm62479815e9.5.2026.12.03.00.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:54 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:31 +0100
Subject: [PATCH v3 4/5] ASoC: pcm179x: Add compatible string for pcm1796
 and spi_ids entry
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
Message-Id: <20261203-work-v3-4-e8a96f1c44e8@amarulasolutions.com>
References: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
In-Reply-To: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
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
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

The PCM1796 is fully compatible with the PCM1792A.

Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 sound/soc/codecs/pcm179x-i2c.c | 1 +
 sound/soc/codecs/pcm179x-spi.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/sound/soc/codecs/pcm179x-i2c.c b/sound/soc/codecs/pcm179x-i2c.c
index 5337bcc7c62c..e81e20fadadf 100644
--- a/sound/soc/codecs/pcm179x-i2c.c
+++ b/sound/soc/codecs/pcm179x-i2c.c
@@ -32,6 +32,7 @@ static int pcm179x_i2c_probe(struct i2c_client *client)
 #ifdef CONFIG_OF
 static const struct of_device_id pcm179x_of_match[] = {
 	{ .compatible = "ti,pcm1792a", },
+	{ .compatible = "ti,pcm1796", },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm179x_of_match);
diff --git a/sound/soc/codecs/pcm179x-spi.c b/sound/soc/codecs/pcm179x-spi.c
index 192fee90c971..4b873f2986c7 100644
--- a/sound/soc/codecs/pcm179x-spi.c
+++ b/sound/soc/codecs/pcm179x-spi.c
@@ -31,12 +31,14 @@ static int pcm179x_spi_probe(struct spi_device *spi)
 
 static const struct of_device_id pcm179x_of_match[] __maybe_unused = {
 	{ .compatible = "ti,pcm1792a", },
+	{ .compatible = "ti,pcm1796" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm179x_of_match);
 
 static const struct spi_device_id pcm179x_spi_ids[] = {
 	{ "pcm1792a", 0 },
+	{ "pcm1796", 0 },
 	{ "pcm179x", 0 },
 	{ },
 };

-- 
2.56.1

