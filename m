Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035366;
	b=OWjH9djAeWBWlKWUrfvoPNW2SC0tS74JcduqK3Vd/rXKrV7ZuDHgERre/K5C0V9ZyC+l
	 gIa2iPxrPBegjxRgfIspI1U+uoqGE4wTqxRO7xoBoKvTuAk1nLRJbcDb8Sbw6nq8hnuEn
	 Ull98I/le8OhW++4PzvUAi4TSqji3yyZE+ZoUIpc3bKQPeK6jUGAS34bW3TzD/VgGB02i
	 NGbHVgIJpsoiFTHXSN+idMR2Dbmk0M4VOSPcmKud1S3nSNslFmYZKbI1joLa5/1wqWJyh
	 QSV6BpDM6NZWHu8OS/BKKhfT5Iqzlfzyskk/+/8dvOAcnt8z8VJc9uTWgB1wj/ejBXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rV9fUgSngJuYLKPJYzBXpaEc8AwqnkCds9m1+P3NDcA=;
	b=mI93ixg8vdzwa3pvOwIb9kZmsGPalrS7D8N1es0EBmKpNdal+jkhpRKaByZrkmvLQksO
	 Z8ms3sHwLIESqddqJLpi+1PlQqVQeek0ckpBvphtbORTpg5IVE++LpQuMv7qWQPQFUiAM
	 59VJPe0LPhM5o217BuNqKWtD75BR7VLzzWNPueNbkgJdk17wULeTHpLZSIqHB1rey3b4f
	 VOZmcDVivqv6IdM29fwrSYYmuskAVtfioFupccXhiidSBn7bOVPBg/5rThR5+GIuQQ/Ut
	 ESjxAtnl8x7zrAIrTevfhy42Qdvbihlmbb4/YKUprEEFj5cKltT2i2kgujFt2sxEd7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kwnifQMc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E3F606A333
	for <asahi@lists.linux.dev>; Mon, 30 Nov 2026 10:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E3F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kwnifQMc
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-6767d92cde6so10993108d50.0
        for <asahi@lists.linux.dev>; Mon, 30 Nov 2026 02:42:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796035365; cv=none;
        d=google.com; s=arc-20260327;
        b=KMWY0D+IoHLXhpxRcXQlEQcv7+TC8Oc34MZiMbNDjQxSqdGXBv+mbE2JqoA9TGvA7P
         uyQjR9kLsjuPEKN+kKq+JpcoPx+uVkXAwaBun7BQdv0zgWsC7UcDXn4OGME+Uf4rQh1h
         6CRWqhasIft4YZim+wRNwTHyWl+uXa4SBEPbWCoNG2phZivno7PJQcVjgs9rLOdhdxDj
         ROriBvpSCQqucRnDDucNO9+dp5/NzpUaSpgl8WuGJgiA5jHVifPIz5fPB/00W+xaKO3g
         Fh5cqYlR/i3OPgp9Xkg363lo4Xu638IseFwIyVXkz5ShQ9L+4TiMRGQ/hfArBQUA8iNQ
         uioQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rV9fUgSngJuYLKPJYzBXpaEc8AwqnkCds9m1+P3NDcA=;
        fh=Ru4+iEZ85tTCyfzOAablJ2kMZju6jCQnRi9uoREVVvw=;
        b=N0FU2c/51HM4k4XbzrkQjy5ieQ06i62VZ6YiuP0ySAyVwvpZAKMlQUqqdZPiF614+R
         b27oCPmYp37bqNwyleq7VQUN4YHNBFZHiRRdTSAUjsZer7mBHkbcaH+oJy7TuBzyhzJY
         KkZt/JwoUWFagXWLyHa5EuggFFj9BQU6J92hFAQwlkIM5tfNK1M41ixt+CWAjgPtO8o8
         pjTXohigwbskRdRp2qoaU7TO9EIEvz0+8UYBn1ej7HhJFalCcHuNJxRckT9bt4s3oDy+
         tCf0jhizInIOSwz/u0djDHXhCd1ohGD6k9fKcbJA3OyLlHnI1IjvjjxTqF6S5mBBA15b
         O0BA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035365; x=1796640165; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rV9fUgSngJuYLKPJYzBXpaEc8AwqnkCds9m1+P3NDcA=;
        b=kwnifQMcmzj7TGDO85zprXwmKkiF8qZg5wgo/ErkIDGh/IPx4BFDGV512iCFqeNix/
         0ySLeGh0dRwa/yxn1lv8yJnh52w9PwaNMpJEU8QZWYMRfjMZDYRCaAduvwjCXbRUrnF/
         Z/3DK6u5pgfVruYKYK28b14kathdFpJkSG8ZA5iRQ5v9UbV0/uBaMsrXqvFazOdqEqKx
         dBCIuPM6PWS3lGwhEPo/wzvNpw9QtnPqgt6csIkEuKPQ4HiSsAUuescxICpUZqMS4Wt1
         1nHGn/IGkwz0VnznnaQUVuuRC7dCMwkfElQvflb8eRSCLV2wkvr2pgUGL29KXwuXYIaw
         V59A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035365; x=1796640165;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rV9fUgSngJuYLKPJYzBXpaEc8AwqnkCds9m1+P3NDcA=;
        b=Gbwva9NsGukpyDr7A6jmDsK5KNdnYsAOXO+3XkXMAVl+KSP1ro5HYynjck5kojmmt7
         fNlaJXVP0rXZIUSjclJtyrZk8bEoWOn9Wx+KlYkBamyGBHXs6K/E79NUrTY4yAFcphWu
         uc4/XFxfg7ZGMA+YFKhsRL+O4ZQ/pUCR0c3wBusXTyAm7Nkb/1dC6DnVCSrFsFlKyR1k
         ajdis+SfcVJeA/EDfVW3eEa3O6ohN8uKRed78WpYaTNqmGHN4dy07VrMJbgtqstQPM4A
         uOg8shZLFjxHMh6QCTtbQ0HIORov6cB9Vl4vGSJOvUoe9tc4mAyJKAbq2e7RescBDebV
         0ROw==
X-Forwarded-Encrypted: i=1; AL+hErEQNmhAfdbtHgbuxp/avR81EuTSM2t1bI0x3UgnkNGFCBrT6BloaXqk1Sn5T5DTLTC5NKkv7A==@lists.linux.dev
X-Gm-Message-State: APuU4Z93sCk90YLmdjkQ1ZvX7bRoprDTZEIg4tcdExrRxYQ05XFHE/eM
	hYRyenGy29QEmUOLJQyGHvTXyOg/NM35tK109iilOwR12MNt3SWSh4gu7a8ebKmRoZ5zUYAKFuK
	Ip4cjHggCY8HWnJYoV94XcXDL4GKXjus=
X-Gm-Gg: AZFdTZcau7E7+kQiPN12lEftq6/cCX9FNd9DCS0xHGnBURY3freJlEEqeXf+/gm0lgy
	OBMUC3KiN+F0CcmbhjeADD93RtNKTYS8H9kg5OWWM0EAGcdQ7FgPj7v7n6GLmwL0h/VWNqffS60
	1VuUHjiTdHbV9pDPN4gNx7Ssa8LV8N/rh03U1JnaJLjeVL+aXvGITCUo/oFJXyehaFWygZHsewa
	MI0h/RFjYUupLgFq7ytYYUt1UY5P5CnPhrMLW1gaAfGddEfNbg5lD+FgTR+zKqZgGD8cf3f165T
	ZoBF3tgod3u8jkE7UhIp/OwGlaAJii1B1WjsuKNcKusc+GfTT1b8B0R7GXspRAB3RppUqNw2/Rt
	0vCJuu4AOq/qanxWvV7GOn73CuoMFYJV+OSeG/M+IxYDci6VuHb7+LsoVvyT45gnoEMM=
X-Received: by 2002:a05:690e:12ce:b0:67e:653b:313b with SMTP id
 956f58d0204a3-67e653b3aa5mr5196809d50.16.1796035365350; Mon, 30 Nov 2026
 02:42:45 -0800 (PST)
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127095119.1342988-1-a.s.protopopov@gmail.com> <aw1J154jrrktf0P_@8bytes.org>
In-Reply-To: <aw1J154jrrktf0P_@8bytes.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 11:42:33 +0100
X-Gm-Features: Aa3M54ph218UE5HEbuzfAVTauun2UI5AcuuejqbGblwFHAuCJ4sESR9GiXGfyXc
Message-ID: <CAGn_ityq1+Aj4H=zZRUrD37dfiksA_L41eQSWJJ_jucc5JDzbw@mail.gmail.com>
Subject: Re: [PATCH] iommu/apple-dart: Properly check the error
To: Joerg Roedel <joro@8bytes.org>
Cc: Sven Peter <sven@kernel.org>, Will Deacon <will@kernel.org>, Janne Grunau <j@jannau.net>, 
	Neal Gompa <neal@gompa.dev>, Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:04=E2=80=AFAM Joerg Roedel <joro@8bytes.org> wro=
te:
>
> On Fri, Nov 27, 2026 at 09:51:18AM +0000, Anton Protopopov wrote:
> > The apple_dart_device_group() function expects pci_device_group()
> > (or generic_device_group() for a non-PCI device) to return NULL on
> > failure. However, both of them return an error pointer instead of
> > NULL. The error pointer then is immediately dereferenced by the
> > iommu_group_get_iommudata() function.
> >
> > Check for an error pointer instead of NULL and return the error.
> >
> > Fixes: f0b636804c7c ("iommu/dart: Clear sid2group entry when a group is=
 freed")
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > ---
> >
> > (Found accidentally, while working on BPF stuff.)
> >
> >  drivers/iommu/apple-dart.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/iommu/apple-dart.c b/drivers/iommu/apple-dart.c
> > index d8302128b465..36ce5ac39b7b 100644
> > --- a/drivers/iommu/apple-dart.c
> > +++ b/drivers/iommu/apple-dart.c
> > @@ -981,8 +981,8 @@ static struct iommu_group *apple_dart_device_group(=
struct device *dev)
> >  #endif
> >               group =3D generic_device_group(dev);
> >
> > -     res =3D ERR_PTR(-ENOMEM);
> > -     if (!group)
> > +     res =3D group;
> > +     if (IS_ERR(group))
> >               goto out;
>
> Assigning `group` to `res` seems problematic, here is what AI found:
>
>         Return -ENOMEM when copying the DART group configuration fails =
=E2=80=94
>         /home/joro/src/iommu/linux/drivers/iommu/apple-dart.c:984-984 If =
kmemdup()
>         fails in apple_dart_device_group(), the error path drops the grou=
p reference
>         with iommu_group_put() but returns res, which now holds the group=
 pointer.
>         iommu_init_device() treats that pointer as success and stores it =
in
>         dev->iommu_group, so the probe can use a freed group. Preserve ER=
R_PTR(-ENOMEM)
>         on the copy-failure path while still propagating errors from the =
group
>         lookup.

Indeed, thanks, I will send a proper v2. Sorry for the extra noise.

>
> -Joerg
