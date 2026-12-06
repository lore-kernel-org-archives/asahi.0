Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577659;
	b=wvoRTYLgZ7bx5YDjCMcfnKHd3IYB5EaQcRf5oZrJHvAVA6tH2NeEqdDUYM4yWZbEsztc
	 TrEiQ9wcUj4C+bswcjcEqXqmCz5NFTn1g+FoBmqWiknpErHtcJNHimPzrdnfPgn8nlk3u
	 SIcoNIwdQnFxEHMR5gn44ghN7Y5Rw9FCyy8J9sncNyXpCuzRhGQccnCB1lPKU88f0mhAy
	 w/KgCB19mL8yGFCBsA9Ajt1F3jQy65E/Yx3Q2zZIWBEvOlZfsbYIx8wVNKtF0V6n6ogw2
	 deoXhBMsdeILhoKVGbfqjcLkKBsbbZeJsB5upzKsYDFCCG3lo1KNFpToN8bbtQu+e+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QDbJnPdDVAfXL6yXGoeJhdnPTFsNMDbg6XymwZs7vMI=;
	b=mnj5n9dAHQU9t59Ht9zoI7Jtcxq/xtSay1EOY2DuxI2aTRzpj7P0KfIxje33yBUd0nk4
	 HNjPgEoCZpsAZKSv3Oiq+23sY9wXo5UTeFZQEsCmoliGfGcf3FSuSaSj1sVbvn3HCVaY2
	 ayCK0T1GsHZK0RTPG4wh1EE9l/1i8oEK3zfop7eB5nf00Gl4ctw/056IMRU+sLr6c3PDQ
	 otdu7KdaHfiyuzV8lAetXF3AckKU+dPOQi4J06Fg7/IkOw9H1jQ8h+JitFasBqADyTG4v
	 Y8PkYBKxoC0uT0UCAlmaVy3Ys1PAZCCPX7SrZH+1zBeIZ7hy1MmSSoA15Q+9payTu0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lxBmeM19;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A49606A687
	for <asahi@lists.linux.dev>; Sun,  6 Dec 2026 17:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A49606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lxBmeM19
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3875029077eso8381500eec.0
        for <asahi@lists.linux.dev>; Sun, 06 Dec 2026 09:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577658; x=1797182458; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QDbJnPdDVAfXL6yXGoeJhdnPTFsNMDbg6XymwZs7vMI=;
        b=lxBmeM19UdOdXhmCvZZlhvM7/noI2vy5cYLBxxZj+UaYtajx8QqXI3C5sXgd6mSOGD
         quBQ8NDs4AxeQAf1ZqG6/CTMcpsFTYhtGM6+bkCkL5yN77LcRe3K9FZFrkYtaI0Y9Uk7
         V9WZwwIeVDT/8s2oTUXVbbKFO45oRYahiPHNDx9hHS2ud+whQiIqO9IKtrsGQyh1aoj/
         Z48oqpjLGtTlrDBOpryESGpdnN5wxrQdDmfUkQc4taXwGoxB2dt6TNQFZa0FEcplCGDV
         UC6A0YjmWOven8LaG/Sw5zh8IXCy2Wvj85v7G2cP6ljgusVHXSIX//SqPDxR0VRbk3g4
         CSiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577658; x=1797182458;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QDbJnPdDVAfXL6yXGoeJhdnPTFsNMDbg6XymwZs7vMI=;
        b=VJV0ZhHGBf6HLTHOVuxkHcq2xNAX1Tgf+HaZdYkli7yW01FqLlBgLJBFEu+Ie0XpEG
         D0LkB6vPavvafM6B1KC173IBIgpgRKCFK7KcRw7OI3KNzJQdiDS8TF4f/L+0y2iBG5Ey
         3CUMkIJo8Y3si+p9md3XplIaZZI+JAUI5WmKbGIzPYlZ3whpO/gETpV0OGB2OqsalP9j
         T00v3w9TkSCELZbIVCKd0L2fi1otJmnBv93/tGj2dKFmjhjQ5NVun4gNaOKLaIHTDaow
         ymlXqsrqmFKtGcLuW3sMg0sA1+q6fAAT3yKBwAkp7a0TA+xi3lpzz8sgRU1qc2RwcUZY
         WfBA==
X-Forwarded-Encrypted: i=1; AL+hErGUREcmdhSzwvA3bYBwZ51833Pc4ULygopxKnHEepQcm0WWtIVsfSV6XnJWF3bU7Yv1jFACLg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE+k7jo4Ut9HIInBrpKhRgKmDDcKc/YwupOfhxRvJ+zUzblLseA
	j8CcmDQCGI1iEblSNYn1V/05713RzRgUcGuONbcpkGdAS7dpJdcFKCz3qJOfI3KjbgxUx99SPsm
	dgdI855gYOA==
X-Received: from dybfc6.prod.google.com ([2002:a05:7300:3e86:b0:387:4aa3:f8f4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:8311:b0:36a:1709:458
 with SMTP id 5a478bee46e88-387521653b8mr7971337eec.27.1796577657829; Sun, 06
 Dec 2026 09:20:57 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:50 -0800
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
Message-ID: <20261206172052.3906812-2-irogers@google.com>
Subject: [PATCH 1/3] pinctrl: apple: Set pinctrl_desc.owner = THIS_MODULE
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

Because apple_gpio_pinctrl_probe() omits initializing
pctl->pinctrl_desc.owner, pctldev->owner remains NULL and
try_module_get(NULL) silently succeeds without taking a module
reference. When built as a module (CONFIG_PINCTRL_APPLE_GPIO=m), the
driver can be unloaded while consumers are actively using its pins.

Set pctl->pinctrl_desc.owner = THIS_MODULE.

Fixes: a0f160ffcb83 ("pinctrl: add pinctrl/GPIO driver for Apple SoCs")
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

 drivers/pinctrl/pinctrl-apple-gpio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-apple-gpio.c b/drivers/pinctrl/pinctrl-apple-gpio.c
index f903d29e8344..a2663d8b05bd 100644
--- a/drivers/pinctrl/pinctrl-apple-gpio.c
+++ b/drivers/pinctrl/pinctrl-apple-gpio.c
@@ -496,6 +496,7 @@ static int apple_gpio_pinctrl_probe(struct platform_device *pdev)
 	}
 
 	pctl->pinctrl_desc.name = dev_name(pctl->dev);
+	pctl->pinctrl_desc.owner = THIS_MODULE;
 	pctl->pinctrl_desc.pins = pins;
 	pctl->pinctrl_desc.npins = npins;
 	pctl->pinctrl_desc.pctlops = &apple_gpio_pinctrl_ops;
-- 
2.56.1.915.g69d5ec7298-goog

