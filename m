Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795899540;
	b=0mzMiMkMR1hki5qoM962qkUmfRHsu2sdE4p7AFdMPRrtSfUPRchbfVhetZHIzP8yeNJT
	 P785Ds8hqUNOkTctTP6gdWP17ZhhoDxTAuEomWE9gUI6PhCd6p+AvzHUaRCYWSsspIQks
	 XKyomz3zYm8tqVvxuuVHsdUTZItOP+k2Cs5fPfWEGrSiR+UZaBgH6u29S+5NKREviak2L
	 xo0Praa8RS3uOlp4EB4V/Lq3DBdZs2h/ovGC/K4kye5MScyHLTLnMhJMdFVG0UL/Ip5Kw
	 ZmssvkRpkM/xm17PfPw9Npl5bfBt8LE2tK3/n7pEzl2dqaykxOw5WSN90wScYDpqbAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899540;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:User-Agent:
	 References:In-Reply-To:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=swqkilnPBv8LTaixY1a5xNnbkKL2bST10HmVS6vAoF0=;
	b=VIS5FBezRPt+rVauWaR5ZXt0HXc6wMXYM5SH6GY6tHLgYJfBNVUQziq3G8rGgfQenKgt
	 KPR2i5t4IPXeGQ8PiMeoxoVKgqgiiPXYlUxnIMgPn7WhMuDnB4N87uFIFo2xyjoX/EJj8
	 v7atKNlYv+7HSy1BiEecXee3zWTBSAsYXbHP9P750Q6XlPlQUG8KjWG2b7S2HvydizEe5
	 gizXSxF8h895R0e+iHFYdVewXGJcLM8gUVxWX6HQEfPpD8wL7G7mfz0QSGUuWvPbA0MDJ
	 O2QHGBCX4TytHPvrHKWikxbFuxqwdSzq0NwX3YiEbiAb6yWgkSy/hnPkoDIcvpORP5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=postmarketos.org;
	spf=pass smtp.mailfrom=postmarketos.org;
	dkim=pass header.d=postmarketos.org header.i=@postmarketos.org header.a=rsa-sha256 header.s=key1 header.b=P3Ao12PQ;
	arc=none smtp.remote-ip=95.215.58.128
Received: from mta1.migadu.com (out-128.mta1.migadu.com [95.215.58.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0517C606A323
	for <asahi@lists.linux.dev>; Sat, 28 Nov 2026 20:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0517C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=postmarketos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=postmarketos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=postmarketos.org header.i=@postmarketos.org header.a=rsa-sha256 header.s=key1 header.b=P3Ao12PQ
X-Envelope-To: asahi@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=swqkilnPBv8LTaixY1a5xNnbkKL2bST10HmVS6vAoF0=;
 c=simple/simple; d=postmarketos.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795899537; v=1; x=1796504337;
 b=P3Ao12PQz57RYVd1/cr5bgQSVKj7tTu2Kjzkykfx61x1gauWe49FBUhsslQj9ObjEgVyoqAR
 /YyscpaG1du4GqYnXQ4A3mLH4vXf4GEYzrIaBMZwPo6FtgfdtGkNUhqF/AXW/S7di0lQsjx8a7l
 nzLtNOeJmA7FrInkqQqURIDfBOSEE5wV4f4ykw3/YlsMchux1NTcuJmlE0UYu9REBEmSEtTekMg
 cE/QT/eX9lWtKAY6YKD4yeH9WlvEAlXjo1pQfGLeKGb5IzxPsT1S2impQulNqUnOiDo9VrxjjC4
 PUMad6IouHaYTqvMDa0fVgEwTdsbYK6sOs0u9JpbzoB5Q==
X-Envelope-To: asahi@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id db0d9ad53f6f7032;
	Sat, 28 Nov 2026 20:58:56 +0000
X-Mizu-Trace-ID: db0d9ad53f6f7032
X-Migadu-Flow: FLOW_OUT
Date: Sat, 28 Nov 2026 20:58:09 +0000
From: Ferass El Hafidi <funderscore@postmarketos.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Hans de Goede <hansg@kernel.org>, David Heidelberg <david@ixit.cz>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Val Packett <val@packett.cool>, Hendrik Noack <hendrik-noack@gmx.de>, Ferass El Hafidi <funderscore@postmarketos.org>, Sasha Finkelstein <fnkl.kernel@gmail.com>, Jeff LaBundy <jeff@labundy.com>, linux-input@vger.kernel.org, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] Input: wacom_w9000 - rely on touchscreen_parse_properties() for resolution
User-Agent: meli/0.8.13
References: <20261103044708.2461481-1-dmitry.torokhov@gmail.com> <20261103044708.2461481-3-dmitry.torokhov@gmail.com>
In-Reply-To: <20261103044708.2461481-3-dmitry.torokhov@gmail.com>
Message-ID: <tp8cy3.3dx4chclbanza@postmarketos.org>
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
Content-Type: text/plain; charset=utf-8; format=flowed

On Tue, 03 Nov 2026 04:47, Dmitry Torokhov <dmitry.torokhov@gmail.com> wrote:
>The input core's touchscreen_parse_properties() helper now parses the
>touchscreen-x-mm and touchscreen-y-mm properties and calculates axis
>resolution in units per millimeter automatically, including handling
>axis swapping.
>
>Rely on touchscreen_parse_properties() to configure axis resolutions and
>remove the manual property parsing and resolution assignment block in
>wacom_w9000_probe(), along with the now-unused local variable.
>
>Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
>---
> drivers/input/touchscreen/wacom_w9000.c | 10 ----------
> 1 file changed, 10 deletions(-)
>

Acked-by: Ferass El Hafidi <funderscore@postmarketos.org>

Best regards,
Ferass
