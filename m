Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796747989;
	b=H1dbCOCKtdEBpptOKrvfJ63wGYv2s/ctKG2V3D7KRf4eM1ws8DIuimYnDPsXVoE8v3Py
	 6+buRDmaKHThaCEDpPi8Y+Uq7vK5RjbF9d226UYTuKw+OxMDTLrP51+y8MSCUDgLlogOm
	 qzmjOkVZ8ZhisWj/kYgJDvR66KBmpP06bO2RIpui/Q74/WEpOmeDqQqh4sVGQxy1XIr1e
	 dyL18UtihygnMMhoLTCH6VAb2W6iCQJ4em5m93/yHrcaSFZnz2kFfpA5qc2nEidulO9cS
	 QWiOI2tCHVyvP7ropl/JqcgGEajz5mXQ5RISn4DYmSz65OD3qUpVPg3Yt9RZSKH+0lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
	b=TjvKf1mFSTY4xxQOHBzkinrr1QD6LpB2lnE6VLREyw/gF47MBCDwjvpG/D7ZQop2QAJl
	 VbpufaDtx2avOZgX2QYcays4AIa/32RV4H/fnhNr6yEN7xMzSY1XK3AVaqwqrXc1Ln1jL
	 3EN8OqpnTtVDRWTlTWMm9Ep+i5j5t9gyKczAsf3jdwfPg2sez6ad2rqkGEEDkgQaZmnWi
	 PBNSFReEeOUnN2+MhXqvM8h+VeZuie6QDNoy7/0MpMJSWKGtlPTE+QpQhSfD1lv+nVxU4
	 /s/0Fcj7D6vjoDWchNxf+DJIPH9dw2Nm7x9AaA/q5OFeo+R4sTnFE7qohxu8r2y1SjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQH1ajtw;
	arc=fail smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BDB606A32D
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 16:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07BDB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQH1ajtw
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-68025ff7ea2so4795d50.2
        for <asahi@lists.linux.dev>; Tue, 08 Dec 2026 08:39:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747988; cv=none;
        d=google.com; s=arc-20260327;
        b=JqUhNU8DG+yg64hsszMyD4WY90UtZsWow6vka2vJ7UMFW+deoCNaMdeYv7pGhO0Zb3
         mRVBC+RIarLu8NeMpfYcStZPR1IpoYqhy+hXkmpcxIgDWGMGvlACCZVJkYPzSukdAPOr
         5od+Ymx/JzRdsOBZTpjtljhiqzJyq4KCbzYgYFwYhExIBvAkmS1OHeJHaRE48Hsq8+i4
         SHKgv6R6l0bAF9TxRZbbs7TNDLv9YZ7LRVEIZ8n1hcvPamIoJRQfoonJiLqcRf9dSXrm
         UHETeDeA4E+TCk36pOffgJrZPxdaWfwkN3L3MalQr/77qTUdiqKnDzqi9B8fE7FPZPoB
         DvVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
        fh=hblDBH03O8acmsVBFTz0RxPYKeJ2OIv1o7auiBKDx84=;
        b=Z58VdscbIB0dLu+3HW5HqSeIaSt7G8UgQMmq07OjB9d5d/0tqMAbEB6wXAtSKgg09h
         TEnclNJWsGTxjLAbYLlfkI6rDo/eO0fz4hwH+O/iNAI6kSsgI+vp1yJwnFh2pQfOAF9R
         GrL/moRsLVIMVhKIkX1caLaJYNKW2Li/QkKiZyHTdnORgKrFE/TCOHZYzXT/8va4ebns
         CxFx5ylSqHYVGlidU54kTDVVZrlgmMLRQ2Df1yDZDtvJw8DXsYrQVsih+7CuBibDj3MZ
         IZ56unvEdERej1NNoNoB0eD97yCAeQdZlSFgCFt1DGjFfBFRILAik4g7Dw8dHAqjTRoR
         kSSQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747988; x=1797352788; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
        b=KQH1ajtwi1pjf8Qa0kyJckaxiCyIz1yg/0BMGVJFoSgXjIGid2bstjTBo54GMrP4sq
         dAGfVaWHA+xXqPuQagSFHbZtvknrinsgZ/NlRLmtD5D2C4ivnxfPbb1hNXK8THbFMqGE
         MpsXICI5l157MUN7pqEE09eQHDXbrTIo8aZOYBvDDhcSXrVQqfUlyGEgOEg8H7BqXthJ
         tCRawvlaQ3yjahetQEA6iMAzF7zWI/qq/CQThGxtHVdRV0YFXi28X0BN8vJuIXbOEMgE
         3x/qOLOV6KrNVJgVv+5u9l00a3owE8NtVwtmyk/8EF8fB6s/3foft7CasYthgP/46JEE
         qTlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747988; x=1797352788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
        b=EfDqbqIJpnkVTVRm6Dh9KpcrD9D3AHtndrDOBxsw583JMnFpv36t2NGXMlnKfh+wvR
         Ldls6nRL19lJSRZCyBbxlT8Q8jLgcnh3+GC5/oGRKtdiHRvtyNyG3TZ7lVoYF4r0ZTfs
         1oemxyjoojRmSxE8pGIWzTlCNRnye8FzM4V0SaQRbMWCAm/J2SnwVIl7l1SPXglkqxFK
         O0QKG12N4HuWa9Z1F/vCpWmIrLqEXEiDNaxMyoLZIXAGebcmvxIS2bnZ2igFDFEPx4JJ
         cIhVfsuZ6a5ZC8cSLp3hkvVnc9vIAU4tPnfmVSbpOxZ85WXNkUiqTonPeD8T6ilQNocE
         1UMw==
X-Forwarded-Encrypted: i=1; AL+hErEYsxdnSg+VhYpPUdA7dBd3DoalUWFWVVHZhCxQdW73OKQ/bv6JyjlMBkwhP6KGuQ+qJ8OwgQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEbZdmoNwZiRqfcbmvYUnShoD9idhw1I3AjxLoJ2SUAgC7U0ZzW
	0sofvlSrzSFs4pX0HN2blnmCAAF8hPOyw0PmGmAz4pcf7kEDVZAHkGs/5PLkjtMWd8NUrWYdXja
	6cYrXYdsB35QsygfBlUFsaKja4zIczEQ=
X-Gm-Gg: AZFdTZeQ8Um7w/bUY38XaAL7QqtOkfeElvM/ZzM8USsYnom7yr6GoFLPqJJ+aCksdgY
	CIc4FqJ8thdnqLj1IwulHxy59mBo8i6NQ86i0uDcjJL8ZaGboTr4ITqIVikwSR5VevjytpA6247
	KC++DUuJzRm7qkS7dGMk5/fzwpHfean2bRo1Gpt6LAkOwDHN06wqkBj4xVgEwy1MjjYhq+cI08w
	fAdE8F14s2mMl6rodRURPlOIFb2y3/w8I3PtOE7KIifMqgcxAqKAjEPBG0/DIEDmkvc9U9apv9V
	AgphznCOGKHjsJpz2IRxwZ6L1aRyUbRZmUhbVI+dBG3fGvA0J6quRwYCq9zbozybvDkzuw4OQEg
	0iYdY2GV/790H3fylw6F/B+obmlwkXmVUkracdAQxFJTo+Ie9IviiJgeos1J1NoD58L7yC9+EXa
	0p6VN1w/6Z9jEKHD0YBV0QT+o1Wp2CLLfEclO6XAlgVtDtNmI0xyNtbune
X-Received: by 2002:a05:690e:c81:b0:67d:c37d:331e with SMTP id
 956f58d0204a3-67f724cb681mr5276219d50.119.1796747987892; Tue, 08 Dec 2026
 08:39:47 -0800 (PST)
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208114537.148960-1-dev@deq.rocks> <CABBYNZKeaFbpbnMER7DhwRLEk3sAJ-7bME86JHPhtuZrEh19eQ@mail.gmail.com>
 <AD0424DA-599B-4B64-9A8E-058CB009E37B@deq.rocks>
In-Reply-To: <AD0424DA-599B-4B64-9A8E-058CB009E37B@deq.rocks>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 11:39:34 -0500
X-Gm-Features: Aa3M54oQHuKU0cLuGCMZFHMd-oBpSzqXXRDVd_g3iDof8lgiZfMehe3TjsdIRAA
Message-ID: <CABBYNZK_8iKesVQ5ZdxYigOKVLiL2yaRq2GeOL+P0n1vwka=kQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
To: DeQ <dev@deq.rocks>
Cc: sven@kernel.org, marcel@holtmann.org, j@jannau.net, neal@gompa.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Raymond Berger <ray.berger@archive.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Tue, Dec 8, 2026 at 11:28=E2=80=AFAM DeQ <dev@deq.rocks> wrote:
>
> > Sashiko flagged several problems with this set
>
> Hi Luiz,
>
> I am pretty sure we can ignore this mostly
> as Sachiko has no idea about the particularities
> of T2 Macs. Like hibernation will never work on these
> because of the T2 Bridge etc. Not sure about one
> or two things it points out though. Will
> check.

That is fair point, but you should address it with code comments so
nobody attempts to fix them later since sashiko will record them as
bugs if I merge without addressing them. Also, typically I only agree
to ignore low-severity issues; you must try to clear everything else
with Sashiko.

--=20
Luiz Augusto von Dentz
