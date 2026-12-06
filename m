Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577665;
	b=hkxoHJKBtn20uFZUAxj5GgGg11QS1SGs6/D6Ivv2tLPqMiD2dFGJEGr3Dd0P9u8C8OLB
	 uYLLFRU04wOc6IIFRmhrUqSYBZpuQAaU/V8+fqVFxf/fUhaMrCDoPMhHeUQJwOssfga0V
	 btm0z7dvHAFbgXjRgW7p8v2Ac+YiEqm98w4WYFDUiu6mAPt7d8fZrL/Z+CndhsNuO7+fe
	 cvBNaHrAPIaiDcCCi4dB+M647Vy32YRjJdPBXO5gNOtwixqMrNxaQWWB2JKjDsYUBQBsS
	 CO3RmdzLSE8yedYYDxmQeBb5+zhHehPmyCRi9ksEaZRr8r5I/TlsyYpvsTZ/ONlgC3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Q5dBctb7QcRLxv1pkuKXsZ7yz/ddpijW2ntncSZfwd4=;
	b=5pEAPFfIv+0LglOLjViam4P108IF4AtntsPLEVAM3rBvSHjkX8qpeJvDEUgT37MED7HL
	 zbg2nxUxWme/ddbK/xHLO3T5NqGqziEhQPwiC2Loqbtz1+zDi+aZuwX+9PtVCzsvQVrOX
	 RTLpZEO6ivUDZb54vTc/G+rlhzRl5T06K6KhYnh/SCmsS+7b2w18/VFZ5rI23kV9GLSef
	 Kod41WErgz4EbFwQct9XaZQ7HzbZW7Q1IavSR1DaKeDjtObJmCXlf0d545qrP0xKARnH9
	 0jMwQFxfPKyj9m5G3RvwZ+FlnTvuO78R6uqXNm1SP0bxiqnr1ithIVuNeLWtoIL0rlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dIrKHN0m;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C23606A335
	for <asahi@lists.linux.dev>; Sun,  6 Dec 2026 17:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C23606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dIrKHN0m
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4dab94dc3e7so3440433b6e.0
        for <asahi@lists.linux.dev>; Sun, 06 Dec 2026 09:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577664; x=1797182464; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q5dBctb7QcRLxv1pkuKXsZ7yz/ddpijW2ntncSZfwd4=;
        b=dIrKHN0mY7C1LEap+dm3o2cJT+bYLz0LEkQ7uhjzm63K38h7zzz9PPwpGfJozXjrip
         6UKuNGg68KM7EHNTlR9iU2/fshYlPo3dYcZ6r3GUQKjebodqo3PsTGe4oiv08D3spYXG
         d/vndnP1h70bQdsxCktplBntiO21g5k6cTdQh/hQvBqRJaU6YCMqieolsGm92k0GZd9U
         /Jfh0AYFDNjskJANGMzQZbIh/PL95EHTutNk3aOLogprGXUHDRJ8Xo6nYlrU02UvqU/u
         X1kWWe7QUTO7v1/ddYeYVEx+GidE2SUOHIy47sGbAywtNPBZ/lS1s39rxHlpmJkmS4Xy
         u2wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577664; x=1797182464;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5dBctb7QcRLxv1pkuKXsZ7yz/ddpijW2ntncSZfwd4=;
        b=HNpQiWMRDusNF+FpRrLPtD/Omd3ARwjxbKh3q0hHfnz/6AAPgfOnroTWkvX/yDXpGS
         Ixt1L9pdJlv7DW5N3z683EwmWJcVZ0TrSAPJsxdVJPSySfl6P5elBWZmPLsCPt1x4WjA
         csxlmvFNFQAh/SZ2mGRlv93QKfQ9H0T7G7IGK6k72qnx7sUsiUAH92qY/be6X6XzbYIK
         ix1OdLkrjs3lAati4hMGE7Qncsc4WE/+wbLbPEW19/3Bz7F2XPlqtyQys1cYSDt2pz8W
         sHTBxtRqWDffy6pVd0+fZrfg3ELB/FKGj8LP/FzIBwrbiUUVII+6Uvtgohrvzox5a3vd
         luUw==
X-Forwarded-Encrypted: i=1; AL+hErGZ2fVL+mwpTwxutWsBIioaI1BT3aMMj5upBLO42HzuZpioxMOpMjWwzAyTmOoUCzbqufw7YA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8opRQhi5irXHjW/QIPylMTvecWPSgX50pRQaijfoPnoZRjuQT5
	ZMFqCMFWXYajEMpoywzPipnq5KkHTAIBCXpNvgFQFTCtRLhxeAtddEGH4dEM6/E6DaW/3IU9Kb3
	bQPMAYOGO2g==
X-Received: from iobp27-n1.prod.google.com ([2002:a05:6602:869b:10b0:9c7:6571:3e03])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:e85:b0:4f4:3790:65fd
 with SMTP id 5614622812f47-57f20740b9bmr6933129b6e.29.1796577664077; Sun, 06
 Dec 2026 09:21:04 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:52 -0800
In-Reply-To: <20261206172052.3906812-1-irogers@google.com>
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261206172052.3906812-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172052.3906812-4-irogers@google.com>
Subject: [PATCH 3/3] pinctrl: bcm4908: Set .owner = THIS_MODULE in bcm4908_pinctrl_desc
From: Ian Rogers <irogers@google.com>
To: "=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?=" <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>, Sven Peter <sven@kernel.org>, 
	Janne Grunau <j@jannau.net>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pinctrl_init_controller() copies pctldesc->owner into pctldev->owner,
and pin_request() / pin_free() in drivers/pinctrl/pinmux.c call
try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep the
pin controller module pinned while consumers hold pinmux reservations.

Because bcm4908_pinctrl_desc omits .owner (and bcm4908_pinctrl_probe()
copies it verbatim before calling devm_pinctrl_register()),
pctldev->owner remains NULL and try_module_get(NULL) silently succeeds
without taking a module reference. When built as a module
(CONFIG_PINCTRL_BCM4908=m), the driver can be unloaded while consumers
are actively using its pins.

Set .owner = THIS_MODULE in bcm4908_pinctrl_desc.

Fixes: f7e322d99f11 ("pinctrl: bcm: add driver for BCM4908 pinmux")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing struct
  pinctrl_desc::owner initializers across the tree in preparation for
  follow-up __must_init annotations after v7.5-rc1 lands.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/pinctrl/bcm/pinctrl-bcm4908.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/bcm/pinctrl-bcm4908.c b/drivers/pinctrl/bcm/pinctrl-bcm4908.c
index 3ccfc45f7a8d..5e822ac0621e 100644
--- a/drivers/pinctrl/bcm/pinctrl-bcm4908.c
+++ b/drivers/pinctrl/bcm/pinctrl-bcm4908.c
@@ -457,6 +457,7 @@ static const struct pinmux_ops bcm4908_pinctrl_pmxops = {
 
 static const struct pinctrl_desc bcm4908_pinctrl_desc = {
 	.name = "bcm4908-pinctrl",
+	.owner = THIS_MODULE,
 	.pctlops = &bcm4908_pinctrl_ops,
 	.pmxops = &bcm4908_pinctrl_pmxops,
 };
-- 
2.56.1.915.g69d5ec7298-goog

