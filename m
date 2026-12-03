Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295277;
	b=qQFprYaVBGzKAVE0HXB195B3/RPHY9joTGggQc+C+WI9raetDDmoh8uyh2YUsdhbLXu/
	 Ue9BtawAjzKsOWlqNCtXBVczBX+1CXEf43qfJs8Mn9XpXFx9GsAcvCVZA/Q7mYDJSJOD6
	 LxhaXpi9G9S7Rbmr28ySZY9F/oyHyCNnTXBcAeRX7Q1k0rODJ7Am/q9UkZfCFbhtRUgSh
	 hdA8wQ81b9HJn0KsS8tMKMYU4yLrecB3ep9dQd9fs1DYwDjAXHRa+jwiD7yoRuSxaqi7W
	 gUqSu7nulZIuTJvHtNhNI7GzsK8P11GMY5cAcGHUriA7XRNaX3U05vv7hGCokw/GFgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295277;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5ycgFY1oSBQ4YSDS2wiAEES37p01/RgkcDVX3UeEcGI=;
	b=Wv7iGwv+Uhc4bD7fdUNCfkblXk1JmFIKQ59VYscaeeQ+Bu8YmATWIKgWTJ3m3dgGtX1s
	 TQGmbtQ8jxT886GUNnjTRGhoO6bFBgwqokROIg0zOqKd/EGmdiJzztmD/Dl5Wb4Sm9WVd
	 eZUd8WSxAOwMc9uv+by1OfVtPgbBIExv+qlIEp3bn/qJcogrbxJ7UeGbbNyCSkxvvKqf2
	 HLsLrpBnbtPIPwRmB3VXVCR+mEzSQfoqkerkjB6+2lFX2cEtjl6Jwlk0gJTTU4CVqygD5
	 jl58ofAo+qGX4JRj0G6Y++UaQzrhGBB60pJByePuj0sjMPigN02LY0eqsPK5GNk7YEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=rn4N7rIU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=iy0yv76M;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA026606A322
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 10:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA026606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=rn4N7rIU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=iy0yv76M
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 068F71400198
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 05:54:36 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 05:54:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796295275; x=1796381675; bh=5ycgFY1oSB
	Q4YSDS2wiAEES37p01/RgkcDVX3UeEcGI=; b=rn4N7rIUkJi7crtvzehVNP4+cf
	bDCx/L+weX7PrbT3IhBAgZX+uE+X6PR5sYUPUZJbgVHoie37EGvNCU1xot3TdgDd
	6cjSnI53Gskgc3vo5aBOq57TeGoMJYQYTbfGoOM7AM094cSTIvVO9tNkYKqKn4ZV
	mJiSxxWIEYP+gK39MQeUym6jdfNuiRMnl/iVJXilkfXl5i7UG2eYKkAn55OxNxiy
	opd0ua4XzLdk9YBi5vkS39d6V8JtUazi/Ey0s9F8i+d4uRg+3TlFSAzaOMJmWvtZ
	ZiwRUT+oD/ihfL8WZfjEDTLXKbp1CRH1s+omuytd+yBJdkYmfHhL+fH03iUw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796295275; x=1796381675; bh=5ycgFY1oSBQ4YSDS2wiAEES37p01/RgkcDV
	X3UeEcGI=; b=iy0yv76MRCmBfHtSHDeRszMzd7gzeSjkQmJX4n2eAC+Z2yPfEzB
	YFHT4+ahmvweXX9XDpf4PKJUyisVO665Epsua9dWBD/Caj165+kMvNip1e8iEjba
	i6SUwypSue94df/K0jLeTVJZzz6C5XkQoHvQK7yKU7ypc4cuhqI/DKXwC7ttrvnL
	TVmN6uGBvJuaKcNVKmSUZ6AgPHLQ/a8IMgqFvohosOO7B1IjeTLV1L6FMnoijqod
	rlZHoPwWfaENDZcHIpRSYA/jEH4QtJw0Doriy2iqciNZFUmuOZ/VcmZhBslmlc9h
	KQcIOZF0tJLJXbK4r67wefGpTgcHMNkbbFg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796295275; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PGFzYWhpQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm2:rsa-sha256:0ixp+H+S28SABun0fTRggFmHKyrZxXb4HQ+9j3cNW4nFwFd
	7oaptaYqmHKodh7sLd2SY5I/CZQUqNZrXX0wI+iEeYCOfoEyJvXJA/nP7KXt1kJE
	mI8IaAp38DYvLlTT3TADKu/VQDRmwbFVU3IOxawufbwmnJ/IhLtdUlFF5L35+9e+
	fVaBOYXTQJgN7HQGzHhFkIAuzwruWDO6lfVce01bbSf4UEAivnGocx7TIqKYKkeQ
	WoyUV4J4UQitC6vIWBlmSe0Lofj2kZuD7rO5FlGQnmtyMUre+BKgqoiwhlbPzoUC
	Wwl2mHbFGk0PaiVPBqWJRmnU+Fnys9GN6LuTj7A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:adiyk8icgfxATqqSePMmw8uuMVKOPisE3myNkboLgLo=:fh9/sESMI3snlbEEgMAY0GDFgSAUzO5EZRX1EulaxXI=;
X-ME-Sender: <xms:a0oRa2ZJCAG-OzqCEEhL0i8PeLZe29Z10-yJ81ly38SkMtmVFTaN1w>
    <xme:a0oRa48jn55lYnPhD6GbWwbCRJslhxuvryn1RwnW1OZbV3l4tSG3NxmxkHV8oJbAV
    9wuC3gNrPl3xR3VK0HwXsNOkZS2zC7fO_h6Cs9xjWLCP2xNzX0eHdy1>
X-ME-Received: <xmr:a0oRa1QxBDC_BFXSxFVgKLC2puLVa4eAyFaXKvxx-2Zuw8lN6c7E8XyT7nyp-B3P-nf_dDdL7ri-R-DH_32L03mT46BeU7N55bo>
X-ME-Proxy-Cause: dmFkZTFdz/CRq9vEV1LZN8niZdthrK6zBTUd7iQzZLJXjHycERV9wqH8Cnul3Jai+n73Tb
    gtb6Mj459Fl7IX4Qsz+jVbWIWnD2XkgzRj+XzPGyiKJEGUC7IGmBEsw/KI0vepgRmTn5Q/
    s2BB9PNUhUwqLM5pmmmQDG+32UOXhi6Zz1KWvyznnKBv9+cU8N9xS3ZsRFg+h2ant470ce
    LTpdjm6PHVxoZjgu2MLTHGY+UeA/ssqFVyfa4SaduO4Ot8WzVEA/5Yf5f5gQb617bYAlBj
    G4NiIW6iqapF+ct40iT3UqAh+R8PnNazx85E1mFxwbEDRLbkqai41SMm/Z33Hx5jYTUHMX
    PLJve1S5wK4CtetSXvP5UlSfRVJhP8ySWW7vPdX1XEA1NWQ1b5SIDhR1McFrSQj1bgGZ/E
    ol22M37AAEGt5ClDINwRsdU/q7AXZqXidYnbOPYaRoxcNYkJ5++q/0DMZ8/0HpNYcxsYz2
    vXXR9z6C+l5Z7eewJwPnta9qH0hgU4jeyc8uEOgooaT22jwnqFKGSB3yVzbEG2r4m67Hme
    0sTwOWc5041MzTBOE3934IDk5JMnCcHZdlz02SD+NFjodcajBqDSUGQ9bJs7k4d7ZPB8ki
    BHXfWm2NPzoqtSfMehELio1mqT2AaAVmfxd2rcFcxrkPFScQ2AfixKBD0WQg
X-ME-Proxy: <xmx:a0oRa7L4ashsPi-JvFkD3GejGToIPo4WMbV5bYrrRpkGE0vmsCAz2Q>
    <xmx:a0oRa_Rgz1PrXu89l4aQoaWBHVGMPonDpLXwtD-WfQv9zNZnwpTHYg>
    <xmx:a0oRa7KUjICszxAzrQAv1Hbjl_kpEmjMEZaWu9e8dCVe1ENzm-h2mg>
    <xmx:a0oRa6_bUSYaGwMqDhvaIIaN9tNAGwhnXSa9HJMf-OxHDtPjg5riAQ>
    <xmx:a0oRa2XPJoz01M-9_SF6erIkgLu5l_gdu7vA06C4d7vwgvuErQ_jPtEi>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 05:54:34 -0500 (EST)
Date: Thu, 3 Dec 2026 11:54:33 +0100
From: Janne Grunau <j@jannau.net>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Thorsten Blum <blum@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Dmitry Baryshkov <lumag@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Nick Chan <towinchenmi@gmail.com>, dri-devel@lists.freedesktop.org,
	asahi@lists.linux.dev
Subject: Re: [PATCH] drm/panel: summit: Reject out-of-range max brightness
 values
Message-ID: <20261203105433.GA6047@robin.jannau.net>
References: <20261127131258.682952-2-blum@kernel.org>
 <7fb2fe74-bcc7-45f6-9457-bf440b91ad19@linaro.org>
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <7fb2fe74-bcc7-45f6-9457-bf440b91ad19@linaro.org>

On Thu, Dec 03, 2026 at 11:31:54AM +0100, Neil Armstrong wrote:
> On 11/27/26 14:12, Thorsten Blum wrote:
> > device_property_read_u32() reads the "max-brightness" property directly
> > into the signed int max_brightness field. Therefore, values above
> > INT_MAX are interpreted as negative.
> > 
> > Read the property into a temporary u32 and validate it before assigning
> > it to the signed max_brightness field.
> > 
> > Values above INT_MAX now cause probe to fail with -EINVAL instead of
> > registering a backlight with a negative maximum brightness.
> > 
> > Fixes: 40115947b59f ("drm: panel: Add a panel driver for the Summit display")
> > Signed-off-by: Thorsten Blum <blum@kernel.org>
> > ---
> > Found by code inspection and compile-tested only.
> > 
> >   drivers/gpu/drm/panel/panel-summit.c | 9 ++++++++-
> >   1 file changed, 8 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/gpu/drm/panel/panel-summit.c b/drivers/gpu/drm/panel/panel-summit.c
> > index 84435be52424..2d6fb9e08ddb 100644
> > --- a/drivers/gpu/drm/panel/panel-summit.c
> > +++ b/drivers/gpu/drm/panel/panel-summit.c
> > @@ -1,6 +1,7 @@
> >   // SPDX-License-Identifier: GPL-2.0-only
> >   
> >   #include <linux/backlight.h>
> > +#include <linux/limits.h>
> >   #include <linux/property.h>
> >   #include <drm/drm_device.h>
> >   #include <drm/drm_mipi_dsi.h>
> > @@ -67,6 +68,7 @@ static int summit_probe(struct mipi_dsi_device *dsi)
> >   	struct backlight_properties props = { 0 };
> >   	struct device *dev = &dsi->dev;
> >   	struct summit_data *s_data;
> > +	u32 max_brightness;
> >   	int ret;
> >   
> >   	s_data = devm_drm_panel_alloc(dev, struct summit_data, panel,
> > @@ -78,9 +80,14 @@ static int summit_probe(struct mipi_dsi_device *dsi)
> >   	mipi_dsi_set_drvdata(dsi, s_data);
> >   	s_data->dsi = dsi;
> >   
> > -	ret = device_property_read_u32(dev, "max-brightness", &props.max_brightness);
> > +	ret = device_property_read_u32(dev, "max-brightness", &max_brightness);
> >   	if (ret)
> >   		return ret;
> > +
> > +	if (max_brightness > INT_MAX)
> > +		return dev_err_probe(dev, -EINVAL, "Invalid maximum brightness: %u\n",
> > +				     max_brightness);
> > +	props.max_brightness = max_brightness;
> 
> >   	props.type = BACKLIGHT_RAW;
> >   
> >   	s_data->bl = devm_backlight_device_register(dev, dev_name(dev),
> 
> It's pity the property bindings doesn't provide a maximum value...

The only two users have a "max-brightness" of 255. It's extremely
unlikely that there will be additional devices with this panel.
So we could add this to the dt-bindings an use the much narrower bound
in the driver.

Janne
