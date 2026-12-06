Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577661;
	b=NcNMg3NLR9R1qIiYcYKL/+SZTJbYleF7iSM9f4qNnpc++FmpAfQQW648eAMLrRST4bYn
	 W2WYUEXrjoC3FnR6aL+hBuzAu05tEru3PD9N6yHq+dN88szqNzNzFD0XK9mHkUhFYA8R1
	 KXeU7rVqFd8k6VTD+fRmMlqhDvLudOCNe6DqGW+/MoIYiC+5gMAaG/XiTJ9LCk8UzZTuX
	 Ub4LNR2ewBgscpavsXhpj2UOugmave9/twl0qk/btTzJikBm350ao99MZhw7l5Zlwq4Fs
	 gHtD1LbzRcQwA8fv2E1MM71+kxH4WN89uVPgvEYsARjCdkgnYi6/5Rk3QfiO1S3837w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fFU7EEgf1bXOZhRbK57kXo6bPU/jD/Dtkdyxb7AxbXE=;
	b=Gs7zPf0VnXAK3tIqTAepcCcQWAqvPcEB2pXysqhUpSU4wsGIPmMib9JRJsFjnjy8P6GH
	 BPpDH4evgucvfqIR1HqKCAzv8WJAppKAqy0+V3bPeDXF1KTvZQkJNdY8N0IpOYqi81weA
	 ZubYjRPP0Xq99wLvJl+5rYIImY4dG0kgjXaz2XzVR73c5nw9/k78/1S3uChZA0msUXcCC
	 GJJMmDM0JODmSzSDYPeZzYJJVvias9mYhdKNMkxpratyFADwY8LotMCWIm8DdZgCvPVH2
	 0YK9lFIhCboaiPbx8oevsxeIZADOn33qnfYDRHv0pf/HyrO5WVxSdPklJ2YGGNLtUeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JcxItUwZ;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F418606A68A
	for <asahi@lists.linux.dev>; Sun,  6 Dec 2026 17:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F418606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JcxItUwZ
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so5502151eec.1
        for <asahi@lists.linux.dev>; Sun, 06 Dec 2026 09:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577661; x=1797182461; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFU7EEgf1bXOZhRbK57kXo6bPU/jD/Dtkdyxb7AxbXE=;
        b=JcxItUwZrYgwWYRCjdSMz+WS0rO1JxRFsfVFs97qAip4KQ5jptUArdo3VqyUC/zjtA
         h4SujEMiYavQpxSBJXz88Q3SaLnEpHWnqvXouxC3VRKJH8f3gUaezmbMkNHQ341YaIHW
         hFv0feDWObBMym7AvXu+rAQ6ORkeuiFaRv1ezHFxJ0rALwVW9CU0RFov3BPB9elauV0G
         VsDnfOJft/HZRL/oOr/XWtTzx7gaFfN58UBb3nJZ4q47fFHLTUNI58no04v/ThPUZMVQ
         1VcSq4RcXwbKRwTbtUb83QuEBDScDIISSRwhg156jZRJisYrcNSpaicxtflGzO7ee4Nm
         8e0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577661; x=1797182461;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFU7EEgf1bXOZhRbK57kXo6bPU/jD/Dtkdyxb7AxbXE=;
        b=JfMc2zOWPU4JGP+NNL8MAK8Q945WvVxOF99P2FHgkP+lSzXRqsVLqzL616U51yRco3
         +XYdanzM//q9+D1aG3G7KNYCvnswcL2vBH0U3CJoBm4YyqFofLfVQpVjPi4Lz1A/8fLH
         GOjZyvjunm0wmXNz1iqld3twVnkWJmL/26DOrGNqLw/Gp1UalKJfBsQ+DfI5hQ0lBJSX
         8Pkx8vlPSoECJN+LmG0TX0plgPam+hldu1gfDa9H3YeGrIJMMheDEQ6JjTharC7CtVCp
         Nu45xO4eGwJc8ihR9o1VNWu5hAHuqx8p+u9q9MQX2Gim5n52ytC4DD4q0RM+//0u9mZ/
         NOWA==
X-Forwarded-Encrypted: i=1; AL+hErGBLx/K2imrWlME6NkkidCSS/8FgJzqxKNjpiCQlFp/A4YHrlObHLeXyxyZyhmNBuWIXQ59Cw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFsc35aQ3RfM7ysSZ71LwiZVXX2i4X4q6BsVtefxz74QD5QERf3
	tahd8BiwMokN585clvcN8Oq6QWZUeyu0PsGrhB5EtIPIx4QthAHoHPZYihK2HFAr/fH/QaQCnQA
	0eec8X6WrsQ==
X-Received: from dybpj8.prod.google.com ([2002:a05:7301:4248:b0:36c:a092:ca28])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6f0b:b0:387:474a:c46c
 with SMTP id 5a478bee46e88-38752139e7dmr8586121eec.12.1796577660095; Sun, 06
 Dec 2026 09:21:00 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:51 -0800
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
Message-ID: <20261206172052.3906812-3-irogers@google.com>
Subject: [PATCH 2/3] pinctrl: max77620: Set .owner = THIS_MODULE in max77620_pinctrl_desc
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

Because max77620_pinctrl_desc omits .owner, pctldev->owner remains NULL
and try_module_get(NULL) silently succeeds without taking a module
reference. When built as a module (CONFIG_PINCTRL_MAX77620=m), the
driver can be unloaded while consumers are actively using its pins.

Set .owner = THIS_MODULE in max77620_pinctrl_desc.

Fixes: 2df723d49cda ("pinctrl: max77620: add pincontrol driver for MAX77620/MAX20024")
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

 drivers/pinctrl/pinctrl-max77620.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-max77620.c b/drivers/pinctrl/pinctrl-max77620.c
index b181cde6d7c5..1741b430e379 100644
--- a/drivers/pinctrl/pinctrl-max77620.c
+++ b/drivers/pinctrl/pinctrl-max77620.c
@@ -539,6 +539,7 @@ static const struct pinconf_ops max77620_pinconf_ops = {
 };
 
 static struct pinctrl_desc max77620_pinctrl_desc = {
+	.owner = THIS_MODULE,
 	.pctlops = &max77620_pinctrl_ops,
 	.pmxops = &max77620_pinmux_ops,
 	.confops = &max77620_pinconf_ops,
-- 
2.56.1.915.g69d5ec7298-goog

