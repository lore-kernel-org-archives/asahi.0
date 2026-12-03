Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315136;
	b=AHt8TP8J8EGm1FzR5Ha9TARR1S9KZIEuDDat0hmQSsYoY1sQjJ4tl1rx1HiVpU+MO6YG
	 mZDN/MEQaPyrcSjgR+UQ8x8BdqMBpXigXiG+LsNK2tV1SRvnXLQehZ/GFYu4Xk0HzidBN
	 Sm5fbBsd5gMRjpMUCoB+2Wt5UFh6PYqg7oY4TL078U0CVeL5jxl880UV9RkANMf2X2/gF
	 DJQ70A6rw69lXe+g4P5km7/OTw6IMjyAau5iLbQIs3tJkmRrd0dfD3VWfxvNO88zJJWh0
	 o3GLOBLHgpdczDm+OFNshN1ONnMd2whegAc2YkDTXbMYKMaX0YrqSmszfzj9NQ207Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l54rhdyhxlMNX2GFn2CVOvnyOIlnvJdYYt5/lKi1Uv0=;
	b=pgVDTfbseS9GWrvnsKeu9j2XFfcPJcTNtk5Tl2KRYY9xHGpATbGypJJwIkMUrRErPTJx
	 P2ftPB/0fGd7nrn3sUv93rF0Ye9NMmUBit/p+gb9M8NB9uEToSBpiHjY+3LdppHaDHkJY
	 4qMtg7pEo+aZauGg0wpq6o8IEnHBP+5sS6khwBjb7YmtI5kJFoIZDhG7LzNwYVMcYf0zH
	 lrUg8ah1x1GNVI4ZnsK0wRCfmFa+XooXD1kQY8Dt3yDN1/WJWjF7YWa0pDquwXF6LyE2C
	 9g2UIenaiXAwbOpZo8HBRq/1V7d0T20DTd/uiFUMwLlrgvB2EeKbVGU1NA7v2LuL39w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WZs84fHB;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE83606A322
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 16:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FE83606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WZs84fHB
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so126094405e9.0
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 08:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315135; x=1796919935; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l54rhdyhxlMNX2GFn2CVOvnyOIlnvJdYYt5/lKi1Uv0=;
        b=WZs84fHBKm5chJThNFkusWtEJwft3nH6VdBO95x4n/iAwSvGYCF6vKdXHgIj1CCnp/
         gxvWrKXszxVTJXddOMsqqmYZ3C7Z0EtGxwvxfY/zJ0VQHkYSc0tDudx4CSQ4r0mLV5NW
         19aSMQ2luPED3LbQ6HeCcPB+olZGj8eqROCjKKiDHXZAjDKWlmSgx63ZJEuFSw0V8+kD
         /3EAxe8MWY7IamAU7AN663Qr8rZQQRlpj0POhBIPiXw6YIO8siDSoTSRSSgAHB5dgxyJ
         PkqMshLNoJH147r2TQd5OmlXKzhGJcGLNlybOrpp87lDRLoYBmyrV1NhWJ6KS+E0WzAp
         w4aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315135; x=1796919935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l54rhdyhxlMNX2GFn2CVOvnyOIlnvJdYYt5/lKi1Uv0=;
        b=k7zqTAylXuxW13W9Lk84jny4NxRtbjyHiyY+Knotzpyza/pmfJrOvJeY6gfstyv5tV
         DsxcjlCbazmaXwnx02EI7FKOFaCHIfgvJk2JgKm7g4Lb21SlDpcZ59aVvs9dGXmGIPEb
         513+JU6G+tjLiKYNkr03Ibxt75NQ8rf2FpoJeNSuO1SHoJVhElmZNYud2C5sqT1BfUxT
         4+QvxV7gwvEjD7AHTzbtls51vSo6ozwWSPH0ZUW1QvFxzT1T8abWVsEm5Y6hx4/sN2O6
         b4OeHOx7bEvEVKM5dGtbzQCKcTdcQCaNr5jy96Vk8xPriyPdFWgJQ/t6JRVXtbDiN8z4
         /K/w==
X-Forwarded-Encrypted: i=1; AL+hErE9OQiovmwh7skGa2TTdIHzKiyeLN3LtDMyhsJzc9TLOChNjJRQn5gmQinZ5SsEZhfqZJj1og==@lists.linux.dev
X-Gm-Message-State: APuU4Z8RLWQUHTvnbggQe4aKcuzk/k9Z13Sm2/+66/bD/XXMoYabBFTt
	v//zLaAZ9LJ9v8xwOfz63zSWxm7C9a2sBRDWOZAvQyfJeeBCqZTIIDMV
X-Gm-Gg: AZFdTZfsjdgJN68utXTutcUFgnxraUcuptab/afee7rrWan6jUCm0EnvvsptlRrfcD+
	sDMuvbbSvt9JJfIWryLJIbVMRQlF88ZXf3VsQqe6j3OEme+PzeSsrLULQQalIzlq7oCljgmylHO
	TM6D54I+eZRyOTvJ7lhPUaVG4d+8OvOLsl40ypnnDvJzr9Pzu2ujW73x0LbuY0e0r79m5mlr3RM
	O5UdbPJoVAC/IIzk7adB683MZhgVXxNENlKPj2hfaud9rI557uisJlMsv/Mhk+J+EOeS/2QXYYq
	7tBxoobMys4Hy/QDohLylmxjbU+SEk0PajlCAgtEIFqBlUEhw+Az1LlHo1AAJpAL71nyVJXls8H
	FlsjTSXnBmYSX7M1mTx+/Ol7hRkORFggm8d1kPBWm+SjjBCq1bgBP6VesJMhR7kPBYzWS2c7hYw
	DEKcOxHoqmYXUShTxgjoXvRoySxcAIptY0SQ9DrY8Na29yw9tcbm5fC3/yHRuuC3dgW3ERQ9tfs
	ggPkaI7TpznmGBe0KBPPh4OxbojOlB3r+TuhRKPrPNJefEibziloow0nwQGTzIBldHVGX5CgEpP
	QvWIalO1m4+K72Qglha5HxuFeCMGW1e3zSUL067wUDqj6Rm2jKIJHvfj
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr897381365e9.17.1796315134876;
        Thu, 03 Dec 2026 08:25:34 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005f3e6sm87241495e9.7.2026.12.03.08.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:34 -0800 (PST)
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
Subject: Re: [PATCH 7/7] ASoC: nau8810: add MCLK support
Date: Thu,  3 Dec 2026 17:25:33 +0100
Message-ID: <20261203162533.2867249-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-247848@kernel.org>
References: 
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

> Can switching from an MCLK-matched rate to a PLL-derived rate leave the
> PLL powered off during pmdown_time?

Yes. v2 handles PLL_EN as nau8822 does: the PLL is turned off and its
frequencies are cleared when the system clock is set to 0 at the end of
a stream, as in commit 390cdd61a947, and nau8810_set_pll() turns it on
after programming it.

> Should nau8810_set_pll() clear NAU8810_PLL_EN_SFT before updating the
> PLL registers and restore it afterward if it was enabled?

v2 turns the PLL off while the registers are written and on afterwards,
as nau8822 does since commit aeca8a329502.

Mehmet
