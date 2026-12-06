Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796553425;
	b=tjdLzSvfsFQ0Tc6HFnNm9YC/99bx3ln7PqLy5ChmLMb40k0UiabZ0BxwQPuGTe7B/0w5
	 L17OpX3gDXviC8o/09NE0QT6mpDAnyzsx2VhW9emwnVi6459P876KO/UofUQfJ8JJVYT5
	 Ftzn1TJn+he+cP4CauixzHNQg0M0476ojg3MRvQM/b+w/e0/W4R4Kw9zij3hxflhLVv48
	 nrUcNeWGox+z4kAPiYh+bN2baE/svRuoVyYXqcFTFVey06FgJajXGkjHWv0lRewtbjIan
	 Ou4tkizXG1V4ASlYhf22BgNN30iDjicVJhypep7YEz3hexI2+ftB9kGphdjk5N0mEBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SN0oZ3CBr+N0AbH5aD/a9lkS63+bHkjyVL0wkvm5lPQ=;
	b=YhJuEa8K+br9ks9dV0mLKA3xt/rPAQ9CPa8JbVcXAIiARVoNADXmsu57qkovDrItMZPs
	 Yghoi5A0CugKQalQLBfyUIU9dnZidWG4PFje5Gf7Ryq5RlBPz4dhGGinfXTTuyEWQ9rQ2
	 lW2HFKIYZ/2ghkg9wiMG/XZqrfjeSX35n/RlQUIJS0jc8aoq6ROY+41VUZrMaCHGvC15f
	 LR6gQMaBC5z3g5HxumCGAU3IqwOWOZc6VnN9QjeYYa0bG1DBr0bN+F7FEm2slqj0deSNQ
	 Va939xlZvnyX3d9MGOUhL+Ra09rcp3qezPTH4kNyH6vq1DUl2x6I/3rmWhRebweAigg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o09nWq/w";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7866606A31F
	for <asahi@lists.linux.dev>; Sun,  6 Dec 2026 10:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7866606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o09nWq/w
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso1451204a91.3
        for <asahi@lists.linux.dev>; Sun, 06 Dec 2026 02:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796553424; x=1797158224; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SN0oZ3CBr+N0AbH5aD/a9lkS63+bHkjyVL0wkvm5lPQ=;
        b=o09nWq/w3uB5cKXBzUTpdUipLpHzI1sKK61wEXDOAZEsJEFr848mTDPONL5KAitKoX
         /2W764FlclrKj0gJ12wu6aW9w1lNCd01cvYkoXtKAeWOV1AENaTMvgDySOPnpv1BkTyG
         C//b9V8BDbalUORcC4lITcv7SrquOueE0oPNtc9HObZXf1Z74Al/3R9gBfqQDeA72+pG
         wXo5/NJJG0jJcPrCguxIUjE70lqSBfc8p5bJPVq6H/Eh2Z+tpuYXQLgp9OLOC27YmBWt
         SDTS3zcfMCWJaMzLVm/S5dY697L8IErZuX9WCIAU0BaziZWEqwcd9GGHukIyVgfeqluA
         YRyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796553424; x=1797158224;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SN0oZ3CBr+N0AbH5aD/a9lkS63+bHkjyVL0wkvm5lPQ=;
        b=Hl//1PLeEcowwH1k3D7SBu0yl2tCnm5YG1WGzVg4h7LV7zg9iLXikyF/AUWN7kjn9m
         efSAI4L6RHKBB3yUq2hN3V2W4jhaSyySHoEdjyP2ePD18OpUD+4YY3Wicyv3K0+rUrUF
         KcJVoiM1lm8ESlhoziLh5CTsMBjwiVqV/parhtzO/5Wz+2dpJRCMEj5D79a1tZw2Qh2H
         az3PrF+MHGDU+81fP9XEwu/fX7sYKjUcttnNhKycx4D/hgICNG/MzrtO1QNG+4CcKA0D
         QS23QS3HbyEbAgvOOtnoYunP2bAtUNPe+osAL9qZw1hiKGGDQKCXAUwrBFU3jvT1o+F1
         /HlA==
X-Forwarded-Encrypted: i=1; AL+hErHm5yoZJh/YZ7Ki3I6XK/gbuZBMvdhxNp0pDuRD+HkZK6Cpbd1JbZ6uVs2ifYdfgZNibY4OfA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEUvxxtzUp6L2hAueUpRi+eEq4vN1yKPY37641XIUF9RPOk3YT5
	Rrk0MMoM+gI6ICqOrQlK0NKd3JpFDvtlKJeR7nIT1RTntaN1lWDkVxY+
X-Gm-Gg: AZFdTZcCtUHyRS2H1fwWKnch8vodV+yVCGhzf3GnMAr0GsY072rPxu5bROCE94YQAVs
	aPRUYz95VT5mce218qFvsy2CNKTmaSAoziI9PBQr19nXkojR2K5oEfylqiLrPxU0vJH4lHRRg3k
	6MgKlMZvBodYFEXWXhUJp8jsreW+IK5QwjzXqziop3YP5nIvDQc9Ki5T+50aqbxJgAPIC/U3E8x
	bhQoQBFrqKzfxNts3lL3io8r1HPAKsGN2Un5Z1pXUpHQ/BB9PvYtRx1Y1mOo0h4oUeL11YPt9k8
	B4NXP/EEgowNv8uQdHFvvEG8v5o+gQfLJLFaWdUohLobIIjs/t3TbToqrku4njLa/k9oczrf6ip
	UBWapub+49lYVHU7VaNBCvOJArkIaIkNN092v/+5E9APlj57Lbl0ygUaENZxpdLJCy0dsSUipzx
	y2eSDrTcmMmMvr82Bg7sNkYm8eFSUlXoOOOyr5OgKK+HLHL0SdHvZyCdkMEJvqiUQLcoDypuXak
	/EFhhptQllWhLxRXdzYvXrSn+1+9yRtuRKSIAZxYpKBbhTB8QBQhre7+faDxFuSoprmGEIqTEyG
	gL4ficymyLYL7lPax0TRsBPoWkvERO9JhtI6zxz3ht8f
X-Received: by 2002:a17:90a:e7d0:b0:3aa:548f:eb77 with SMTP id 98e67ed59e1d1-3b5e06a674bmr6826723a91.56.1796553423888;
        Sun, 06 Dec 2026 02:37:03 -0800 (PST)
Received: from [192.168.1.100] ([161.81.242.236])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d47c4fsm18176802a91.8.2026.12.06.02.36.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 02:37:03 -0800 (PST)
Message-ID: <d647f921-dc9e-485a-bcee-bde0fd2fa72c@gmail.com>
Date: Sun, 6 Dec 2026 18:36:58 +0800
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
Subject: Re: [PATCH] drm/panel: summit: Reject out-of-range max brightness
 values
To: Janne Grunau <j@jannau.net>, Neil Armstrong <neil.armstrong@linaro.org>
Cc: Thorsten Blum <blum@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <lumag@kernel.org>, Neal Gompa <neal@gompa.dev>,
 dri-devel@lists.freedesktop.org, asahi@lists.linux.dev
References: <20261127131258.682952-2-blum@kernel.org>
 <7fb2fe74-bcc7-45f6-9457-bf440b91ad19@linaro.org>
 <20261203105433.GA6047@robin.jannau.net>
Content-Language: en-US
From: Nick Chan <towinchenmi@gmail.com>
In-Reply-To: <20261203105433.GA6047@robin.jannau.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Janne Grunau 於 2026/12/3 下午6:54 寫道:
> On Thu, Dec 03, 2026 at 11:31:54AM +0100, Neil Armstrong wrote:
>> On 11/27/26 14:12, Thorsten Blum wrote:
>>> device_property_read_u32() reads the "max-brightness" property directly
>>> into the signed int max_brightness field. Therefore, values above
>>> INT_MAX are interpreted as negative.
>>>
>>> Read the property into a temporary u32 and validate it before assigning
>>> it to the signed max_brightness field.
>>>
>>> Values above INT_MAX now cause probe to fail with -EINVAL instead of
>>> registering a backlight with a negative maximum brightness.
>>>
>>> Fixes: 40115947b59f ("drm: panel: Add a panel driver for the Summit display")
>>> Signed-off-by: Thorsten Blum <blum@kernel.org>
>>> ---
>>> Found by code inspection and compile-tested only.
>>>
>>>   drivers/gpu/drm/panel/panel-summit.c | 9 ++++++++-
>>>   1 file changed, 8 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/drivers/gpu/drm/panel/panel-summit.c b/drivers/gpu/drm/panel/panel-summit.c
>>> index 84435be52424..2d6fb9e08ddb 100644
>>> --- a/drivers/gpu/drm/panel/panel-summit.c
>>> +++ b/drivers/gpu/drm/panel/panel-summit.c
>>> @@ -1,6 +1,7 @@
>>>   // SPDX-License-Identifier: GPL-2.0-only
>>>   
>>>   #include <linux/backlight.h>
>>> +#include <linux/limits.h>
>>>   #include <linux/property.h>
>>>   #include <drm/drm_device.h>
>>>   #include <drm/drm_mipi_dsi.h>
>>> @@ -67,6 +68,7 @@ static int summit_probe(struct mipi_dsi_device *dsi)
>>>   	struct backlight_properties props = { 0 };
>>>   	struct device *dev = &dsi->dev;
>>>   	struct summit_data *s_data;
>>> +	u32 max_brightness;
>>>   	int ret;
>>>   
>>>   	s_data = devm_drm_panel_alloc(dev, struct summit_data, panel,
>>> @@ -78,9 +80,14 @@ static int summit_probe(struct mipi_dsi_device *dsi)
>>>   	mipi_dsi_set_drvdata(dsi, s_data);
>>>   	s_data->dsi = dsi;
>>>   
>>> -	ret = device_property_read_u32(dev, "max-brightness", &props.max_brightness);
>>> +	ret = device_property_read_u32(dev, "max-brightness", &max_brightness);
>>>   	if (ret)
>>>   		return ret;
>>> +
>>> +	if (max_brightness > INT_MAX)
>>> +		return dev_err_probe(dev, -EINVAL, "Invalid maximum brightness: %u\n",
>>> +				     max_brightness);
>>> +	props.max_brightness = max_brightness;
>>>   	props.type = BACKLIGHT_RAW;
>>>   
>>>   	s_data->bl = devm_backlight_device_register(dev, dev_name(dev),
>> It's pity the property bindings doesn't provide a maximum value...
> The only two users have a "max-brightness" of 255. It's extremely
> unlikely that there will be additional devices with this panel.
> So we could add this to the dt-bindings an use the much narrower bound
> in the driver.

The "max-brightness" for this property is unlikely to exceed 2047. A brightness of 2047
is seen on summit panels of some iPhone displays.

I expect AI-assisted patches for such hardware to start flowing in, given the general
activity and other patches already on the list

Best Regards,
Nick Chan

>
> Janne
