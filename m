Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820627;
	b=PDKcH2MNrEHZRA0SJUyEITNGnxgdVrO5Q1aBagwYmxzKDjiedW793k3NkOQuYfP9meS0
	 euOuVyNU7fiuN2Na6bEGGw1acUILJgRcsDC/SGs87WX6a45a7lcIvZaYYnvfR4IdEBNYD
	 91kN2Cn/dqFfstALt5lScIJ41KdO8b8I46wuNH9DDQukKlobOnVg92an2ss9GsMKkK2fL
	 8GKaGDUsfcBaQW0X5vm6mwv1Nbl/9zODbdUYm62Je+Z64wvk4BwkvH1dCIIkwnWWKtDjP
	 7FxCa6TqICgupd+a12BKS1VrJugxLYC03bmAAvkYLZ/IyAwDipZsiDguU1N21SSBgOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
	b=AAVQ9rAc23b95UPe12r0PeF+KhZu9CYxsW5lluJBb0BsYh+QkRxYCHC6BC4BFbUmu5vo
	 Sb5daSxrwwhOH0rBtpuz2qyIIrbCpuw8r1n4Usns1BFnidHsN2SD0pJZmonHoFZ+Bt/ks
	 DrU981uCThw0mXhLZ4j2JbsDr0woNb4ekFP7d7mZhgRbyK5REmclJPs7EtAjiEOI2ashM
	 d2R7BHDAG58H4gl+Snsq4RxVluGPHwl4o8eekaNTQtrnWjkVaByXUb4bCgLSoTaOhTvYu
	 E3QSEAaVY12rRrYdCoLNVCIKDDP/uQ6wy3OMmGcbcZuBjRyw7Id1vf7kiOb11NLlIGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCvN2siJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BEF606A6A0
	for <asahi@lists.linux.dev>; Wed,  9 Dec 2026 12:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4BEF606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCvN2siJ
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b724a664ebso8223757b3.2
        for <asahi@lists.linux.dev>; Wed, 09 Dec 2026 04:50:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820625; cv=none;
        d=google.com; s=arc-20260327;
        b=EUZDLw0ata0coY/L8YQEOw6AHOK7IWnyKyF+DIC7WSMG1cOA0zNcypqZDKuCqiTzQX
         DiYndk/YHyhi0Hpw0R34R4s3NnO1WAupAf6slCZHbBJDzcLmalOq1CC1iNbwMi3OTHQ+
         2BDBajr7KNd3OVBTe/Y7Efz+QwC9nE1BRwSsUbb55NF1U3jFt8AJczNnGSq4XVmQl+NG
         pwlHHPMERfDRknc4WfKx4QYZUajbxmeMde4GfHBFc1OmVk3u02y1e9E6TKoRKulNSjgY
         zfzrvuDauB7YQkDcSuc78EtXmsrDLyvZRUhXh3DegwUHIE1Ll8Yny1WiF0F2+zvVWTTi
         4oNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        fh=X18Uw3RxiI1ZHjXUAjjzOLuum04Y+bNhpqYliiIZXY8=;
        b=EgmBNJw62s9nq50QnN8O/OrqLhykuH9jfZ82EPfCmb+cVxqoQKJkw1PQ1+Zl5/IngC
         7N68up0AZh9lmNY8UqEYhLoxlpIXGxa3m719heDsr4o9+gWPC65YJukUIc4rgF1s0QzV
         3/IQe6z1O/OhsqKFZw2koKdDtyZ6Bg0iqDrm5rUbO2eNSIjh7lEuQHchq3jSjgr6MKmb
         wSgVwGNUytdu6itanfghufDxG4BTXgKnymmG3H+BMI+0NyuFMgatgPuO5lcct4k2yWIi
         aJ7iJGcg2dqo5gIppgB2wd460M5ytGssYGweCy4+L9MDua1Pnir42jZTQkoDsFqah6rT
         LmeA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820625; x=1797425425; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        b=QCvN2siJ6BQDZ4wGmOR78QZHOhVN8hTkq7DWVIErCAm/3wFmVTXYDmfQCugHC54Wfd
         EZi4R9sgvJdIcbqAoHhwqDzz3s+ZIgjwcBQ8dPaAM8imumRtJReSy9Jo+rr4FhldrHmU
         ioS40DCkzzP9AYyjQRllkLlWHjiJaWErelmR5F1DP6WFtwgszZ+PPTlZxnO6+IueTV/K
         KXGwPUzXpNmHcg3YIcp+k53Qmqd46o6Mu1KoE541yoAqV2r8jdtgdwE6Nj6PNAUfAK5l
         Uy/283jB94a42DhUTIwTskGgBFqBJFDpsT1HAXD8h78NCukzWoR9QU0Y7iKWX9GyRUUt
         icfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820625; x=1797425425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        b=04GgLR6mzixMWPEtLiEDAkXhOmF/mAEbitu+6BohNfp5zY3ZV6tFz/b4oNmo0YgrF7
         tn0fY9xsBFPqs0vVmi8kvlC1aYvdyt/kKUWVTeu9g94xND2geR3utJdDsKo9uY5bl+T2
         h5XEOoiOxDaEXemsO/5QzQljq5bG5UpmVmMIAl392IV0Wcbnz/egFQxHmHjUpQwlvRRX
         a26JOG0IiGHeidECr8D84yUvNJASQ0ipHA3QjDxNCrmQuPKjJSw0uQFmrem13BQ+SrbE
         SqDxHMSATgeSkXb61V5PnsLKSo3Yo+lRUmGe4pkB3WHaJ1Lq3zlRUx6coh4H2NMjxB8L
         ttdA==
X-Forwarded-Encrypted: i=1; AL+hErEGdLhVOSekAzdx8A+jHNPPn5auSC65qeaQhmAXbghRowo/BQJa/TK7rZ13qxKRc7CUZK2NAA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Jfv2et9LcIx08cuc5zrgKaQc8+Plghz82rXNItYk1zLYvRfbt
	75Svab4YRKRysLMr60GnYC2eSNLMgAQa61pYtLJsvyKnhcfX2Je06I213A+vSg8/ZAQtxV2oSfn
	14hZnuBOm9oUCprhhCN5HKiEUQLBiAvE=
X-Gm-Gg: AZFdTZfzyOJPoT4/3cVgA8pz2gzR5kRd0xJy0vu4v5VY7s50c5yfY3HBj6hQq8br5y5
	BpwVTnBTtHUrz4+c6wsHrYA61djhmKEQpR9MozXybgKtLbL1fOb1aLkkqISTproR5i/blpN5qZX
	J3bH0gdR+9xN1ndUTmUR+Q/wAQz0WOin1XluMypajnNVoNSGvN0/yrTjVop3gMTF7V7vgLDWxQ2
	uEOgsRkisuGVGRQpnlefWmg2SPpYiRuSSHLobox79w8ZMgAULqIGn0/5K9vMVGY/3/y7lvpfnF8
	WTqhphgTL/mblLerXUBN4axzX4UctiUmYb5jiWQDUP/iXcdRgz961ELBZEmnBolKnyOknXXgQl7
	GVZyerXhP5IcV44IG382/IsPbA/mZ6X0eCp8RWFYumkmeZl1C0jV9+rJYKAdu3MutgQcwjFyBma
	vPHAR/IWUeUeA7xCiA3U4PuT/OjheY3qciX52/oEmEeiWAylrE9PB67mV9uS7UptGbpockZEWDd
	eGFakveBxF0zO8=
X-Received: by 2002:a05:690c:c50d:b0:8a9:e801:231c with SMTP id
 00721157ae682-8b735a55821mr8169117b3.20.1796820625450; Wed, 09 Dec 2026
 04:50:25 -0800 (PST)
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
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com>
 <20261207-untrimmed-justice-525cc8fe8bed@spud> <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
 <20261208-endorse-bazooka-046a83f79a0b@spud>
In-Reply-To: <20261208-endorse-bazooka-046a83f79a0b@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Wed, 9 Dec 2026 23:50:14 +1100
X-Gm-Features: Aa3M54qm0yJiOdqSzbxrd4o7rZZ5MSXn1k442XBuY6On01KjREOYhSP34dLKQ_0
Message-ID: <CANpmGNtb9ycM3v+K2-ZYQCw04bB0VUrcSbJX0TnryypQ5ovAZw@mail.gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID transport
To: Conor Dooley <conor@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor, Krzysztof and Rob,

On Wed, Dec 9, 2026 at 7:28=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> > Their current lineup pairs less performant SoCs with the "cheap"
> > (non-STM) trackpad and more performant SoCs with the haptic (STM)
> > trackpad for business reasons, but this is just a heuristic and not
> > reliable enough, as a discussed by me with Krzysztof [1] and Yureka
> > with Rob [2].
>
> Yeah, I figured it was going to be something like that.
>
> This patch seems fine, but I would like the country code default moved
> in here I think.

In v5 and all previous versions, it used to be in here. It was then
moved because a "HID country code" could apply to any device, not just
this.

As I noted in my reply on Patch 1 [1], Rob and Krzysztof previously
indicated to me that the country code may be better suited to a
generic schema.  Could you please discuss amongst yourselves and let
me know which is preferred for v7?

[1] https://lore.kernel.org/asahi/20261207-b4-apple-mtp-keyboard-v6-0-5981a=
5a9700d@gmail.com/T/#mb42ee4fc79beaa9aa176248407d4418929212402

Thanks,
Michael
