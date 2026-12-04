Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372672;
	b=g9fyFH+V6xHnE7dCteh4Xkl4hBYs8V3hwp0i3xLk5CHgEphn7HhVtN/spDPd2vjwJliF
	 ztqEiUrFOK0UnoK5sYqh8R67FbnZ2a6hRsaWPwJyuELIo7tYBcx+vYd1LDg4MwrQpdGkc
	 pdmSR96u9cTI7MKNaM19vS8szl+twmliMgHFf0Xai8wwrtoNX8+Qh8Xz3LXAz+J1hjwZ0
	 pkPfMnd4e4dj+wQdzrXNkPiEMBUCP4JBhvvY08DHWNkUcQUG6SV039G2WVyf88Fz4/prt
	 7zyRCByFuaScn6zQDGzrA4RedBIIT5xI5NS6zq3CVYogGmKima1rFpbOhAl+7cbZPYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=;
	b=Ck1TpKMDyzzFPPARKa1UWCvB732a2fkZnknDjt7trcI/KB4hsTAOltNaoZqYdS6p5hzP
	 x6ibYH6PMBgO4wFXOr6neV789fnv1mJbM7NXO/G+atOeRXRNp/rJyrSYJDUpEQkHCXEuG
	 aJFli4HFlhDQ4jaFaMSq1ZdEltpI+nr5bglccuJtWaz9pcf49W6dDRSldyAXFTPpaUWU+
	 cvk2DmoxIdy1AUE1PiLA99Sa4vDXavaJeesJsM6ltUWQIn7MWfPHSRdaQTpBqKKW/CAlK
	 y2lVbmUB5g4WA7IfC42x5k0J5AdXtP+wD6frKeTSSIXoQBYqufQaSljeBnBQewQnW8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TzDwrc6E;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E7C606A32D
	for <asahi@lists.linux.dev>; Fri,  4 Dec 2026 08:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7E7C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TzDwrc6E
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb549so510529f8f.1
        for <asahi@lists.linux.dev>; Fri, 04 Dec 2026 00:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796372670; x=1796977470; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=;
        b=TzDwrc6E00fUy5NErfp5Sbf3mNCAhcGgUBEcBtq3ATFfFISAAHdeMDzt8rJHV7RuRN
         XU1dJVlu1zaMnqfn5nqK4aaLyl/a0ByjVe3Fl+BJSsD6HlO0OKlmpiBX4VM/yJKbTyFo
         qOILP2iK0bVjCdv1iXXiO8oUthJaUJxOrLg8GagJYQo4HGBVzjUd6JGtjk80HTpCF1oM
         NEE56hRPDyqfJx88dG5pDiaV1XiZgZQahgZvYjmp8fbSVfg6IHS+lnNYai/IpMjNgOIQ
         JSeh5TkKIBkk1INw+OlGUiCyKC/EDNUdNyXdgaknFs5sVF22DaAjsmbEAPucV/QCqySa
         LbAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372670; x=1796977470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=;
        b=ANUkIX15OYCmx/6pmhra6OBZMMIQx8JrmGUvfYWYe9CUIfUlKEFscmooBrUFJnSYPI
         nOqYFBnzT3O1dnnfgO9LWq21dXZwuXAiBRhiIkprz6u2sJUgkEXBTc/sZFWnNuyYmaRG
         xmtI27OOm/6wpIkiMR3HuVPL9JDfkZ1AmASJxkHm78UKdsmhq2SfAZb8CvjRA1hzhVUR
         RoeuQoiumQUoIAVcRqhR67rdV4LlkYk0qliJJyUAyYlFM/yNxtqkOXcFYx6w9pMuSTfQ
         pI3H7x85DRPCgDBlZjutbq/kZhsngfHd6kXYWVwbwR2QDEkXR2tla24jo7+8ENgEExD6
         XbdQ==
X-Forwarded-Encrypted: i=1; AL+hErFGM8jwAoWsXYhn7JUY5cSLaiyuJpMPnJTAnPOq8Em6fWPq3NYmShQX/kZSL0Nh7oWju1ChYg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8IgvTOAzgeLvPx94TIrpoytgKyP47TAE08ac7M5ZMDQfAeCMrD
	s3d2aM9tNlzAzQ9IhLJyLvz8ESSMrQPzgrtfsf42JxGFFgH+OmFrIuv3zJgNJsnifNw=
X-Gm-Gg: AZFdTZci/JQ4WY5Cjj/bhlgRzKtneiMG4jCMkVJGtLf3I5SAmoHoNaUDGUQGR+kPDOc
	d7t4rMNAXASQ5NSl2/7lZ7f425TO8WywWuL2F6g7anuvyaY4PRxQpAyBNQbCnoAQy5J46gW14MG
	8+fxa7UcSEAaXujHU27q149x82st/mpAgGEeg+PnG4drWI8iI7t0fwG5SdhC9zn9vTlT8Q3XN6H
	yAHt3y1dkHYaUMmDZuBtvCiyDfGOjqG/tXTPJYVyudBbU5dfExLfXQwmJbvAkBDuTT+3+TSyv83
	RZ9HIVfVc+CfWjx6eRRqrKR+atezRslPN44ir4tiMRBioGZRt0YEDH/tkmCCnJJRJ5Iw+hRgNOh
	xCJxYsArryxdiIu+EkiSSTfmX4d+7nveXftVxzKzkfHkj5dMK6ARC5UmQn8RIcd4XuRLmflhOMa
	XV0sUWYB51WGPMWoGCubdPFY1CqE8zA1EnhKAhWiOvq/3+w1obUsyIVmO+UcZiELOhMYS/2fVdd
	HoRwpr9cV23L2VZS/D7xj0Y8PIDIxEopQ4ddX/V4KmBhDKuaxqtis5y5GfCTBOvZqbauJNueVEX
	ddEE84wNE0rT5TICxkHNPcafD2EYzM/SCH4Wq4ryb7xKxUHjGHGbU3dhyTRSPWBVF1iIdgE8JKv
	XjvjztINURuvkkdOd
X-Received: by 2002:a05:6000:2085:b0:4ce:a6cc:18d2 with SMTP id ffacd0b85a97d-4d1e89e596amr2367381f8f.10.1796372670309;
        Fri, 04 Dec 2026 00:24:30 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d174c08b17sm3774617f8f.54.2026.12.04.00.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:24:29 -0800 (PST)
Date: Fri, 4 Dec 2026 09:24:28 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jeroen Trappers <jeroen.trappers@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, sven@kernel.org, 
	j@jannau.net, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	rui.zhang@intel.com, lukasz.luba@arm.com, neal@gompa.dev, towinchenmi@gmail.com, 
	konradybcio@kernel.org, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
Message-ID: <axJ0k6zQhVmXox2r@monoceros>
References: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
 <20261203155600.3911447-3-jeroen.trappers@gmail.com>
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xyg5tsfxxgccy5le"
Content-Disposition: inline
In-Reply-To: <20261203155600.3911447-3-jeroen.trappers@gmail.com>


--xyg5tsfxxgccy5le
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 04:55:59PM +0100, Jeroen Trappers wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. That pulls in many
definitions your driver doesn't need and thus introduces many unneeded
dependencies.

Please drop <linux/mod_devicetable.h>, <linux/platform_device.h> already
gives you of_device_id, so there is no need for a replacement.

Best regards
Uwe

--xyg5tsfxxgccy5le
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSeLgACgkQj4D7WH0S
/k5hUQgAqA5lHv9o26mLcA1lUsH5u30KQmIox7Nj+/j6Nt+0XkI+WkoqyOGU8AUa
eI/VeUIh0mOkxu63YOn18mFK7bFNVur99CZIVSlxRtEIMkK2JOU6ZdTnhdNmOPJi
xu+G1ApPs8swAKfQiaewl1B/ESlpv4DNnkQoe5R4WimZbVTvEAVng5/c3peifNIG
pcfu24C6Nkozo2rKNyhjHwXv5xhrJYZIYt+b18jWjoItGgKUVSUx4QsskmUeU73x
A/TdjN+GmrOdY25++tERVf0ccVaMu9J+ar2TJTTuLPt26FQTFktW0uMANUDTrkWp
1dfeURSISTP3Lc0Wnw3c3LvnErAR5w==
=JyQh
-----END PGP SIGNATURE-----

--xyg5tsfxxgccy5le--
