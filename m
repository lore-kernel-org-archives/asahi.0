Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287914;
	b=hskZ7aR+ymFQURiWnBWLFIgu1SWhVf9aQM2xLUC6GaJqfH0HsPf4y2ixaUtx6vvUzHHm
	 fT0wQ/4/4IvphkujJYcvTlK4tLn5sgWYwKObijExZduw4rAPFoP3+Kq329c3TKmXUV8vH
	 xOQQc4XDTJcDZDmjngd+wCeOP9Hu8Bu5k3VVS1MO0cwVgz900oHVLYNLgZqulNggdcBT4
	 cd5sRWtbWg4KiIJFUMzbEEjm/ouacPcDGKb8jdgppGxnHITsZKRRxqVo9I+uWnUkrprit
	 Ef03Fy2fU/vEZ7eWFmSJVl3xvqvtwzASMxyn90ZRrSwrKjQmoNm6Wp5q5Cyf5mQOJHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=+e3+rJZ1utwSZ20a/519xql+jvpbb3LlgRpBaywiook=;
	b=wO+2LLB8jGdvgUGkULPLa7iGVsKDN29EU6HBTgkKzqUypAIDzymCVhOwEMQM/XxzNzke
	 Imqk/e/LxCQa2xH+sO9Pun4B3WoDSaS8F/eGxgDQ8OhDEa2WB2C67aDKb3We3XUxh3bsI
	 2PVdIeOhHstIIxzUuxHiM/Fxv1zJP/uRoEjrk5f4iLJzduxnkxGEbFE6uUhYu8T1iH76x
	 10VU7FdhQc1rJ8y/YVdu1a7SSiaV4XiUIm9ah9JZLwiq5qkFPy/ZHFdTL9vK/Fc+BBeH0
	 SeRVdD0VthIikbiDXRN90WhQPf7GvQRf4FgygJRVe/EsZ2QUfJJuvG8z5/MPQ8H1sJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="pI/o4YxW";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557C4606A33A
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 08:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 557C4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=pI/o4YxW
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so9924230f8f.3
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 00:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287912; x=1796892712; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+e3+rJZ1utwSZ20a/519xql+jvpbb3LlgRpBaywiook=;
        b=pI/o4YxWpaqfC6OJROmJj2BFYgWGemUzSogyJmoXwoP/3r/1rFf0WtffKM5Pm6jn/H
         gTjcbt/+coIgw9Z16Qd1qOGFHZ3iEHc9UNYYHHZ3yYzfN3e2S2+/M+To/iFAjbohsgoP
         j3OIWzGoyGLTeU2tXGM1J9FY5gqhdJ2GuW8jQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287912; x=1796892712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+e3+rJZ1utwSZ20a/519xql+jvpbb3LlgRpBaywiook=;
        b=SxJJkmzq874iO0hMUvFRu8xc2oPKGjBCdT+kOU95IRe2O2CNUyVFM136or0BBJWW18
         qDoEHfDmRO+pwN9Xo1MfVPK1RHaWh6lxT97lZmNQ8X/H461+3UkK71LyWpgEExsvuFid
         317aNzID88gT0R/fRwh+1sylLsa0ZYW0Isn7CsJUyKSEKCpUeWpwzQd+XgDUWZJWBHEj
         ixuiZxw2ALiWLN86kILjEnGc3Ne2qE1Cb8SjRNlP0/2EaSLK9MBCoxeeGvrgpraa/FyC
         XmBzx2Pq86Z1IcTQ06nWCipl8HdO+xUX1iMMbgZe2k1Ubu/jZAu4seldYrBTFi3nYOsn
         JFmw==
X-Gm-Message-State: APuU4Z9kbgL17ByBQ3/WPCE35ayaO/0iBb/1XZ1kJFoDll6Pkhu3IlA4
	Dw2poH6DdSGJZcbD56N99+GftjDr/EmFdavW82xmVNlckDm5EA4ir+ScutKSRj9oHhU=
X-Gm-Gg: AZFdTZerykXt8xBOf+J1tfG/npw4sSecTHoNwzoaOOfZBi66kXkKljrT3/XrLwYZRp9
	vWg8XX0JW3n2zP8Df8cptyGkx/GfGg9lCD4qYtjbed0KGQhmqMgnmoIH12/PvCxP0ysyl+D5FPP
	Wi2JlQD9jlL6tI6fKnb5VZefxj6rZZSyaHeFbDFWtz+uCXBW1z7yTcxMDO1906kacWMLurNlO2K
	nAxsukQsMctQOF3N+sqbItWn1hNVr94h2M1XzDj2B+heeQ/KEk0XFPMK5aHcNM5cp290UvksDd7
	yV89Ql58dYL9fZ1eKnHr457O/V5pDVCRm08MP9XCR50KWP/TCil1GGwcZenMvL9lxD0KHwVo65U
	NyWVYXCRposHVDjQEVkYP7KjKWCkjCaWot75WwKZjQGGTB0ca3+SEMSX3dEyXUdYOdKA7bwUE/L
	JKjjK9HJwlIiQ9HGoxp2uyvMMZlnhPaiWgzRN/Ql/JGRJsYFi6wa+7Kw7vEq7PLHmg9CoqUL6Sx
	HAaGGLy5Z8B2frQh9SVZw3Kh+ttD0VusJvOpwP0hY8wOAL83J+5fbA7YiHYLKDrWLFsKGFOEZQ7
	4c/p1aCa4JuTpJh1o1xBF1TlsHESTTRBqEzeCcgoSMFcmG/IXzpZbnPeL3mc1g1Mb6xQl1NyjjX
	/wYJn9htLOQ==
X-Received: by 2002:a05:600c:5487:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bb88813157mr842168775e9.26.1796287911835;
        Thu, 03 Dec 2026 00:51:51 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm80450783f8f.7.2026.12.03.00.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:51 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:28 +0100
Subject: [PATCH v3 1/5] ASoC: dt-bindings: Add ti,pcm1795 and ti,pcm1796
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
Message-Id: <20261203-work-v3-1-e8a96f1c44e8@amarulasolutions.com>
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
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

From: Michael Trimarchi <michael@amarulasolutions.com>

The PCM1795 and PCM1796 are cost/power-reduced variants of PCM1792A.
Both are register compatible with the PCM1792A, so they belong in the
trivial codec schema.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 Documentation/devicetree/bindings/sound/trivial-codec.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/trivial-codec.yaml b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
index 9a35dfb17349..a24a21c855e1 100644
--- a/Documentation/devicetree/bindings/sound/trivial-codec.yaml
+++ b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
@@ -36,6 +36,8 @@ properties:
       - sdw3019f836300
       - ti,pcm1789
       - ti,pcm1792a
+      - ti,pcm1795
+      - ti,pcm1796
       - ti,pcm5102a
       - wlf,wm8510
       - wlf,wm8523

-- 
2.56.1

