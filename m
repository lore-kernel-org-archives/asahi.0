Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714659;
	b=d5OgmW3/+4MxFqSGWDC7V2j+AUmC4Ex4f5HBHMEg+S5+zdgth9rau8TFmOfr7/vsfFdg
	 ZQJaD7udIvMccg/RSj0gAwaWnqyxydZ12NDC7+kFXLGtPm4hozCk92twAEKRkU+ZvxIoe
	 TDTIQ8XahiRKLTX7hdBZZrpDkqAiKGD2CJswymftRMsPHlPJwzJ/4lYlf6asN2gvZdNbr
	 YQVDg7UPTmrXJFf/olNMN33PKRRTrtPqfeyyvGDQZD2ljtRnpwibKetuTgHTVwi9ZsozT
	 CZiZO+Pg624q08QovY1RuBYN7NR9AYQOn4s/LFuj5j7iTYiUtEKdECFfPM6+L0dg4hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
	b=Qdu6daPJpR0SDawZS2cFmeEz1d2E78BXA5dKpC0hmgTR1ERLiWgiCf6et/8CaneKEU96
	 hI+HngXDT57IgIkfHdCa5CFjWBagTrhe9XRi+i59kjHpxqOFJ30uv1UbL1NgthIeTQpi3
	 hXdR6gNcxqtmQVCcBDSQGoEwaEg8wnbc6D1lpe2LFaFJCkD2WzqwBNhR6lquQxxTa31EG
	 kFrsGEBkKBBGZaHymxijhN3VKdqnCyTbnFHk4KVl1dmaRjGhLMt7UKOBlWM4NAgzGm+DB
	 5A2XQqVtrY7rX/GMucj5jkGmQvCyM4Fu2jEnClcuRlaU5/zNPvpNb3ilrsfnvZCU4Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxYIJair;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61826606A330
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 07:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61826606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxYIJair
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b6fc6923f7so33658017b3.3
        for <asahi@lists.linux.dev>; Mon, 07 Dec 2026 23:24:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796714658; cv=none;
        d=google.com; s=arc-20260327;
        b=kR2lHjF8yMXkcs0n8nje4Lr4JA5wJL66OpOv9V+II4Bq0f8e25jTqSuPwJ+T9eRHLC
         5XaetMAmls+zbG/mBfesxvb6xbM1VMifbfh6/Ioba9ZC8lbnIp0WJeII18LhkFbEREvt
         oRPo4sTgVvSUjUKU3fhueGFzDYPqGpbio9Icd/r7G26PPT6TNF7q5Ejs6GWwphNNGz4B
         eSjZ0HiVo5t47bJmb4AWOgD6raP0Q6ZgMewIivFHRZJGsHJTy8w6jdT1nIStBd/dsDHD
         kbPjHJ3PeEGM26pYjzmtrTvq67CtBNwtETg5gzufv3DsJwYDM/JCEBSbtxXUznFMLcl0
         iMfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        fh=h6YB3jGWzJHNkXEbvbtA1B2SULguMc78+RoHfvoe+UY=;
        b=hvqsRkSRrVaWv2W9SuDwM0se2f0g3+3tyiiD0nx1hb3p2vuqn8UPSsYJGgIkzbPRa8
         gquFqQd4/7Hiq8P5YQUTE53H6fz7J+Kb9zQAwqck0WxzxHTfnDQUzbg1AVL+/f08UmYU
         MFMk1We/li+mf2xwrvS8WoGF29QCFKKJJNPS/ozbG+d42fWJPw0XuEkbwMEtI4hLo0hB
         UoH/cUvmeRErymAwwaRewApBc38dbsWV3QVFwkNBjZYQtijXXKI3QOpPXmpIBpxqGvAV
         QIdC92uOjtAf23iXPUs7Li364Fl7Of/BcDLfoOXbJa0KDYG7X6PGKsfXb4EKTN8JpgKS
         uruw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714658; x=1797319458; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        b=FxYIJairQEAbqZ8wRfMr9GCHxXaLMcQMZ7OpwVtQNduNUikjCHrxWxAqwYlOLHpUno
         SZic5YdmUis4BD6t7Yko1QWzt6cfHVYVcoL7GA/7JQV0RORQcuavU94AI4TJ53GaBp6s
         iKtc2wHGjpIYA3YJ8pWHMKfh2Lqgz+OxgDFIEnp2iiA1GgJU2tvaC9apiWglXyitwsyp
         qETEW1LZ60Ka91TPvl3gER55cm4pJFY5ILASA+fA+X4yoqbgtM8R/H+VjMKpKB8nmdtm
         WcsWvfjqvhrsDKKU0NpijG0uXDCWIV9N41F8iGJMJuzHAAIbxx3BPlI3syk4KC4bDDAb
         iMQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714658; x=1797319458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9SFMCOTvMYWipTupxeFW1SQoG9mSFaHSMKZJJ949Q4=;
        b=WOOoARNX/REaQpo10s51/8D6FMQgibiOKgGFzvtDrF7hocg1vyUeqnCO/13sjhEV6N
         N7QrHQuz228/zCf+/EIu4dYOut8yh6mKvqgwy69Wk7GlTtj5fEF3gg5ZPZUyFyR3u+1G
         rFGfhsMTIu2nuHO0gyUii8q3LUJORVhE6B3sb2HcxXMjVh4UfgLH9Ixbh5rUWGIlSIN7
         gMtpsmENYSkrH7rHFX53KJft08FVs4Bgw5jiE+tvhs1OgNwl1YcYDJNk0jg3cO3QSqBG
         9WHX3gFzgRw5mjU9aGRsbgf53PcXgKN5TbwI2H2DQGpl9VvwMSAY3dtb28dU1X2maw5K
         Tiwg==
X-Forwarded-Encrypted: i=1; AL+hErF0Xb/ShFeLqfMQ0shbNzalqvH72X0bWPnebInxb/Tf9B9fkTR2vrbJnPeWp8IBh2nqf33qBg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFnntrA8iSC3IXAjpxxmmTuHULClfXg0JZ9Vo2RLTrtMS1J+yD5
	rBSYY1MMXp0nznxSTGwWiFhVQrAxX7Z31VbjbLxwVnI0NheYV4Q08Oek5blwsTsOPyPw2QwHZ7W
	KgrnjHM+RnAAT09YSc2pG0bWbxWec/fs=
X-Gm-Gg: AZFdTZfik/TaGUnkJmXjTy8asX/IdIhhnKTvRZr5LiHgOJnYXLP4SmQ8YCnoqp7GakI
	NacmrzSxdE7y5/vWbLNmPxktqOUdUCk0LLQ+wU8Tbfx54CaE1RqmNgtopL38efHfHGyuIK9VXfg
	wFm5WNnw843BVfx6jeknD8TMs9gxxfoLR495WnXG+ZHZLCZLtt83YguFkFE9c8RIWRiYt63VMJC
	YuITzvXQ+66M6F68rDPfZ9AwsIIb78vf7GxbfWIf+SVQYXnHJmRFkn6qyc5eMbd1FEUXBcFLRGU
	KZmtcTX0WL7HReTJU+zFGG8Yd4w9mShl7+jPFInJrH7NJ+Bx7d0zHDooBVgYgUcN8Gv0rFCzIy9
	lXlmtr6EK9VuNpGLHwjfKfugCP14mkv/z3bW8FmWJCEX48lZNrK5vqDahUzQQUPapzzH4sc0+cV
	tekkmkQg5SR39pLUactDVbYl4jdLztdfeUHtkHWI4OGAMxaRY=
X-Received: by 2002:a05:690c:79c:b0:8b4:e2dc:3f18 with SMTP id
 00721157ae682-8b659db80c2mr67438557b3.3.1796714658190; Mon, 07 Dec 2026
 23:24:18 -0800 (PST)
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com> <20261207-haven-arrive-8f07b1223590@spud>
In-Reply-To: <20261207-haven-arrive-8f07b1223590@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Tue, 8 Dec 2026 18:24:07 +1100
X-Gm-Features: Aa3M54rR0n5lgsnfDyARISqrTQN3UdKFnIgfo7JCxX3TwBw6WLy0WJdeoLNV5Jg
Message-ID: <CANpmGNtJeWGsoBi6C581Dug7PDz5nbJDeSg9jn71ezsET+xrVg@mail.gmail.com>
Subject: Re: [PATCH v6 2/8] dt-bindings: input: Add common HID properties schema
To: Conor Dooley <conor@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor,

On Tue, Dec 8, 2026 at 6:32=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> What does "non-localised" mean? That whatever the device reports is
> accurate, and the populating this means the device does not report
> accurately?

No, the device here does not report anything at all. This property is
filled by the bootloader.

0 is the default value to mean that the HID device has no specific
localization ("Not Supported" in the spec [1]), i.e. that the specific
localization is either unknown or irrelevant.

In the specific case of Apple hardware, it means that the bootloader
hasn't been able to determine the localization of the specified
device, or that the device is not localized.

> I dunno enough about USB HID to know why this is needed, but it is odd
> to me that something like this has only become required now.

This isn't for USB HID (which can report it at runtime). It is just
the HID country code according to the USB mapping table [1], which non
USB HID transports (here Apple DockChannel) use but can't necessarily
query from the hardware.

It is needed now, because for Apple DockChannel HID devices, there's
no way to find out the localization at runtime, and it must be filled
in the DT by the bootloader (which Apple does for macOS, too).

It's unprefixed in a common hid.yaml schema per Rob and Krzysztof's
feedback on earlier versions. [2] [3] (in [3], Rob is referring to
[4]).

[1] Section 6.2.1 of
https://www.usb.org/sites/default/files/documents/hid1_11.pdf
[2] https://lore.kernel.org/all/3b5ac166-17aa-4418-bdb8-c7b9de22b991@kernel=
.org/
[3] https://lore.kernel.org/all/20261006160049.GA2406717-robh@kernel.org/
[4] https://lore.kernel.org/all/20260925121638.9F4B51F000FF@smtp.kernel.org=
/

Thanks,
Michael
