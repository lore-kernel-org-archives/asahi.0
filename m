Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664036;
	b=kU7dnTzPcGCqGlNRzsseuhc5nbTeJOb9XUcWRzUze21xWsF/1Hn+ZD2FOUS79PDK6wtC
	 hdkJMCu1yfVMAqw2BA5onZle65oJ6V7B+ClHLX9zaS1uWSpP06/7YjrPxPFRwG40uIgWh
	 TFtwWmGtc65iLQCVPVSYwRi1fLG4mrG0nV+oqFSqCFx1q6CWY9zIxYlz5qB0csyDjdG66
	 GDPR2yXOhtAtgz+suZ2QSt586pZkWGOzkI7arvhfkM/UT7LJAjYpGn01wHPfwpJGIkoH/
	 r1Vgyu9asZncOtwsKr+NVjNamj6ya1Z5iFg5v/2f5wac1oMQEsGSS16EVEQaTDnIe8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664036;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=+AvqaqsExYUQGIPDBiU+ZI0lINggwo108sFWFYQKE9w=;
	b=IU/nd8+m3LiaNFOjPT34M5rj4DP8V/k4Um89lSz2JjZiyOpMko+G+Qz6eBUqxjJZD2PT
	 Bfxhzhh2lv10cSbzch/Ikw7HhQ465JK+DXF2e8AiVTAIvvHdExHnbV8FCMpnw5ysirR2u
	 na46N/49H/4mWuZp2bDV/6Iegwjz+5VLuFyJaiCSOmUWkSpWiBHv0f3p5X/aRGnvfZD5O
	 hn1gPfu2u0rnddVRXesCetA/aGwONJkr6jTXyJTEaG8VMqu0sR5Oubz0ZVJ0tdiQd+hMU
	 LcBDgQSbc/l1ROoUB3KDQwPoPrDUA6tpWlmfkkznqKmHeLgkWS+MGTDtdYZZvd4rRCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gayBBxSI;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0223F606A337
	for <asahi@lists.linux.dev>; Mon,  7 Dec 2026 17:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0223F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gayBBxSI
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so1427812b3a.1
        for <asahi@lists.linux.dev>; Mon, 07 Dec 2026 09:20:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664035; x=1797268835;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+AvqaqsExYUQGIPDBiU+ZI0lINggwo108sFWFYQKE9w=;
        b=gJoqO3feJn7ZxiToFMqUJauTpzYXWmEEqb0xzU5YMacXajDaG+g1IDuv/lNw9WF/HA
         qBYInDxwDWvbsqw/C0EVlKtfDNaAZgw6fcxseyiCL+UQ3+iNvrMQz9VRufQNMwXVN4BS
         OYVbTDvMN212lvKkKwAPyHlfXBbAWsBjQJ5ui0K55bUL3bTBs7LafOErfPswrbibS92z
         CIp4SwOmpqJNCfljbZanOJJy2EAz4ta9qqobGkCL1pFEyw1PSRPRZ2n6izYBwOjjoOms
         URihj7MRSlJKbm8Jkenmh4vWEN94cp+5ejpUWQ8oa1c1V8N6Y6XG443Ak3tRoPvJkI+8
         RvkQ==
X-Forwarded-Encrypted: i=1; AL+hErFKk9SUducOSfem5t9sIQPmc1+yrRUkjvH953oGY0BRd/huEgWatOBPhxBgBPSocsEB6xvGUw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEaa0wUhAeK71BDT9UX9mtiEBJ04mflyhJcuZy8+dEXnfxkP5wh
	tnSZAZSx9QrKeN3D5ZlHltEyJi33Oy4XPZ0i14I+0RvX5+N9LYZo9N+6i8mDegRh0LT1ZTAcgZq
	mZSZjE2JcIrAgEcIMIE02XSxbJSl5dPxCIXfCZQQBCZtjxpQZv2QzxYkIkBPe4jaxARyshCEbbi
	rWf6cDS0D6TLhnAF+okEt/hdp+KUxKK1n/A5wII+nCt3qpzfdbxFj9kVLThG+1e7CumAHhDK8Yk
	7c+RvS/hi4+7Ds=
X-Gm-Gg: AZFdTZdrBR2SxPFNWp/09CwyHBoJngDZxRK/YwCUyoFu0LDnq1+JwkUH1cfv6E/bRpC
	rX5HqV+3a18JD5mLZ3uW/qQQjVO80UtwbFJPsgqPYoHjALqOTNTmAAcQTIbLavY+8+TqVFhWb/a
	pHncPDZp7J/Ksqy2LbqA+5KbQOVXLwmdHYb5bMaMFRbPcp2qH4HgHtQHzV6TNP7GCH2RhiVL/eq
	Rf0ogEqyud5rjcRUsyfGLXiRcXnGCQvvNmqTSLmjrHuL4zE9aRJ7cN3TBc84YULhMVeG7Puss3Y
	Rty3UXr0iDgnPbzTbeGAEB51HOer+PK6rTXKEtDKieRE59KPpp4BN4wNqL51rjN2unTBccbjtBY
	gKPqNudIw9vP6nfaClcSrjwNA83nfyNJoTP/e67gGOFShvl6zaJEy5+UuA/MWMvVusfCbgtMiyQ
	l8bVF4j2wCStDY9hwn039FstFKlka8x5kLM+w/vGi68dM=
X-Received: by 2002:a17:90b:6c8:b0:3b4:1336:4f6c with SMTP id 98e67ed59e1d1-3b5e0550421mr9443735a91.2.1796664035047;
        Mon, 07 Dec 2026 09:20:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bda42f7sm61014a91.3.2026.12.07.09.20.34
        for <asahi@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:20:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b84b20cb30so80540a91.0
        for <asahi@lists.linux.dev>; Mon, 07 Dec 2026 09:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796664033; x=1797268833; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+AvqaqsExYUQGIPDBiU+ZI0lINggwo108sFWFYQKE9w=;
        b=gayBBxSIyTEMX/X6VPUhHh8pi1/oso2ZvRYt307WCod6s08aL90hJ6N+yu555rHXdv
         F6eu5JGF86PApYniPf1dv4j1U0WY+1O0f/i4vKGzmkaYSVGjdSwTWqOvant43LhP+TxH
         VclOazNaiy/5+naxnD3qMcbNuw3m8ZLFZWoOA=
X-Forwarded-Encrypted: i=1; AL+hErH9n3dALBPUoj9q+4o3CMw4Jmgh6Qbh8yNXzyoDTE1QcGmRrbvRkkZJONuw+D7ewhxuohYoKw==@lists.linux.dev
X-Received: by 2002:a17:90b:1650:b0:3ac:a521:953 with SMTP id 98e67ed59e1d1-3b5e068df59mr9889478a91.46.1796664033380;
        Mon, 07 Dec 2026 09:20:33 -0800 (PST)
X-Received: by 2002:a17:90b:1650:b0:3ac:a521:953 with SMTP id 98e67ed59e1d1-3b5e068df59mr9889453a91.46.1796664032867;
        Mon, 07 Dec 2026 09:20:32 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm144630a91.12.2026.12.07.09.20.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:20:32 -0800 (PST)
Message-ID: <47584289-f102-4a5e-a5fa-10da40434da2@broadcom.com>
Date: Mon, 7 Dec 2026 09:20:28 -0800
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
Subject: Re: [PATCH 3/3] pinctrl: bcm4908: Set .owner = THIS_MODULE in
 bcm4908_pinctrl_desc
To: Ian Rogers <irogers@google.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>,
 Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>,
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
References: <20261206172052.3906812-1-irogers@google.com>
 <20261206172052.3906812-4-irogers@google.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261206172052.3906812-4-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/6/26 09:20, 'Ian Rogers' via BCM-KERNEL-FEEDBACK-LIST,PDL wrote:
> pinctrl_init_controller() copies pctldesc->owner into pctldev->owner,
> and pin_request() / pin_free() in drivers/pinctrl/pinmux.c call
> try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep the
> pin controller module pinned while consumers hold pinmux reservations.
> 
> Because bcm4908_pinctrl_desc omits .owner (and bcm4908_pinctrl_probe()
> copies it verbatim before calling devm_pinctrl_register()),
> pctldev->owner remains NULL and try_module_get(NULL) silently succeeds
> without taking a module reference. When built as a module
> (CONFIG_PINCTRL_BCM4908=m), the driver can be unloaded while consumers
> are actively using its pins.
> 
> Set .owner = THIS_MODULE in bcm4908_pinctrl_desc.
> 
> Fixes: f7e322d99f11 ("pinctrl: bcm: add driver for BCM4908 pinmux")
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
