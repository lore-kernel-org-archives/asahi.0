Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315120;
	b=2St5DDLK5b46ZiSOWE/+533LpEXfDCuGoXyApbx6m23rzZXwHenQ0jJHh5G5XmEJ6HZ/
	 OcD2lZNWJ/k2VQ+0aP6NXlUBANKAOjBJOR+7L6dmyrU2CGHtPl1gtuvtkITFfln/XtVES
	 Nnf5b8/bzGc8GwJGM6c3vdWcP9wTQi1xbLofwSlG8OiRY8PdEro2gwaRyGIzkVbEK1lS8
	 ihPIiKcqHTNf6e3BDi9Fzlgoea4akOdF01CnqHCl3ykTw2ev94+mK/6C17JRfUEGddrzH
	 XtmGL9YQG3xUC0eHhZONVtMjxTJDN9/c0J/rzR+Rt0w+/RDxB3KHPdCTHvysH1y5FVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PagSbymIOpQiaK6ZtYTpUNmODuTITAm4zddzWFErfuI=;
	b=c80kW7O1Yuwt6X2KqxeneuZxw21Oy69dfbgRLGTLGfkvrE0tyg/fSinM6DUkOqithdjE
	 dTdn2/cs5oO3ktJUE9ZvlguhLNlQhWYchyh/dM5r0ZTV3Mma1U8tZNtO8OabS/0eMOkP/
	 5MYauGlcOR6M8Oo7TzwWX03zoQPZKAJEhmDsH3qO2akQcbSd2DXZlvwC65jaizvdXOsQn
	 zyrK7HOmtycBvWv7Wt4AVDWBWhFD8H6Z81qFLIQrhIjSNFiP/+haJcRB9sRdCJMmanqLs
	 CHI7n1eVc+KurN/m+925wgEVLDbfXJqPfuo9h0sjQHILgPyPLe1fv5fIr3iVLfx8SUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDDOJ0cY;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE754606A335
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 16:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE754606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDDOJ0cY
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso102737025e9.2
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 08:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315118; x=1796919918; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PagSbymIOpQiaK6ZtYTpUNmODuTITAm4zddzWFErfuI=;
        b=wDDOJ0cY+z0W1KUs3YSh5LuP3cRvtlTwuqy+u/sEKyqa/zWRDyQjNkOWGhfPgmLCvV
         dxQQf5ab9ucemQgqHPH/wMriYZtWfRGaHBb+9RCE16TKaKIuM0t91MyY4mim6HKAQhX6
         By8scsBucBoENpQsPMIgzK2zq4obdsqedmBoE/317bQNwuqWiE4QpZqFoLw72I4smOLv
         L+5Bv5jn8A5iIIxOwiHABUo+Z6GmeNBlVsivzjLya5P4WD0dV6n58kI4N0CN9K+RgAJt
         lXh2qJT4IYbX9AdelCFNE6Iu419am40bTpzZLlBmL0egKP13khKt+D5p/iC+bfdB5jYB
         hxag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315118; x=1796919918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PagSbymIOpQiaK6ZtYTpUNmODuTITAm4zddzWFErfuI=;
        b=fYhdc1OM3ejL/IARXAD6mycSOjZsVTAzNrS8QbvrxJnPERE4FujqVcWItZ3+3xkxoB
         vFOr1rgr4Z+4FDZ+FhkdZ+W7T89axjdRmlDdLu4+Ah7KhkBU3s83EW/XOlqloShrYoaP
         RMTQNsn3pE9x3d4nJq6YAoLcaCRHVFLPsjlrnfOlElRJ5+/jHpvs1cAGotSEm+6At7xG
         ic+BG0JJ/grAjB3MQRYuq8JA2GHSmM5KlCmtj+2orojU4CQQbhq1RFAAR3w6xBwpPoIO
         lRIj++efHtePBImGt6MEtpWaqxOISQkXcNACWvIq6mUHi1IF8vu2VdtmZwTUGwoKkZFr
         gfFA==
X-Forwarded-Encrypted: i=1; AL+hErE34iL2ezVvoCHBbKacHanWIeAfYPgm8oMWh8WakbRmi2TEK39PSvvoqhSOTMhbBTOFLXH4AA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8xk14MoDGZj8Uovcf4uh09lDbwVU1J7vo0sa18Oji1lmBInel+
	3Mc0uvkwcxhStXJJc4Z5xwhbSXNFBbUlgH2lER3krpYBgJ6fD41X9FcW
X-Gm-Gg: AZFdTZdkJlZziQ8c+svuLZCXp3UzsaWLmfJg90mAI6rvn2ksGVqA1Mr2h0rU6KUOhjM
	CaONTu9EC4fPFj1g14b4kvAkvXczSLQm8GICWap3CPGHJt7EEP6sHypwTHUTcDl/cZ/XUt+3E5+
	VCW794hyVLjvH00/dix+oVMe1tvFEglLymVgmkk91QvgAcNyK010Lx/vs6NwO2YTA9gAcePsPdy
	xEvVMA8UiB3xxOpWcr4pffdL1t3WHrpe2wNKzuP7AD+OqnFHIcpLp/0YpkTDq3r0qivMQM8s5Ir
	gT65/Z/uxjP8sIah/HCBYkihj6etZJNJx2oNFvcmjCNhQZTZOCrv6+4FClDw7dt1QLrT0gQXV9q
	p0cHzlHBUnb0XyGe+v4z1MFpEf1vQ2jEx1qA4SzncoMyYAsW6D37YpOS+zm6M6mBa+SycgatBFF
	W3oTyqvz8E4IAPgOWEVXmf2pMvAQE2QNVM7cFy3z/lkM6ig5gwzDQUz46pdpk8zDxm+99gngYlG
	irizNLfZrSuJ8A/hJ4HUI24+z3e/qlGwa1x5triixEui5zCvKDX46VoXJjFC73KMYO+jSszpqwu
	iSNKpjaQwWkw9w/IGTqE
X-Received: by 2002:a05:600c:83c3:b0:4a1:7e77:c382 with SMTP id 5b1f17b1804b1-4bb8880ad68mr869836965e9.5.1796315117969;
        Thu, 03 Dec 2026 08:25:17 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm88666695e9.5.2026.12.03.08.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:17 -0800 (PST)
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
Subject: Re: [PATCH 1/7] ASoC: dt-bindings: nau8810: Add MCLK clock
Date: Thu,  3 Dec 2026 17:25:15 +0100
Message-ID: <20261203162515.2867030-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-247808@kernel.org>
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

> Should compatible and reg come before #sound-dai-cells in this example
> node?

Yes, v2 lists compatible and reg first.

Mehmet
