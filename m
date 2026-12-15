Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368948;
	b=HgFwVDF9NHAyQLmJrOcQXsRiD+Sp4FnPGCW7mczywnzP7yWvFjBjIYNgGS6OMhf5FvLh
	 SycvoN0vC0KRXDXOCnM99/ndfw7d7IQ4Ov6t3ie2wiXsM3on+saaqaXJXn0FlSDJJvAC/
	 kaN3kUo7NsHStkL90aME//FEUuLA+JJKCuiWlty2mtr0rzRE1CmniOVRhHJVF7x0rx/DN
	 Ojsc49+rbgCAy9hvEmjMTXbuIj0uW00tmFF1HndvOtpM/ttbazR1DkrKVBXo5+mntyUbm
	 lHCYuNP1CCZ5vJzldcDMm0j9AhOMPi4IztuBLFd3TF3pu8ppLSAYjY8t1W0WshCEbPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=9CISl1sRKLE/B+hLOqDX0Idv30v13Rh5qsMeRMIrqAU=;
	b=2i/98zi6kJZzaedpZHhNf/6NvUS67xSzeCfX2p95fh7Cig3EQNMDMq2LXfPdFXRiXFW+
	 wyBxVels1cN9/wUgCmVgFp6sYLLSnNLwZ8J/sKCwpTP/GrnuR47DkgxM/jdbF/rPTT2mc
	 ciqPysQmDnBN7L/irEjVbuUtU8FhifjV2PBMzwZvIJr9FJhW707IESkJ9l21myC8Zkfz8
	 dNHxv2kop7sLle8Dxrr3LCWtbJtBPRZbqDaP9trQjtDEW7CdMRJmjAI6FlfIlNcIVLKfW
	 oCB/vAFRp9QBPqSpDAjli+et/1Hz/NeTOvCdONdXMvxyVnYIYtitQfb8cDLLpDSo8lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=konsulko.com;
	spf=pass smtp.mailfrom=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Fo3Jpzi4;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D193606A31D
	for <asahi@lists.linux.dev>; Tue, 15 Dec 2026 21:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D193606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=konsulko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Fo3Jpzi4
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86473d9d91eso611841a34.3
        for <asahi@lists.linux.dev>; Tue, 15 Dec 2026 13:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797368947; x=1797973747; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9CISl1sRKLE/B+hLOqDX0Idv30v13Rh5qsMeRMIrqAU=;
        b=Fo3Jpzi4sy0SKPsMPRspiDMJT2WGXhWfYmUB6876kBLDippgxo5ZAwJAd/y1CAX/VX
         TPBcta2m9mHE2jVa+4CmgOmxIbkLfC1A5SgjUfloe8gFalZ08FL5npJyNwli/Yu5yinC
         UsxUKPRaXhxsWmEORe89ws/bNQF3M5oBxa7cU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368947; x=1797973747;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9CISl1sRKLE/B+hLOqDX0Idv30v13Rh5qsMeRMIrqAU=;
        b=YejlpsxMFqTuILaIEaxAUC7kFHxqffGxeNQ7w+EkXS2C3BtfZoEMZABomKK0i5dqzS
         BDCKEp9y3QeUdNg7JL+NEQhbBbbnoEQmQKTve9qa9sdP7Gc9P9nYkqWFsy6eviXhn2D6
         uJoACy5UR87xFEvYh3SZzDbxW1FdniUCdJCOOeMsVSBolV3sx5lOxUYI3hReTIbeDU80
         ZhyKzhhRZCVxZw/3GfZwr3XjHb8wR93oQ+QLjLLpuAupEQ8+oHiuPYUbS8or4GKoB1Ju
         bkFYDuBuTF/wETHXxFAMEUOAqx8EF2v5wXyRvXj1YukwosXeDwA7kX1rL9dYQfCjXW+b
         fd3w==
X-Forwarded-Encrypted: i=1; AL+hErG1+iNjxIaYc8PeKcXqPFz4ZgPQ8D/WwAk464zxvgst2bT2NqDq4UYiIq6c/NwaRlilql/w5A==@lists.linux.dev
X-Gm-Message-State: AB4q+uH3kEYeWBRjKooBpoR/sUNwbP2k8pcpQBrvCxAHP5sc/ZtSVh71
	4IMq4sBPjTh0BSoTMnKjVX52SGJCpJ5wtX/XvQDds9WJ16bTK7wVVGNOp1+G6i/GlV8=
X-Gm-Gg: AZFdTZeFieHg3OcpR+kuum3KBcnc8OdA/dCuj0icNtCxi3nldBm+uSDQ9xkLeE5fKpG
	SdFb8iV4slOhry9vWyy4UT5Wsf6QNMw7chpLFBpjN5bhtQJVq1C5i3fTrEVjmi2PD5arLPv/IGk
	0NapHrqxKTy4C7FJkOJQx1QKeb+d2tb2uiHiVt5nAvh3uHztbXtgFtsKDzfndzq+E2cqDVQguol
	yckiMLz2i71U/rhpHfaFCfuep4VdV8w/+Ryk9IMZNVScb6TpOjeIveHfGgSUSzyJ9N7hnAxivYO
	/RqbXR/J23XWjXoMiuh5DDZgxn2N5F7FegMtwQYzoTpc5f/5rtAvtLsVVYymH9P9R8qtHbpDwez
	Ds31DRkJWBqWnlMqs7M1TfF85Y2CEdDE9qrQoNgu4sPO99uZo2La1tWIrNT72K2LeYhgbKu+hlk
	IQsBhY+Fbq2V0W9CZ9myA2SrZ8bvddlCo/etgZ0hBTdKE8jdSGF7RX/+yuZ7m2WZyHSFEow4nnG
	bbXd/DPLypNODZ0RgAw1CH0niYuX8nUGHNp5WcD7n8i5wcGubxql8xzRDd4zPlvVzcVt5R9vX00
	WLqqE7gmjAy+tZkR1ykfWObfkbfRGvYU2UMWAVy4BOVq8l6yxnElFmFdKE+5OotNUOxSS6Y3BBt
	4IPuWfQrdcRWBg6Hv0Xthg2bu0dV7fx6c7XwNvqY4hbpn5okb3kP+n5CGjM9c1uhjHERK7JOwpK
	vAhAC/0fjDP4vPabQyqs3xvfW6Xj6hjw==
X-Received: by 2002:a05:6830:3493:b0:862:b979:866e with SMTP id 46e09a7af769-8661968968bmr705704a34.12.1797368947386;
        Tue, 15 Dec 2026 13:09:07 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm3049218a34.7.2026.12.15.13.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:09:07 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Janne Grunau <j@jannau.net>
Cc: Mark Kettenis <kettenis@openbsd.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Simon Glass <sjg@chromium.org>, asahi@lists.linux.dev, 
 Anshul Dalal <anshuld@ti.com>
In-Reply-To: <20261120-apple-t603x-support-v2-0-606b4f5fadc5@jannau.net>
References: <20261120-apple-t603x-support-v2-0-606b4f5fadc5@jannau.net>
Subject: Re: [PATCH v2 0/4] Apple M3 Pro, Max and Ultra support
Message-Id: <179736894663.528351.1093608692635650340.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 15:09:06 -0600
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0

On Fri, 20 Nov 2026 19:53:06 +0100, Janne Grunau wrote:

> Hej,
> 
> this series adds memory maps of M3 Pro (T6030), M3 Max (T6032 and T6034)
> and M3 Ultra (T6032) and lists the SoCs as supported. As proposed in v1
> and supported by Mark move the memory maps to their own file
> 
> Add the missing documentation of M3 (T8122) support.
> 
> [...]

Applied to u-boot/next, thanks!

[1/4] doc: apple: Add Apple M3 as supported SoC
      (no commit info)
[2/4] arm: apple: Move memory maps to separate files
      (no commit info)
[3/4] arm: apple: Add Apple M3 Pro and Max (t603[014]) support
      (no commit info)
[4/4] arm: apple: Add Apple M3 Ultra (t6032) support
      (no commit info)
-- 
Tom


