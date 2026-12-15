Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328583;
	b=VYWBYe+X66bPAZ1r+f0ivj0IzBV83AFkuPUvrgH/QI41WmDfh+L10Gc9LQJnBa/XnOhx
	 25saNQG+vbMlSz2WoXjmOsgCWDkpuYpDw+wSnr8ypEzA0rl17zq4MrWs4nmw2NvrHWhRc
	 7XMW02NISiOwObd9S0RH8XnnE1hr2fDMNOhClVPNKHkncDs+RUQIXHzsXwiuKNiLon3zE
	 +C4pi1ob02Zez5GUbZG5EHTT0zEnU5L/dT/EN+Ti6TewzAcG9jQ4+/vwETsMmIJYove6D
	 1PNlZ2XmsV0o5czmokpbGCGypIMRXvK3HLfkJ44RqOYTR6dIX9wGkCO7zvIZpVv7kkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cZtLRe86eY/AO55U+HUMNP/0wRxUkPhh8UL+SePyv/0=;
	b=XWrTAuvOLqFKqJQPSqHi8ypbATNEcT//piHllpM5NJR6qiXPqsgetZrR3s3mbc3thnnF
	 bjebGJ9Ney6zJ0fsFuMuRRdsQd0P5NtBsY6p9OlJJr+2suTE1/pCsCeZsgmlql+8PmBUa
	 uzuGOuW1RA81nvZsAs+wSu//i7bEB3P0IWFD/QdadnpjGXPXknC1hPxMGLn+7Rg0zUKOd
	 s/HmjBuG8KNwmaF6XnpiLWop4k+raWG0Q7xoMSiMj41yigM36E5T3WD/LJYS/gHbca5OO
	 LhekhALQhxJ0Rx3By+KpFLpT2U14g9Xg7a6NS7qliON75IO08CnIHRIVcFD3ML8GpDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XU2ffhkR;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B31606A31F
	for <asahi@lists.linux.dev>; Tue, 15 Dec 2026 09:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B31606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XU2ffhkR
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so5647155e9.1
        for <asahi@lists.linux.dev>; Tue, 15 Dec 2026 01:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797328580; x=1797933380; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cZtLRe86eY/AO55U+HUMNP/0wRxUkPhh8UL+SePyv/0=;
        b=XU2ffhkRbe/CEzT6ZYAlwWTmwqlnpqAhHKlPJ3X9iWc50LtYxV9WzphKSkENyE9kR/
         UvCjB/t0eInsTUg2p44vp4D/S+zJLhs3q/YnT0aR9fn2INAVNcmFh7mUxtArExx0uWxn
         a5ltM7beb/gEXDwkY7kpQpTBl0qWcuGjJsJZaToQfoW7F/fQPOY9anxzLXL698eW2XeW
         gUlMtJLZcmG50tpwKpU7zJvNfAOKEGMAU7zn9KKmKLn8u1V10BTFZng9AwgcQfGAQDl2
         l11GCKkLFv8BegMlT+3b+GYGdamnUeOsP6cp1/7AIF5EQZhzyJ1dmvUaj1EnGpkuI074
         AYhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328580; x=1797933380;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZtLRe86eY/AO55U+HUMNP/0wRxUkPhh8UL+SePyv/0=;
        b=GkhzLS+Oab/X7jmecYu2sONZvrao3e9AGSqWXRgkfxpPx2sGwHae27D+t8GUK1tXsr
         mpmuXlNrtchJKL72nFYuBjlBeBw6yizLrClv0Jo/7IiQnYSMtPFHa273ka+5Ox50h66Q
         34D11QTSpmiM3t5nS13KD1OLDmJyB3s7bqmWpoD8hj+k+1YEzZfriGiCrFAh0bPp835+
         IYDE0g8fWXJ2FdTvNiAKqVeqzR4hz1muvHSG3w8fwctx/4NAyxrp3BN0UaMTFmF3AKuG
         taFEF6x4kGmBr/IoqxcjUvIZLLScW8x9BnuvCHj4xuyxuEiVtjeHUknmb0E/Is5SICkC
         n02w==
X-Forwarded-Encrypted: i=1; AL+hErG2ajScMX1MOfN8fu8gKFhouUyiD2wnpXJYybYOnC4bc4OWRb/70t9i/o7ieObXO8reiZjWDA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+creaKjti1FCn8A2SqMd0uyMMDYeXBrIGA4x1tocXmF63mHxwb
	B6kggLJRpkp2l6WB43QWzhMu0SPDvPF5q4b06B3JnEZhqwfjivSFBUdQTk70BBdfDsU=
X-Gm-Gg: AZFdTZf7yteLHpUKMZTR2m7mCOmW5/2cPf6Dp2ibIaquqT0uGcZEWSwlojr2NucWNQN
	qRlOYPRenj34yOnhbMX5jtUEVdcygm2iG5Ch5HizbvxTVjn9GeG6zNxb9xOf3/LhTPNOhlVhY2+
	3ic1B4SM7UNVgqSVHGDcSeOVnlHsFRz16pcHBNWFd2jigDGz/5PvYuvx5WDFqj08v8nYbjmPs2E
	PdZvbtF0QwaDkwMmQuyJbyAT5QSUtpOCpQ1k0y3HjaBjOlLhVKDimqnInA1Z8JubyigY3uYFpCy
	jDxRNdRFZ724Kqu5RmcVGVCnLOIQeuYaspiPo8JXbahRMDWv2WZdNRbhSNd+oWA5n5l16DpHs5q
	NShSjHV58bADOsnMDB4A1UVAVXsgzhk8V0EgkEcIngvo7aGED3gguIukUe68pVDZj8lRwfeBpqo
	djQLf4KF/juTmdlL6d5Nw7mwF4dW1jFGyT+widYtvHBb4iAMLsaVwyl7TpcDT+Tt72g8ajUTpee
	H+vALQDL6/o/TxOPPHrqPd71YxkCfhDvy9rA6u98MpD9Yu6fUiQQ7odengC6ejBOeeqlAqcp9fy
	LHm2DoDS7jp2Am8sZolo42LrPb5VdBJmX8UZQ0euNlLtAE3D7x0TnzTT1f7EsKqyNa1s5+3fKn3
	o6+9xdaIujIgPFFZJcWcEL/5h+yi7DCaz9RcxjA==
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bc368921aamr162845455e9.18.1797328580188;
        Tue, 15 Dec 2026 01:56:20 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm91013855e9.15.2026.12.15.01.56.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:56:19 -0800 (PST)
Date: Tue, 15 Dec 2026 10:56:17 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
	Mario Limonciello <mario.limonciello@amd.com>, "Mario Limonciello (AMD)" <superm1@kernel.org>, 
	"Yo-Jung Leo Lin (AMD)" <Leo.Lin@amd.com>, Hugo Sales <hugo@hsal.es>, Wentao Liang <vulab@iscas.ac.cn>, 
	Zhigang Luo <Zhigang.Luo@amd.com>, Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>, 
	amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	Marcus Folkesson <marcus.folkesson@gmail.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	David Lechner <david@lechnology.com>, Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>, 
	Alex Lanzano <lanzano.alex@gmail.com>, LiangCheng Wang <zaq14760@gmail.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Dave Airlie <airlied@redhat.com>, 
	Jani Nikula <jani.nikula@intel.com>, Kees Cook <kees+treewide@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
	Linus Walleij <linusw@kernel.org>, Jagan Teki <jagan@amarulasolutions.com>, 
	Iker Pedrosa <ikerpedrosam@gmail.com>, Lyude Paul <lyude@redhat.com>, 
	Danilo Krummrich <dakr@kernel.org>, nouveau@lists.freedesktop.org, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>, =?utf-8?B?TWHDrXJh?= Canal <mcanal@igalia.com>, 
	Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Jocelyn Falempe <jfalempe@redhat.com>, 
	Yongbang Shi <shiyongbang@huawei.com>, Tian Tao <tiantao6@hisilicon.com>, 
	Xinwei Kong <kong.kongxinwei@hisilicon.com>, Sasha Finkelstein <k@chaosmail.tech>, 
	Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, asahi@lists.linux.dev, 
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
	linux-riscv@lists.infradead.org, etnaviv@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
	intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
	imagination@lists.freedesktop.org, linux-mips@vger.kernel.org, lima@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org, virtualization@lists.linux.dev, 
	spice-devel@lists.freedesktop.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org
Subject: Re: [PATCH v1 0/9] drm: Improvements around device-id arrays
Message-ID: <ayEMMoFKaPA4fFuW@monoceros>
References: <cover.1795002467.git.ukleinek@kernel.org>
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
	protocol="application/pgp-signature"; boundary="6wmesjc76ke5t6xp"
Content-Disposition: inline
In-Reply-To: <cover.1795002467.git.ukleinek@kernel.org>


--6wmesjc76ke5t6xp
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 0/9] drm: Improvements around device-id arrays
MIME-Version: 1.0

Hello,

On Wed, Nov 18, 2026 at 01:08:07PM +0100, Uwe Kleine-K=F6nig wrote:
> the motivation for this series is the wish to replace .driver_data in
> various *_device_id structs by an anonymous union. See
> https://lore.kernel.org/all/cover.1780048925.git.u.kleine-koenig@baylibre=
=2Ecom/
> for the idea behind that and the added benefit.
>=20
> This bases on top of yesterday's next. (Note:
> https://lore.kernel.org/all/cover.1794469153.git.u.kleine-koenig@baylibre=
=2Ecom/
> is also needed for my quest, but this is orthogonal to this series.)
>=20
> I didn't split the patches per driver or maintainer team, and I hope I
> don't need to because that is quite some effort for very little gain.
> I'm happy to provide a stable branch for the unsplit series if desired.
> For that I'd rebase on top of v7.4-rc1 in the hope that there aren't too
> many changes that were introduced after that point that need adaption
> here.
>=20
> All but the last patch is necessary to progress with the quest pointed
> out above. If you consider the last patch churn, that's fine for me,
> just drop it then.
>=20
> I didn't add everyone to Cc: who was emitted by get_maintainer.pl to not
> trigger mail server limits. Even only keeping maintainers and lists was t=
oo
> much.

I got mostly positive feedback for this series, only some concerns about
patch #9 that I don't care about much (the patch, not the concerns) and
which also isn't needed for my quest described above. What is the
maintainer opinion here? Should these go in all together? Or should I
prod the respective submaintainer given that the patches #1 - #8 have no
interdependencies? Would you prefer a pull-request?

The series isn't applicable to next-20261214, due to commit
86808ff9b455 ("drm/panel: ilitek-ili9881c: add Mingjun MJ070BI30IA2").
The conflict is simple to resolve:

diff --cc drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
index 0854c4cf7ebd,bdbe1fe9c879..000000000000
--- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
+++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
@@@ -3145,9 -2924,8 +3145,9 @@@ static const struct of_device_id ili988
  	{ .compatible =3D "wanchanglong,w552946aba", .data =3D &w552946aba_desc =
},
  	{ .compatible =3D "waveshare,7.0-dsi-touch-a", .data =3D &waveshare_7inc=
h_a_desc },
  	{ .compatible =3D "ampire,am8001280g", .data =3D &am8001280g_desc },
 +	{ .compatible =3D "mingjun,mj070bi30ia2", .data =3D &mj070bi30ia2_desc },
- 	{ .compatible =3D "raspberrypi,dsi-5inch", &rpi_5inch_desc },
- 	{ .compatible =3D "raspberrypi,dsi-7inch", &rpi_7inch_desc },
+ 	{ .compatible =3D "raspberrypi,dsi-5inch", .data =3D &rpi_5inch_desc },
+ 	{ .compatible =3D "raspberrypi,dsi-7inch", .data =3D &rpi_7inch_desc },
  	{ }
  };
  MODULE_DEVICE_TABLE(of, ili9881c_of_match);

Should I resend?

Best regards
Uwe

--6wmesjc76ke5t6xp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmshDr8ACgkQj4D7WH0S
/k6dIQf/dqWzmDeji8JGZBvyjBa4oTxO1dVRYHJLIBq2+K71lQ11B3wfKHoSHWLU
89Eop+UNFSjGDW1yJPWMBtPDFDvyrJEZCdGkEbc6ho5rs+LFQz/ouBzgUrhSoBzt
n1fq9qNS6KoGD0M3Q4+9rWm7/io9jmhQM62qEZuBIOugDdoOPPN/GdYDX04VAYMp
NqlV8tBh00aUGjn4++UFXPboedKuk/Lc21fYDBr96+URWiFQn0g4KoUeUU9Qhyfp
m0Es/A21O36hxMxPjL4ihctWe2oiBP1szPl7BEuUhWmFlS441V0nvI/8poJs1auj
Ct9cPMsWIsbZpnCWKv3TSrkkMQhM8g==
=0HY4
-----END PGP SIGNATURE-----

--6wmesjc76ke5t6xp--
