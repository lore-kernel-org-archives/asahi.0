Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852841;
	b=rgN9G3AjhMCfl2TOL9S1bTSi1da1+2GhLWNZlVo+9aNaV1o2ckxGhnUXWCtHqM40X5pT
	 nD+N3lysAzZyG1a9XI+mWPXkcncFOAofm8Z/lanJdfOIYXPnB8TbHn5C45AX52mYnn68D
	 pY4Jl1odt0VOA+PA0NLPRufRVkjYXhiveB0b5F71B9qXjMKUFd3Dajye91bE6xtTjiej8
	 M8HdnzApGtpVoN/OUrEI1uywLRn7QuNtyIjT2xmktOAfFrgdMj+hnjQdj0uJxZ54FqvdO
	 Bt/iJKoWs9IcX8KU/O9x0/aZShdb0lv6p3hPhIHnltQp/mNVTfL8tWJNnj598l8+3Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852841;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ZP95XlV4XeuQ/mIMvlIRqXNioCW/TpaT5nmsg8z3cxs=;
	b=HuSraf7A2lxDnHIR30+YyP5AOx/hHMx+uw+ROBxAGlsk4tKucUBmCB6dqO7fHp3kKhVc
	 jq2Pq+GBIUcnq6UjgSGrsSMQC3WoGrGcPKsJibVfkN29v0mwPvxpRELOUJZq0Rx1XZoax
	 cNdA4w/PpIx//ty+A57cqe6spJ6ZC8QFppBJUtd//I1C1MlqxqUzym8S0p9eRqIuoNWhf
	 sV7eDcUkQCYf/D21LA5Q9I3qokvNuNl0oLc/kyzhWH/Wq61tF3hoQkuyBzQoH84TOzuX1
	 yjaMgfrRFUvcKBHh1t4FVBu/9eEgFHO1GaWl2cMW0jGmvxhiDe8NYg0jCiMeygzYCtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GIzDz3Gw;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90777606A695
	for <asahi@lists.linux.dev>; Mon, 21 Dec 2026 11:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90777606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GIzDz3Gw
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f7607efdb3so481515ad.3
        for <asahi@lists.linux.dev>; Mon, 21 Dec 2026 03:34:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852840; x=1798457640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZP95XlV4XeuQ/mIMvlIRqXNioCW/TpaT5nmsg8z3cxs=;
        b=FzOp4c3muvN1pdX/NhmCGP7Tq7BcyQ/JUcqCTArlmHbBb1ggJez0tj4ZE7EMGzQU+j
         v7WC3ZthBi1BitQPtVTeg0kW07bCX70h3mQCKJsxZooX6hjMVAnKnctLhfZDYLuAeaSC
         k1kdeJ8p7UjRARh2dY6cmDRbG5TrAlAHO5tfiGsxKUFWvxJVB2bbCWFrkqV958HUj6Ak
         u0FHVAFiisJkZH3R0audQydTDvFmODNiQq0Y19tf+0AMSB3Gl/8tbhTDifOSob5vkpJ0
         jrl1DYqfSQHQJO6KQM9NelGgTW+8zVK/WfWYsp3RYIWVPoQaf3H83cLMx1yoYg2KEm0t
         WzWg==
X-Forwarded-Encrypted: i=1; AL+hErEo3Uq922kHKjPc9q2RdC//SJEhsWx+q1zebE1cQx624XqXl6tPzr1jfkdxp6VtQAE7B72I7g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFI+RgtwWuC/KJQEhLkPKHWjWMKQ0OnN7+WZSExmnkogHeIdczZ
	GXfXKGBc4NHK0qIql91CMF4NX/90osf4ERM/WLOtiQ8WgolE63PJYWJe8IUUWBFxO1H/xhm3/OW
	1DIoLiG8PcBHe5E9PhEo4nGGOjYbJ+mXAZanH0B/QaCUn7PJ5TQ0rPHrG+shy6z3y4cmfwmGQIr
	AsHep5ddaufOGUYiwzR8+PtuuKvZ5spy9j5yflICMJIsTrniSQnnfDV/XufipGflMyew9Q6v3UZ
	SfOviRGQCuWliFK
X-Gm-Gg: AZFdTZftSxksAar2nCHg3vRDxerbjRa53Qp0rH7OEFaM+sS6DQewtUXqVpfnlzORDIB
	JgDotNM/hpW8nZlRaJuKxxqHGTEQIg9HuX1A4aAcVI/XNkIgcqPDECUyXaPmNTNRWrp6SLncmJo
	oQgALEyx5FhVxGHe1Vl1fmsySKAhS1+4GbOiiialuiuCv1MrB2HIqqrzOctRltP+9Lhc5uOJTev
	Es+eGTO59SSROHRZ/e8rA4QKorXdNvVZTPyeKPqHsh/hFh2BqmoNgyAwyCsYAnE5vPvjfSZ75Xj
	SYyoELPujHxQX2OpUAipbBidkUUsCm/bJ3NdD/QYjikaS1/Dlg2d5GH6IUzZVIcJwKw9OJCdgOx
	5pGGFfcgAlqBhHv9neDQeqFxdbbTNA8QvAwoFIwHetthHF5AxQSe9tGCeRylJrzixgB+8ziHj3D
	nXLe/sXhmVp0zhE9VNw3Re//WKmBrJxoDjlgVI699x8exHV2gPzQ==
X-Received: by 2002:a17:903:2343:b0:2f7:3a18:284c with SMTP id d9443c01a7336-2f73a182ae3mr19283365ad.37.1797852839844;
        Mon, 21 Dec 2026 03:33:59 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f75a923811sm360485ad.34.2026.12.21.03.33.59
        for <asahi@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:59 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95306fbeb58so335099385a.0
        for <asahi@lists.linux.dev>; Mon, 21 Dec 2026 03:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852838; x=1798457638; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZP95XlV4XeuQ/mIMvlIRqXNioCW/TpaT5nmsg8z3cxs=;
        b=GIzDz3GwVtErzodaOEXqS/ffhAy8adbBuMWoVsfzngbUwSOnFgzGpA7+61eREMkFaz
         hbVGjPEDQaJiaX/hDnzgcyHMCz+TkbJVU8rlz2bcZdQg+YOtoH9Bt5aYvCCTQcd/9w2O
         nrP3N6hL6PVmaDRE4b/Glu2IOLYdhFv1oWCqU=
X-Forwarded-Encrypted: i=1; AL+hErHkGXesFgS3PsA9awDq8HMoP1kryrF2rTd2Yt9KKQ2OWgF/StQ3EXF5UxePrDigRzg+7Jq92w==@lists.linux.dev
X-Received: by 2002:a05:620a:298b:b0:952:e017:382c with SMTP id af79cd13be357-952e017534dmr904516485a.26.1797852838549;
        Mon, 21 Dec 2026 03:33:58 -0800 (PST)
X-Received: by 2002:a05:620a:298b:b0:952:e017:382c with SMTP id af79cd13be357-952e017534dmr904512985a.26.1797852838142;
        Mon, 21 Dec 2026 03:33:58 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:57 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 5/5] wifi: brcmfmac: pcie: support inband device wake and deep sleep
Date: Mon, 21 Dec 2026 12:33:45 +0100
Message-ID: <20261221113346.3527575-4-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-6-dev@deq.rocks>
References: <20261127173549.29335-6-dev@deq.rocks>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Fri, 27 Nov 2026 18:35:49 +0100, Andre Eikmeyer wrote:
> On these chips, advertise inband device wake when the firmware supports
> it and the mailbox goes over the control ring. It comes on top of no
> out-of-band device wake, as in Broadcom's DHD driver.

[...]

> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../broadcom/brcm80211/brcmfmac/commonring.c  |  14 +
>  .../broadcom/brcm80211/brcmfmac/commonring.h  |   5 +
>  .../broadcom/brcm80211/brcmfmac/pcie.c        | 295 +++++++++++++++++-
>  3 files changed, 311 insertions(+), 3 deletions(-)

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
