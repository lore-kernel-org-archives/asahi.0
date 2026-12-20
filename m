Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774081;
	b=5nXQu0clxwvbhi6GuxEA7Wa++u/W95jTiYdtd25xGzLNGLYnpjzgu9RWMq+9RDvKCKsC
	 UIvsnO23J567ZXfPiyZiCgzhep+rvP+Gkl6EwNWYJqC0QM6UDtbV5a67x32EcjibtSXLZ
	 931095YXS3cr6b07nBaLDXAtvUzD8Hclz+oTEVeXAnXUb6zJNO3x6Z6dYr2a7d/zd5Sc7
	 iSDdjodHk838xzpgbmU8qHnT/IKBkfwDWrufsEYluJ6U3KyWxZEHtcTzEgrNjnpB7jV0L
	 7GB5814iScLHpFEB6y87tKp8HR2xSRhlqEdrzaejePb3UQITMypG5uu5CIkCq46EU8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774081;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=e09QNpTFihu9q9yVrmiiqckXR9PYRLp1ZmhPrB6CJ1k=;
	b=EScpeltINZd2Uk7biMYMMKHCmCi2JBoLYwsCY7B78O6NornHmMs/peoYvtYu6J2Uhd7U
	 auGLg6IEA/9iA88xuhqZwHo4b5+oURr6N41NMgVPWe7lsaduXKp/a0jyMUcyJXRVwlTza
	 gRh1wBe7MQKOCFugqLzNB19RfSI2mhXHM4X/1I+EI1tKMC4jGvL6/mVwGS5ynUYmnQ9/O
	 UImpUE1Exp/V+MMNoul9ptFRYIjLQZbK2ohs7xBSCI7AfhIny9m6i3Gy8Sj2d9Fp88yTE
	 A0FVYd90p5IC4s8jyLAO+Oqu29IswiGrfCQrrPMToBaj20TpN4Xx4E0LZ3m7j+DOm0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dvyhjryN;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C6B606A31A
	for <asahi@lists.linux.dev>; Sun, 20 Dec 2026 13:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dvyhjryN
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f5298ef30cso30590275ad.1
        for <asahi@lists.linux.dev>; Sun, 20 Dec 2026 05:41:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774081; x=1798378881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e09QNpTFihu9q9yVrmiiqckXR9PYRLp1ZmhPrB6CJ1k=;
        b=YCQoXAk/nCdZvEHFJhe0RqVANFOwihkUUnEIWC+ed/11BJgcKAuNLROMplyLGeeDD9
         pCEKXAfngh8BIoZXrajzTkD0rYRYGK9gAlX+vKecPnaYYYADT7uIt4TxUcDbptZoIc7e
         wsTlkQmnsXtIaGNuOLCLnNOhYA61IwzsX69Tl/oLWaOCclPp55vJu5XUpBbT30fBAnV0
         jArGmE9dL8eBpMtRQuHhOfUznMM7J/tMKa0E9JgbloH27YSxecd+HHo8XldjbPEZOotP
         PMpbXJTdVfbJ3IpMXgMX9xdjGoCrHjgKLRIXUN+lpBLDPdUBVkJZDvTVu8ClkqDaCPsy
         wtjw==
X-Gm-Message-State: AB4q+uGz7MCD3qaQ/QtqlvlY2J73zHHm91bvKfcw0vNtBginIW+Ao71G
	BDzbCO08+qw1Ijq9cuIAlATW7WiJQFl4BFVraCHoHW4uAq+vFh+AJ+LHsfZMwymq806SOhmzKGY
	nvBdShe/exeZP+vcbXRFhSUUAnPcpQ0BYsr3mk4OXw1vs3i31jLW9c8rSGIquJ02vEd2h1CpGJt
	v/5aliVWHaMsABqsxpIWsufFDKNUyWo/x4I5jITnde4LPGQmHQJhTM5qV8OOteP4Ed7Vn1TkSVe
	NJu+JWmt3DMrdx2
X-Gm-Gg: AZFdTZdE77Z0mnHufEuFfpMI9fsrvWtMGjvivY/jKeBaSqTVnBsWV3UvB4QNHhb1R1N
	KgIM6DQ22b4ZO70X6iknbrTtlbuXI8Q/Yk+U+NIuykn1dfRx2BBwhXpvwzqfNecUfucoHdh/SzK
	txQYLhtn9sQlnoXNQVlUpttN2ojei4EgqLuQaTvZJ44ybHVXLulS5aGH+nVo62eAPIictpLPCo6
	6fBUcce78l9GqYggEBePuIUVQZh0ijYz1AJIM3Bj86KfbEZngUi+mvt3zI0O2qcXOdcu/Y41VAU
	Fc9/JvV/uAXyP94KPTr78J9YftlGhdfVcp3Ylv1xxUUctrP5GWWxWBhpB9qV7akvcX0/B1MCRL8
	016P2+1KbbdOg2rQuk/ADi02I8tvGpXNXC5O5yOIlENd35PBxDCotUd7iTlE2ZwZLCpeTPTSZgO
	Ek6tGBdqGQ0+JrBTLHjgArP4J8w7b4CDsdhRyHWHo9p17iJhR/Gw==
X-Received: by 2002:a17:90b:35cc:b0:3bb:7fcd:ba59 with SMTP id 98e67ed59e1d1-3bb7fcdc51bmr454387a91.6.1797774080794;
        Sun, 20 Dec 2026 05:41:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98c53f49dsm2186952a91.3.2026.12.20.05.41.20
        for <asahi@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aad61c18cso2429902eec.0
        for <asahi@lists.linux.dev>; Sun, 20 Dec 2026 05:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774079; x=1798378879; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e09QNpTFihu9q9yVrmiiqckXR9PYRLp1ZmhPrB6CJ1k=;
        b=dvyhjryNLE7rNfQCuVAkxI95/ndp5c2HxVi9iMpv2uFc0C+D9lIwJuNWjdirEJp/Vs
         rwU3KnOZwcAmvTWaaFbvhQ6TfTjyT002zF9x7w6wkKSD+Xmk5Ccu+HqdNpCnDtpt2fbX
         +//LxCwAj3qeOvmhjXp9W23Hc/tS785qY4dLA=
X-Received: by 2002:a05:7300:6c9f:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38a9a3a7380mr6407674eec.25.1797774078808;
        Sun, 20 Dec 2026 05:41:18 -0800 (PST)
X-Received: by 2002:a05:7300:6c9f:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38a9a3a7380mr6407643eec.25.1797774078208;
        Sun, 20 Dec 2026 05:41:18 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:17 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Daniel Berlin <dberlin@dberlin.org>,
	Yureka Lilian <yureka@cyberchaos.dev>,
	Neal Gompa <neal@gompa.dev>
Subject: Re: [PATCH wireless-next v2 1/4] wifi: brcmfmac: Add support for 6 GHz chanspecs
Date: Sun, 20 Dec 2026 14:41:09 +0100
Message-ID: <20261220134112.1913270-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-1-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-1-0b38e2811716@gmail.com>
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

On Tue, 08 Dec 2026 11:05:17 +0000, Michael Reeves wrote:
> Although the AC chanspec format defines a band value for 6 GHz, the
> driver currently neither encodes nor decodes it.
>
> Extend the chanspec encoder and decoder to support the 6 GHz band,
> replacing the obsolete and unused 3 GHz definition.

The 0x4000 value matches the current WCC and BCA firmware-interface headers,
where 0x8000 is reserved for an extended 6 GHz channel format. However, the
Infineon/CYW brcmfmac tree uses a different interface: it retains 0x4000 for
3 GHz and uses 0x8000 for ordinary 6 GHz chanspecs.

This patch defines 0x4000 as the global D11AC 6 GHz value, so it is correct
for the tested BCM4388 interface but would encode the wrong band for CYW 6 GHz
firmware. Please select the chanspec format per firmware/chip interface, or
restrict this support to devices known to use the 0x4000 format.

Regards,
Arend
