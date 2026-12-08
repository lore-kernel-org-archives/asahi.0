Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715658;
	b=dz7/YvBcbHxIiptpfJ/MsOBq1edphzDHTDuB2bkzvY2qUsCqgGJczEz6pq2nNQVnUfHC
	 fsM5ilEu5Cb/s/PMHHXLWOpx1eexQcxEhvlsuJY2OLWBMQ5CnS6mDUExIFp+yaO56fBws
	 mvywI2aMg0k0zyQD66mZ0M0vtJY3SAHeKmeicI9kLgKDnlMwBIgU7doGBvf2hW7IFicH4
	 nDHXk5RAf+saIDrnqN1oUCFIbJ4kB1T7sVE51yoHhUpFxWhx0cbz3r2c8UxzfcaNWm0Ti
	 8eH36lvD+7FZPbRkP8D2bsbLAhV9aNsKOa+ElrMVxXa7TZH//gXwUEaqcEmb/AdV0oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
	b=uq8HikTnPJE96827dAQ7xKqvWOeABg82MqIeTPecy3vS/oScHwVRwSCoK3qrRxoOPyVm
	 4puC6PZMDhAxR7N7vudDYG4QhMBdZvabGvvuos8AU7x0PSjYdvwH9slvDPMlgMg7gN5b6
	 OorZwBx8XYW9YEAiNEW0FMeILEP+kIsv7NXg05LSVSJ05PdKeDlf/QRmWWcVaNIhpc0y7
	 kv99ROPmgUKJnB3QEFc/O1AWDfSX6gch1a2ZlezlaZEgiAfXFsDtM7JDjMff2GkFM5Fb2
	 X+Ldrmpi/wiwAdAccCIv6v5TqZyi9Mlx4zqjzTl5qBSYm4mIdhaxCbpiuYw38apLKvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrfsLCQh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A28606A33C
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 07:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A28606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrfsLCQh
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4cd576f2aso31625137b3.0
        for <asahi@lists.linux.dev>; Mon, 07 Dec 2026 23:40:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715657; cv=none;
        d=google.com; s=arc-20260327;
        b=RWu9vrLncCrER7Y5ErZ5oFu8O9Uon+PU6qrupVCxN2K/Y6Xj4BAEmcB0VpBByRZY4C
         0Z8sh9A9XfvbnT9f3otH83JN8ADlhZCiPQr9AIuZOzOgYsupbPf71+B+dbc6nyzrJd3J
         uzPJsV43XGVJ25nHBZGZ5Edz/sOEsLtzCP5M7fJQqlfL9VZ3rBol1lfPzbIKw9YD/bfr
         lqu6zMySGG+TGe3ZfnSsGv28hiLpb9JHJlDc8IPtNzK4jUl5S6+/osFd+vCtJMQnQsWc
         B4FwdkRqvo3St715gzo/KVU4fddpNiNX9let8Fy7zyZSDa4RVkwQ+Wy+2uQJzWnb70kN
         Axww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        fh=9yhg49o4GyLzGPCU5r+P5nuLWMNAVPChdtbFXP1U1IU=;
        b=h13V/lLgGEvvBxMc79rTxoaBea26yeqC/bEInivwb+f+zxmwsDcj+FDhSoK/u18mKj
         4g1Cn6/riYejMqi3ab7qoE18M19oCHiKuUeKcfhhXYCQNMFGD3lJ7dVtwc2LoVBS5Sqa
         OL83pne4d1cknJ2f8XDgUQYCO3IArJ3cgVBCfAJx876MivKA9/c4rmojSFzXaI/DaTW0
         NuAxkEvvXuOiL4X8adBnrOAOYqRwPZ9ePBeEUSkOapRy37sC2eyv+dZwZI4J4WQ24I0L
         huVvAoDBEtcr79wwlEz3x7zuitvffNFwL2OMvhjJucKuGR9OlckgoaM9XCgy6QDuVFgA
         U7Vg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715657; x=1797320457; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        b=hrfsLCQhVv59jReKmSSTrdChePfA55ljZd0y/SbLj76wt5kAzvRvaCkK1xqVG7G+Cv
         Zp6DfH3w6Oj4SbF6T+pBEGskCMaot4+8Ah5CTkePO+/7iy4cAx8d3EfKXFoo4bi8uPKV
         SujFpbGKaGnMZhofGhxv0A4kxl4JKwECm2ZywdSaSaFv390MZRBwKUIABkui/8X0vnMa
         vfMrUdbzpwFUvQDhEHdVS8jsziS8WJ96REqJPjSlvIWPgwQBMFBzfpRM4OSbGaT1MSQC
         iaeR+bXZMsgsQgKq0QpC13f+n5OL36D0wAD68VIl5cVoxQ0RqmncN9n+WaS2NziKC/+N
         F6GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715657; x=1797320457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        b=kQfKbkXtrvxUplnDv7CGQ6a6EoZPV75k7d5uJ1IOcMbfW25cyaU6CNQ0JLCKVEzbOZ
         XFOeS9iV0HX8dBTLlzbU9BDCG6UpIBTBVwJUFl8MJl33K3HjE/akQbhploypEBVbOVNu
         VHjKSuFeiZgkbUuLnU/94yuHFbCbR+rfULDLC+Cc8MeyzalYmKmXSgesfOyNdmxcf+LN
         mYNN9OYqnSKDKhel907J//Tq4x37G9IKPvwoKc91vSJY5H2zwV1WWC/VxiqND/8+bw4c
         QV/p306zS3Q6KwYTgQ0zebynCntiawYE2zc0GylCTpuEYeKiBjPHForyMIx0AogcCioV
         AsxQ==
X-Forwarded-Encrypted: i=1; AL+hErFPtfOk657F8LFL3HgvfJ493hTd/FYaD6KDXNttemZKvAZNVl2P3wFWjpvlZRwcCFjZE1Gv+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEk3wPQJm6QQUQVUGUnzVu2heqNsINPjbJw2S9qsy6WxpZI/INa
	DxO4x4RsO2iWeZla5GcCHPcvSX3qpxo4mqA7vYlUB7rPXaoeTLluwajhhD+4PY6MHj9sf9nuwIR
	fqpbLmGdKWeHmMIXtmw6fqGV5NIG/Pok3JNBYNeg1xQ==
X-Gm-Gg: AZFdTZfsMHGp36XpJxJouKDe5YIXygoDA+FamgpkjcNbJlhrN66APBnxb+Li8Dr4+kA
	6G3Qt2lFXkyw8zTLrm49YWV3JXWJ9Hmsl6dpUlfRGjak1ZbPZhkCKeN/3ofljjHA4AC/d8lvTaN
	P37WedjDwtAb7GC3liPcEdHM3QSbuy8Tt1Ty+sjMp9xX6IQ/e87eoPOBt8m9NJsh/JAo+jPoNBr
	To4GwqIOhhAp2J1JKySnBjcYQCBTePGNIlmzxVPAlG6sbeeDPzrqRJH5/4Knx1p6je1x2ncH3WL
	jrQ68xrv+UIJJ+T3eycWUuYDAMNMeYvwHq1UU9zuAia42UR8Hy+uqJtZTumsnQhjg+ADhsnk5qY
	8ox5W0ELkEGXj2bFhaCf6+Euy23a7RKSbiu2laBRhA47vx0in5Il3teQX6kXa8TWpEGmY0AhMJ2
	ZjBCmcmPWEWWmSZQsdt1RD38bSkA==
X-Received: by 2002:a05:690c:7205:b0:8b5:cc63:8114 with SMTP id
 00721157ae682-8b660d4bd4bmr61234157b3.32.1796715657076; Mon, 07 Dec 2026
 23:40:57 -0800 (PST)
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com> <20261207-untrimmed-justice-525cc8fe8bed@spud>
In-Reply-To: <20261207-untrimmed-justice-525cc8fe8bed@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Tue, 8 Dec 2026 18:40:45 +1100
X-Gm-Features: Aa3M54qKY9b2czTLNcpJFDyqnUoNm5o7WwSeyTsBO5B1cauj8yr8iNjH3lE_avM
Message-ID: <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID transport
To: Conor Dooley <conor@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor,

On Tue, Dec 8, 2026 at 6:35=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> I'm curious here, where is the actual variance seen here?
> e.g. what causes a, for example, t8122-dockchannel-hid to see both trackp=
ads
> with STM and without? Different SKUs of the laptop?

Yes, it depends on the laptop model/SKU. Specifically, whether the SKU
has a haptic touch trackpad (exposes STM and found in MacBook Air,
MacBook Pro) or traditional trackpad (does not expose STM and found in
MacBook Neo).

So, the SoC alone (i.e. t8122) isn't enough to tell, because it is a
device external to the SoC and Apple could pair any SoC with any
trackpad depending on what they want to do.

Their current lineup pairs less performant SoCs with the "cheap"
(non-STM) trackpad and more performant SoCs with the haptic (STM)
trackpad for business reasons, but this is just a heuristic and not
reliable enough, as a discussed by me with Krzysztof [1] and Yureka
with Rob [2].

[1] https://lore.kernel.org/all/CANpmGNufv4_PM=3D1D1E-KRNQOuCPj8k+sGUJ1Y2Hk=
kAtoSuL0Ow@mail.gmail.com/
[2] https://lore.kernel.org/asahi/20260925-apple-mtp-keyboard-final-v4-0-30=
4c267518f4@gmail.com/T/#mc53edc016ef1484c18e217b941b927bbf86f2cea

Thanks,
Michael
