Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293919;
	b=4HhCW1puLLJDIywVTOBmi4gFYWZv3n9M2wI2ZqV9klBxs8qcr3JF3GWbAcr1q0/2bJOB
	 WZoka6OkP92aB7VQY2DoVFl2toGy54EAl7wx7aOEfF9dYGwrOFe+bsEb0UmT/K0qBr4fQ
	 6ZFqbWoMutx5cIcM3FxGQdAP6/hDebWownS9Y6650QMtFQ/klP9/4tY8+aZaIo1IyBxNj
	 N0MC6/TCgN+dLeem0RIahDL68/s1NVGQKAXLufg1rABLrZXj41IvE1BW1uHgZO19at0RS
	 LbokQBOruu3Irveos9FO9aLbMCfvi2q42VhpoKVtiwKcugRU4/0wwEFn/HUR9zti02w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9v1XkTIuFp2TJkCN2Rf+OrJ+dVtihIjclU/atyEsvRU=;
	b=CCeUJbnKrukcxAU/qAgm0udsHqkwYmRhF2RXWRONSJnQxu7iBQKjsPIwYDNnYZbMDcnk
	 vjJ6odO03ObLuAObNSQVIAMOzcWFWnT/B4gpuu/eTt2mKnD00X+PALXIjKbTIuA8uSRJq
	 83ILM0HSUSAFokHNvlNJF2L1imagOWx1ziG9r/2TWS00iGhvoNNacv7MKQtbPOi3YJue+
	 hP5e83JllM2SCqhutsobH7kiCrILtPIXR6UydyZUm8IqA1GqWLUzOuZ0TQmA8lXgcQ9KD
	 gHVrTmc3Z7HrsAiMDjdR7XBPVW0JJT/o2OOe/ZJ3o/7yISlYitOXNt4PmUv+jiQ8jpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZAjoxStM;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71F2606A322
	for <asahi@lists.linux.dev>; Thu,  3 Dec 2026 10:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E71F2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZAjoxStM
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so126258705e9.2
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 02:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293917; x=1796898717; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9v1XkTIuFp2TJkCN2Rf+OrJ+dVtihIjclU/atyEsvRU=;
        b=ZAjoxStMf4vwMpl84qQZR1QbZ4uuNtaqEJBlwN3llWYaFyqVFc9H8TsLXO+oQNN4uq
         mFh/SFom7NdHcua1QCkbSgjXSTKQkVCGHaBIyeTfGGkB0pc2+/S2KP2HOT0CHOzLRM8L
         LRMhf/a+zgGSHNBf1+XkZo12nT1TJBlkbrkuF4yvazH5nyqGLlA0idUVNO4+eWMDcmiS
         LjhjxYxy6OAto6tpPrEejVHApupxMAdEFaR1XCk4Slf8eQrp/B5EWYcZJy+St0jTwD/j
         GauW7+nKghMsM+rhGgc8gsnrh42S4xVFgp4wgTyJNJg0fAqKHSPQEz7qEWo2bcI8XztS
         ++1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293917; x=1796898717;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9v1XkTIuFp2TJkCN2Rf+OrJ+dVtihIjclU/atyEsvRU=;
        b=SXSJYg0oVtuphkpwBD/psWfTgbalkkR4BEjO6xzocC9v89cq1A83av4Hgi0UPvoMLn
         BHozJbhkjBkBhn6q7/UmgVOhv1MJcc9jx5gQMFzG7ER5NbmtKl5WWX2tYiWD/27OoUig
         q5sFMHseSVv/9iZUOc1qMz4e+rjrdpu7QGBjAvvKbGgZ4q4Y5VpqEtfZMHkio99TLXXt
         rF8x8hm2OPJtH5RBpb4FRaX9iq5wkCDTTvZj5BH07Xzu81VXrrseTuJ7rtfooOs3seRR
         3dQPfjY0imb6wlh22hm+jFS2SVMlT7y12A5+HpsSTbisRYjIMgEgkDhOyxtQXVlu8G13
         Ddiw==
X-Forwarded-Encrypted: i=1; AL+hErF5jypRv+n6UkJifV/r8C2qYOWDtuPosxg582vUxkiTyzXaExI1+GTL2rdy7HQU3f2MvzKF2g==@lists.linux.dev
X-Gm-Message-State: APuU4Z8WZc49g7zkNlsDe0QF8mWZo+/6A5/RcM7/64nqQoa1dWiEEUWu
	A8fwOSPns13mVbH5ugW+QgA4fzkBLxYPziV7Suw1uhAcqbnofrEHeyZTuHcoC6B/94Y=
X-Gm-Gg: AZFdTZdwu5fdcPUft7mXvdPWBro5aCpVqNYeyexD0hmWmNaaFFKQAs0rj4Kx0iaDpcZ
	ggFN7b1BvNKl+wwXGzP8ftuB103QEr7XYT0m1jFNGM7tXJoq5O6gahNcdjn/+GvY4dMvDihE6EF
	LjoQsCMdRIpENXIdZtGCEZLOvfw6pyOio2Z2PebqJLiWmIppYipWOf0NtYW6awsv2khKxu/ka6Z
	tPnILspmvnsM7NUhSZmq8pEF1covcyzl9PQlv7t5HkHPqLr6qjl+rLefMGIHStsJ2Fm/u+Ep/UU
	dBfiCOYolQtsu9w7Zm6Tdmn+NvOFU2gKXgaAG9zh2m35+NJZH+LL+/MtmPoUhxYYpjTS7kGsBwR
	m2AMactpxWghFpnUZgpMqynOwOGT6EQnKsZUH/91vXSonV976wb6pa9RD3AyOGGMh1K5N/meQ2c
	XOi3+muRe4NVs6ZbCe/XfMnccbbfCobr2z5iYbTZKZJMEIR8GNLmQ59mgYwCkA25O3ibmsgD1EY
	QWgc506R+62wCcoeOzkM6yVyyppLieMnLCOCACRRzE/Med3Ty+5bwL89eN/8GsiCpqJPP1CtNU4
	/iw7kIzWOnuJMvJ9OBzXa6D2N7z8oNJRONiMV6Sj5zYFdgggmGH7tEb1sAJJOYyKMNkw9aOGcEM
	AFCV0TGir
X-Received: by 2002:a05:600c:8719:b0:4bb:e402:33ae with SMTP id 5b1f17b1804b1-4bbe40234eamr21305095e9.16.1796293917323;
        Thu, 03 Dec 2026 02:31:57 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba3d3679bsm308225225e9.2.2026.12.03.02.31.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:31:56 -0800 (PST)
Message-ID: <7fb2fe74-bcc7-45f6-9457-bf440b91ad19@linaro.org>
Date: Thu, 3 Dec 2026 11:31:54 +0100
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] drm/panel: summit: Reject out-of-range max brightness
 values
To: Thorsten Blum <blum@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>,
 Janne Grunau <j@jannau.net>, Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <lumag@kernel.org>, Neal Gompa <neal@gompa.dev>,
 Nick Chan <towinchenmi@gmail.com>
Cc: dri-devel@lists.freedesktop.org, asahi@lists.linux.dev
References: <20261127131258.682952-2-blum@kernel.org>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261127131258.682952-2-blum@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/27/26 14:12, Thorsten Blum wrote:
> device_property_read_u32() reads the "max-brightness" property directly
> into the signed int max_brightness field. Therefore, values above
> INT_MAX are interpreted as negative.
> 
> Read the property into a temporary u32 and validate it before assigning
> it to the signed max_brightness field.
> 
> Values above INT_MAX now cause probe to fail with -EINVAL instead of
> registering a backlight with a negative maximum brightness.
> 
> Fixes: 40115947b59f ("drm: panel: Add a panel driver for the Summit display")
> Signed-off-by: Thorsten Blum <blum@kernel.org>
> ---
> Found by code inspection and compile-tested only.
> 
>   drivers/gpu/drm/panel/panel-summit.c | 9 ++++++++-
>   1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-summit.c b/drivers/gpu/drm/panel/panel-summit.c
> index 84435be52424..2d6fb9e08ddb 100644
> --- a/drivers/gpu/drm/panel/panel-summit.c
> +++ b/drivers/gpu/drm/panel/panel-summit.c
> @@ -1,6 +1,7 @@
>   // SPDX-License-Identifier: GPL-2.0-only
>   
>   #include <linux/backlight.h>
> +#include <linux/limits.h>
>   #include <linux/property.h>
>   #include <drm/drm_device.h>
>   #include <drm/drm_mipi_dsi.h>
> @@ -67,6 +68,7 @@ static int summit_probe(struct mipi_dsi_device *dsi)
>   	struct backlight_properties props = { 0 };
>   	struct device *dev = &dsi->dev;
>   	struct summit_data *s_data;
> +	u32 max_brightness;
>   	int ret;
>   
>   	s_data = devm_drm_panel_alloc(dev, struct summit_data, panel,
> @@ -78,9 +80,14 @@ static int summit_probe(struct mipi_dsi_device *dsi)
>   	mipi_dsi_set_drvdata(dsi, s_data);
>   	s_data->dsi = dsi;
>   
> -	ret = device_property_read_u32(dev, "max-brightness", &props.max_brightness);
> +	ret = device_property_read_u32(dev, "max-brightness", &max_brightness);
>   	if (ret)
>   		return ret;
> +
> +	if (max_brightness > INT_MAX)
> +		return dev_err_probe(dev, -EINVAL, "Invalid maximum brightness: %u\n",
> +				     max_brightness);
> +	props.max_brightness = max_brightness;

>   	props.type = BACKLIGHT_RAW;
>   
>   	s_data->bl = devm_backlight_device_register(dev, dev_name(dev),

It's pity the property bindings doesn't provide a maximum value...


Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
