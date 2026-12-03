Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302062;
	b=NEdcxM8LhTac/c3rRrDFoQtVKojKhvm9vHE4QeOeC0Y/J1E1h+/YJCnkv498iyT12y8k
	 idXonMbzFS3VOjYyTLv8w+wPRIW9HuCb6PrlIK7cjcXREYmPT6/AKFyCW9Vf8F7FgGn44
	 FA/Gx0vI0yu2x0Zxf/Eegfr9wFDvAkhZ8Gzc9bvpwvffBuCPTgG1zFDh0QgQDZAslebQx
	 9gUpg1waUV4c6Qa8mWL2/q91Zpr8zSwrBCtAK0C78aT6efRVXeJeqDKmE0nkgx8ORrJIS
	 zFaG6monYzc3s9czgJFV5EBI/zSAZe3Fd4kVFnDRTcOTlpfqEsj0kteIsWPzoufwHrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yFhMSDSowMyLpc51o8lQd299L/NvqPa/UPUKDP1ywHc=;
	b=czn3Uz9v6T81YLviGC/J4sLx75CUjYELW80lmfhhSe31GpgyHmpcpr4Vkb0TqxPmhIrl
	 D2qsw+HNOrnP3ajMUxzo3lGAYH5nDZFOgGdZd1fpkttzvwj+qfSmaei9e5WcX086xEa1/
	 Y8CGa6Ldde1XVxy0ezqiiyoc0jy8rxdHb+K+WofqsE1RD9JqWmwHyv2LdgblHVBasbOAh
	 qMMMP3NDSgPVQFM6nx1+1rPUSBG6r1ehL1GaFY+62i2AvGqJjkmbl6dLzXeKsjkrZjvuG
	 gDV2HLFAtX8QLcufkrJJICM+kr/vJV+P5nWqjvw5XXvTPUTEgpa1dr+PIugrAaoE4Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwU8UMen;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB42606A6AC
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 12:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB42606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwU8UMen
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso144755935e9.1
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 04:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302061; x=1796906861; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yFhMSDSowMyLpc51o8lQd299L/NvqPa/UPUKDP1ywHc=;
        b=rwU8UMenWVR0NpR0UMj/gQ3mZEQq6wTPQNC5YxJMf36JE2QkHAuNAQhSHdFWhcfWup
         +PQcm3OaNqmbQF8Rb+K/M0NprnuANVpxSezQSXT8DxGsJQTrtdRmi3F0Zm6yMrhYixRr
         1RVpC822MA3m/xgje5ikoC7KJuaiSfGAQ7IObwn5PNi3Saqck1kDzl/g4FWclDBuqCf2
         NGVg15stm1kuZuF5ejt8q562TS7C6YLaVpZKIVV9wwFW79e5q5amxqqCzWVVmk2VorGj
         Cw8B17wtkVkypmh03m4n3dOqi+P+AHmtM79KL/k9mcqM1epy/ppn5Qf+kjgyTjkd30r7
         EPlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302061; x=1796906861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFhMSDSowMyLpc51o8lQd299L/NvqPa/UPUKDP1ywHc=;
        b=pNtTaMG+A3iJnNA7oasOLRtNnJwX73KSGWwV6/42B2MvRtCBoLwBQwh37z3KymU72D
         z6M46p5oMWL9aw/yMWpLpOxy0MPzjzfZGRj/XUVIYBmGMcEHyr6ScByEnGf07x67+8yu
         vEmliWCYv25KjYhjPi3yikIgE1nt6ofkc02OQINTgCpJC+obbP6xs4pQmCpqrdYF1bxJ
         0fZIJ4b+UdoUzu3+yXjs6DibcyIiQNFc3tZ1MKYXCehMcLRXyXQn0vfXBUb7M1CAORvs
         cMTCU2P2SUlR5zS6iKV3Dhj6E0lcxk8dA9EohD+vjWDGB9V+tsCiQu4yMbRAjQEm51Gs
         K1Dw==
X-Forwarded-Encrypted: i=1; AL+hErFArFtZihX2Hg9B1xYzH7iLqKgJ1N1/0QzYZObs4OJNnW/GbDlptcz91dH4PT8qMRayHmh5uQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+/+BRybXpWH1QL80M3p2hUteAPmS/p3eQCmWy5fJe6/UwzVwGN
	JAAMFFdKuq9UB+YhqouNXxW5Ry0IufoESMz2do/l2RKGGXtHWOk2rJiVUeBh23Eq
X-Gm-Gg: AZFdTZfKiufmfnMEAtL/WAJeYlLUBclkvxyEJ9mSzuqrlyvVZ11wfi+CesY4PTPPgQn
	CD/HCG6riiphpIL74ihzdDzkdDdv16eh8dW5DNCkssnBJOvY5zWs0zS9s/xga8PD90ADgW4Mwi6
	ZDZG6WWV7RDV2U8Oz8gCZokEhVY8wT/6a4TJj77gNI2+d+2wcJqflsqOIu75M8y4zSBIZrk4asQ
	r9vW0l9itOULRGTRAzz8JEYZLtCfkvhFS3zgUCuYMRPZC9+WDTBrK0uyFnnfkq3dibSKizWW7Cz
	JGIZDXiweUie8A4Un8IQyr2lnZuiGGezXAW1I5U3flK9YHpzl2SJL2riUT4xi6xeIBl13yYbkuC
	+IAbTHAqhaOze7Yzzfckm4g+kJmFmkFemsVosjqtg/Uw+XgI5M+RYpcXK0NzUJF++RM6cdUsKt9
	Ts+tjPVLFNdaACvRraUg6NHiBS3r6dRC6T1/ouqmcucCaqW321F0UE+xxJuw01z6giq6iAt7/cJ
	WAnUqZ1Zqd/1u0YYAjHvHu7X5j6RL2qEVQkEgEYqgLXOafbMPsHZYDDB+o6XRyk7bqEYFH3bdmB
	grbd2vQeSXO6pWHz8cYcUrZXQ9xWkdeAg2Q=
X-Received: by 2002:a05:600d:18:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bbb6a53868mr329891195e9.18.1796302060852;
        Thu, 03 Dec 2026 04:47:40 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:40 -0800 (PST)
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
Subject: [PATCH 5/7] ASoC: nau8810: Do not configure the PLL if freq_out is zero
Date: Thu,  3 Dec 2026 13:47:31 +0100
Message-ID: <20261203124733.2101884-6-mehmet.fide@gmail.com>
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

When a stream ends, the PLL or, with a later change, the system clock
may be set to zero. nau8810_set_pll() then fails with "Unsupported input
clock". Return early, as nau8822 does, but leave the PLL power to its
supply widget, which already powers the PLL down.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index b5b18994ebaa..1a309d5c7454 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -561,6 +561,11 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	struct nau8810_pll *pll_param = &nau8810->pll;
 	int ret, fs;
 
+	if (freq_out == 0) {
+		dev_dbg(nau8810->dev, "PLL disabled\n");
+		return 0;
+	}
+
 	fs = freq_out / 256;
 	ret = nau8810_calc_pll(freq_in, fs, pll_param);
 	if (ret < 0) {
-- 
2.56.0

