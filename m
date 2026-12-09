Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820224;
	b=MlAkXTTt/NU0R3QLIs9h3qKKRWfSPewYZNIKqgKY8wJYOEzMZM/VCqVKUH4ScvEzYrRd
	 LYo0iBARHKZOhEr9YpCaZjZ0ec1Of40Zez6KVJpmE66+xda7zQJnObLMBLGIHpqxbyBsS
	 L4iUId8+svEdfrEVvZWA6xP9asKTKwrz2LPISfCK4DFl+Kq6Ir62RfN+unvzza7NqLmVA
	 dM1uPhY3F6LJ0qOHx33CjTk2Y9u6H5WXBGJplr0c09itfGoz3Zj6iFYNRA1j6b5Dp2r0q
	 RuNhMCQ413oa8DRii2UeP0P3uIWOkFoe4zLtQFjkcCfEFTMZXUL59YM1xasbkg2kx2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
	b=efgQ3HkrhyaOkwD6G99TK07nKG73tq6xCGPkeKEGepy0ZWhZtV2DuY8PZ7R3WL9mznfG
	 A7WnIaZYhLxtO3ImVZw2GqBRafv9DlgC5F+BPlMm3DEX6SAdnCus4CY+nsDZlrQa6WqWE
	 Eza1O1NyKyEZARh29QyEtm40SqhZVFiD6aPx9PTEQIZ2yqS1g52JZ4gLcBPbG5PS+Frtf
	 kxTuJEpJx7CghwTGC10QIrlsRG/z/elG5UWOFhw6/dSWEIppbhq8hJS6rD82LUNnlr6pM
	 E3T9ucYi9FycGOn26xfk5ULu2X42f8T1TmJAtGJTHis25eU29eWQEMW7ltfnD3+QSUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdGD8782;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B061F606A330
	for <asahi@lists.linux.dev>; Wed,  9 Dec 2026 12:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B061F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdGD8782
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4efdc8c20so6059747b3.1
        for <asahi@lists.linux.dev>; Wed, 09 Dec 2026 04:43:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820223; cv=none;
        d=google.com; s=arc-20260327;
        b=fJ9FMrfiqymW97m1aIlo0Rf3uLzDJPb1X2Y5/sFv1DLJfVLgtgoMYCQy/n2uhRMe2Y
         9KbVYdQkGwfJQXPewwzdbiarm9D+flA+l0SxMvMtD8D/NZYWO+HfG33unWB5ZTwwWFk6
         ZtG3wwNf6lJ8lTtIGXIlz7C7uNl4JL3edXUSk9qH/9yXRVtX5ujRR0UzGsShc2jd9SDC
         QbV+u8NsLJ4XCuFi3uOsda4aOYMj1M7ulrbI3jS4+tx96ifJGw+vrgQQcvWEBjcIxPu6
         C1LAGp5/OZ2ULzdOai+OjTvq7BRdfOzNYiBThHjAUEDs+nFsD7fJv8xBc0LTXnG4KMHw
         T0ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        fh=fVmcg6DL081srk3Ytdp0VKxCaNcUgEZs8sV1F2yjI8Q=;
        b=Eig1/uE8WC8r9xJyii0gEehwsIP9Ovp+YKObNI5Oe7wG8o8oCXoQX6g72VZ0beotQu
         acqs8dzsao8BfjU+TOnHg+gLKWzc/gKmGSa+liUpRc/maxWSD4oeG+ht5Q3wNo7gGBgs
         nufKjjZoZPD2sBrc79cgZjOHOY+Wh9q6+NaFBzwNwzyYnGvd6WwU0hvKRtx3Gx1W4tp6
         u1cMd+t1lVzVYEdrDo+ZxqpDdJZkEPc52IZKJWvappO8oG3IfZEtD3UVCI0MwqfvIbkJ
         ecgYG3zypJi8YnKIYQ6ITBMZ2/ATV4e6LHvlDjWNN/AG91Z1IEkd17fECtTD8O3MZ9zS
         BOVQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820223; x=1797425023; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        b=xdGD8782CrM2tLGKoRibBsXLszbCaJ4+tOOnni5DZO3McpMz/Atm1ZTMACk3fOonxh
         QmWU+803zqjJm3hnDZrEqRb18ntY6EaQHH7leSlNlfrpt44t5wKDAaQ3jyIYzvQV63MY
         eyuka9WFzctr48fL/Zs0pxoExG7sMC3I4QCD8owKN19MfOVQCYJh5j8aPGj+8wTMMTQR
         QYl1Q60Kk1wN2vqrpxsAfrSFamFy/7BLglz2iuJ6BY+22G7TaJb1kZNP4i3/MDTl4rDv
         cg8XEjEfGMqqDpZNE4KjsMde9/8qdyd2kME6PSM8jwvkQRtfCrsfeHgyNYVjkM4LFbIV
         9xWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820223; x=1797425023;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        b=Xw5nU5/VYZ/3PPsJopu4SOE5DZfDeLxOZwRLOOipPwRl6cJOuzipgplSubVjZyBVmm
         pajUZgMU/rWBV2G2sol4A0q52BBfNOeIsHb8y6tEn5C0EK4QuGc21vFR9vXvUwPk/kgf
         t+ia1+Vd4NwJ7tBeDqiNVrsfEEA5IiQ1dUOSlrPe6dVgvhZG6zuXTiq0OTKa4SHEhMal
         sdEEPoutLtYR4HxGSlQIIH0OE34OewGyBjnucy/a301qOAk15eQHG5kAiso49er4di0g
         HtcgiKl4L6zqHNohT2aC2XIttgwtu8yLfKLK34bV5n25gOzdwD9U81r3ujqUdoHCUaQ9
         C3Hg==
X-Forwarded-Encrypted: i=1; AL+hErEtbJqFcv1FRGDCJImjVRrg7lG2KjhlqhHrc64/SLk4OamZhkCeMchQBdT0s3/Kn0j88XBV9Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/M5grd9lRHBWcbrmzcVqXLe6ciGF8bd+pH5EzWBt9mxH03QvpV
	/8stSVa9XodBEPp7kQ1DxIBMV3qaRCeLM8Fhc1Scss1wN31C4DiTcJf1cHdk0nQyiZj96t6oGD4
	i1V0ZDVYe9o978twVyK3YowEuai8GP6A=
X-Gm-Gg: AZFdTZeEarM8Sc0N4Ra3Cm35Aii6Dh6exqLh6sA01ZkSJ59WUHIoM2lhvEefHbWcl+r
	mJRo+t7Tlm8z4wH1WbMA10sqSpqWTyUy3po3/pj7UTWEEWY0Nkqu+jxsbBZlVy4HMiF2Y+MbWrD
	Q/TOgwe+rGNjhhDTLa15nbeFYROvPA9ia7IxWXtYdMFKAVzxHgGZa+i/a5l8uv8+ikRZ2Kp6mWX
	Ojq25rbDzU6OFs9DemOzLFn9/7mePdFN2txMjpslMLkaU/Fve3Ob6egdbqmYrnTe1OSk8kgVsP8
	30urISxcBTYnH8VkpwlO3AAcIPD+eLtqhKNdyqysibeP3NGZkyrOn3+/XhEUhepIw4sTtRqNa3k
	wpbyQBNdAYOcj+QX+Ny2DfPh2pXo72ZsDQ8KgqhdNjjlQIipPCu0o3Hf+WTZSGiF9RYaIraV5HG
	rohRUDUvQlRzaEYUr2VN5oCs/kn0OzuYZ9B7uxj6pKqmGTl3zKaenI0tDJvO2vHB0W+927j/Xcf
	XVub33c5Jks1eE=
X-Received: by 2002:a05:690c:f08:b0:8b5:9560:47f2 with SMTP id
 00721157ae682-8b735aa4d9fmr12928307b3.15.1796820222564; Wed, 09 Dec 2026
 04:43:42 -0800 (PST)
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
 <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com>
 <20261207-haven-arrive-8f07b1223590@spud> <CANpmGNtJeWGsoBi6C581Dug7PDz5nbJDeSg9jn71ezsET+xrVg@mail.gmail.com>
 <20261208-snarl-unexposed-f932930fd875@spud>
In-Reply-To: <20261208-snarl-unexposed-f932930fd875@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Wed, 9 Dec 2026 23:43:31 +1100
X-Gm-Features: Aa3M54psQaWhXHtdhx6s1jGR3S2l-sGBmD755BIEhWp7lhi9L_wyUk9UJrc1v8E
Message-ID: <CANpmGNs3Og=0CRUotYxgHk4wqB8Dp4Cwa_jCk+syO3WBUb1Qjg@mail.gmail.com>
Subject: Re: [PATCH v6 2/8] dt-bindings: input: Add common HID properties schema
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

On Wed, Dec 9, 2026 at 7:26=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> On Tue, Dec 08, 2026 at 06:24:07PM +1100, Michael Reeves wrote:
> > 0 is the default value to mean that the HID device has no specific
> > localization ("Not Supported" in the spec [1]), i.e. that the specific
> > localization is either unknown or irrelevant.
> >
> > In the specific case of Apple hardware, it means that the bootloader
> > hasn't been able to determine the localization of the specified
> > device, or that the device is not localized.
>
> The thing with defaults is that it means that any device without the
> property has the default behaviour, which you're prescribing to be
> that there is no localisation or that the localisation cannot be
> determined.
> I think I would expect the default to be set on a per device basis
> rather than globally, presumably the default for some other device could
> well be something specific.

It more so means "unknown localisation" (and in Apple, that could be
unknown because it isn't localised OR localisation can't be found). If
a HID device doesn't specify this property, then its localisation
status is unknown. So then it seems suitable to be the default? If the
localisation is known, then it overrides it.

> > > I dunno enough about USB HID to know why this is needed, but it is od=
d
> > > to me that something like this has only become required now.
> >
> > This isn't for USB HID (which can report it at runtime). It is just
>
> Well ain't that confusing.. I think you need to reword your commit
> message explicitly to cover that the intended use for this is non-USB
> devices that cannot report it. As-is, it looks to someone like me that
> this is intended for USB HID!
>

Will do so in v7, thanks!

Thanks,
Michael
