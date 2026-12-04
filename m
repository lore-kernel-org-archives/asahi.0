Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373420;
	b=VeBw9TAVCgAB2k9FtX/lrW5Ee7yymtQnLCW4MEbXKJ3DywEg5F1oTbkzST4D9lXoC374
	 QISAaxTVD/nJhQhoYXmo04ct1lsrUkJ8X+fZep8k7MRfbsvCyRdMhNoCGFj5WzuTVn7ld
	 xy2kxBFsQexqzhGqJMpwsEs+5AYBq6CvkI+5BIeGRdkXtoqK9bpmXxA++AgvnXjdk3fzO
	 8PgsT5sdxh//fh2G+BkexHg6TieIM0Sedqc7d0Nn8uctLx8JXX6PDahphLRCGKoBcWEmf
	 13PYE9uaQ/UkRzSqdXdK/t6Zp27xTdosxk2WlBuYu4jk1DDYyx0hNvcVmsLm+5l4rZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=;
	b=eiuDvLXyOwfvB//HCmmU3HzlTHDm9yACIE/paku9WwPMSmim7uUwcttAgFU33H40LKB4
	 tBwYNo4g63T4krf1E2u7OxAdrhPP12C9TpM3RbTo76TyhadBzmHtG+Cvdb4lvCmR7n4NI
	 kiZvbPTT8Cq5SLmAZiTiQQ1mvEc6Mr4B8flswkoZEYvQJBo9oaAY3YTZd+NawmEtOJzer
	 tkJRlYpR7aZ/Y92YavQLQx93dR+JmncGFh0j0aXu94bokqxs4kVu8NQWsMghMlhvKs+7/
	 YHnFVsULRSU/dGSHG3SYrTgFc1g+WYJ0oC2iMNxxugxnNr0rYqQWWm60SkqZK2yn4+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hf1CshXP;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9C9606A697
	for <asahi@lists.linux.dev>; Fri,  4 Dec 2026 08:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E9C9606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hf1CshXP
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4085975e9.2
        for <asahi@lists.linux.dev>; Fri, 04 Dec 2026 00:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796373419; x=1796978219; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=;
        b=Hf1CshXPfHIbTP91dqW6ZR/D+HT2ywNWQbBcloSWaptuoDxbGh8DG3Hgq5L1fBtShZ
         wmDWTEdjoBJpPcOIyel3PRf6OSksaWlHD7fhzzx0AUllySo0Yf1Gf8wcxmS3Ho05UuVX
         rT1Mq7HjOP6Bnn6+8HbLVS8Ufd4ur7XfXBC566X0d0wdSRbN/MacRPelJZAHfDFyo+Ur
         G28VKcRZ3Pd39VohtBBGdUKlqxQ0Z4cTEJ1sJHMfU+2vM2m5+M+aQsu01jqby1zKZdX3
         Rri9bycMovtM4hOjUm4rSxD2pSAYQMpjH+B0lQ3u3GzqUlpMJJrgs7/XHqWx/cW5AdEq
         ohPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373419; x=1796978219;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=;
        b=mq7oewaDszvk25kdJRB4o6L9OsRawBsiB0qwWJFhpd0rKsv9wtu77p3xwmIz/IYWAk
         DrbnvIMR8BvSyhMaoJPeGV6kZ+nyotXHL+mTEdPveCUL4v4qC8tJI5cgmAvGsfl0HQzh
         3EmgGXQmOPin7ZGtbyY7s7YmmOQcz47EPMZPuxASILZBBhbsopsvVRAGcCPpZaush8on
         oTY7NS9KMz0X+xsDGk9C1mHq+HrOPtMRLDJjf4rw7rv+FpXunfa71AYPHcyjIRhFABBB
         ljHUT6VIzoVyw2j7VE7Aiid5xukeF1vDzjGoAxr0Ymo3d3l6dMTOdWoiyUwO9EIeeXJ1
         3ROg==
X-Forwarded-Encrypted: i=1; AL+hErG1bW7lxG6LRn0ynrqNO/xc7f2fR9CtF5Ff7YTujdHd32vvANW3Ayz976ahlxb0YFF8R1Vhbw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9BhQz57i1mclq3c2Vv0fhDYrsWQSxTvFqh+FhsQALNsUQWLut7
	PmPDFiKF8QZg6QxwKEAQk05fXnRfL7qMmUlZiM2nVec4bod4Nr/GldeTf+9djlYiWsI=
X-Gm-Gg: AZFdTZdFe1TycLCYWt3gVdtuH/iq2aiGE0RAsT/iAFzxgsAhK9jj4SuOFBDZDu4a1I5
	wcNH5HHjHnnj0ZxgEoYD+8bCHT5XBeChmlv0F1Cxcpqt7WTWk3zYZnN8rO1cv2FwCUmeaUPXGLE
	4hHFsI3m3s11W/iGo3/6TG4a6qNHOYvp508GrOlI3NqtP3ESyjaqS2uEZZ0v+y5d+7468Wq3Do+
	wozI6kKUCpwsN3ksOW9C9ybyazXmOu4jfuCegzIkQRh5116bswQ3Smf/XKP0xVTpHLVh/Ti9+oE
	Fj166QqlTlqdWC8E7mp6dhZo11X5PK/Hqzlt433xaq/N0SZcZIjCFDF2bnTVtVyG7LzCagTFlfA
	lL3NWrEIW1d5kcOKCnCChn/kno+rKbe76WMxviZVIR3klvN6N04/pbskt1xog8xIBG/wvqqXOal
	Q/t8TdFB9uZ/eMgc44t9SIppRJuN6NOOq9P4TPtYnS/nbE1DitoRaYE6wOfcO1B3jwXOV7dN+Ef
	F3zHfWLJfNw4xE2hT+1iud9Lr4of99fiscivYtW9ZSzHzAB0yyI0JCRir48bqGKFo+IR3+e9XdB
	E/p/UCmEbwjYwQkouD0oade6yEIcEI6Pvmh1nNiQ5zSYg4Cm9PXudH8jA0amQCLPRmLwBu7xO3t
	HKUx7ScYblBJL44WVlya9Wgnma7UTcyy/qhTj
X-Received: by 2002:a05:600d:6504:10b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bbeb8f5c3amr14296405e9.31.1796373418874;
        Fri, 04 Dec 2026 00:36:58 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe008d0c8sm148663235e9.6.2026.12.04.00.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:36:58 -0800 (PST)
Date: Fri, 4 Dec 2026 09:36:57 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jeroen Trappers <jeroen.trappers@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, sven@kernel.org, 
	j@jannau.net, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	rui.zhang@intel.com, lukasz.luba@arm.com, neal@gompa.dev, towinchenmi@gmail.com, 
	konradybcio@kernel.org, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
Message-ID: <axJ6qLFJPySgt3mT@monoceros>
References: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
 <20261204074328.3741080-3-jeroen.trappers@gmail.com>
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
	protocol="application/pgp-signature"; boundary="uemn5qygu43v35ps"
Content-Disposition: inline
In-Reply-To: <20261204074328.3741080-3-jeroen.trappers@gmail.com>


--uemn5qygu43v35ps
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
MIME-Version: 1.0

Hello,

just after replying to (implicit) v1, I found this v2. So I'm repeating
my feedback here to make it easy not to miss it.

On Fri, Dec 04, 2026 at 08:43:27AM +0100, Jeroen Trappers wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>

Please drop <linux/mod_devicetable.h>. It's not needed here as both
<linux/of.h> and <linux/platform_device.h> already provide of_device_id
in a more effective way (that is without introducing many unneeded
*_device_id and thus useless build dependencies).

I plan to drop <linux/mod_devicetable.h> soon.

Best regards
Uwe

--uemn5qygu43v35ps
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSe6UACgkQj4D7WH0S
/k5awQf/fKLZI1rQNt0/iQfSA18Nz83w3xdUGv9PSVONfAOGqri6De9g7RM15LHe
tJGsBd4ovAxL9NURvR2Crc2T3LMQKxEp/jovKMhhZyEZf9sNJRPatz8AnaR+WIRI
wDV0MFg8IkwwH4N61Ky9YzQPmu0z0sqok7RpnyillP9OUPs48STbUNAO/gVjppxm
bWSVpZvXDZzJtRNrEh1+pxb6VC75FPpynZlSG5LOZsDKJt5moJIA9FcMpgEiEOL3
NVH1zdP7uFfXM3npb/hoNzy2mdOD159re6SpoZS2IMMXMVIPXUrG/hFv/urIv5yE
CGJBdupq9x5qJ46NbYcWJk2q5135CQ==
=BwE5
-----END PGP SIGNATURE-----

--uemn5qygu43v35ps--
