Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577657;
	b=ugzr2aaycQweTg6bejFFeqvppfZ/b+30qY6ytib67ToMKKL9lN1qO2R4p9SgbwqqnV38
	 niOr9qI3IPKzwVoay6UZpqdJHUdgmad2ZSYJlK5YkKA1WVlsDW/0E63zu2M8ZWRaSGN6U
	 I4hgzwwh6kVa977ptg/kNAAFx95mgjG3a7lRnhXf9tHhPkTy8+HyawXL6fUfZMjerKWF/
	 zdKIWKB56jfz3YDcsS/QJTq+dswB4y4rtmg/zRFeNkJpik3/LbC4viH3/Q21MsrouSJS6
	 cSKyFICSRGS9fa5cn0k0ny0Rf3pVYzdhU62LYSSdkTM6ZgCAR8gYRsPhAxowo2fSX0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bkYfiXMPQbDHHADo6ZYwA0x3Qwnthua9oh9ZMTNSkqI=;
	b=YLnqhW/v+I24Yhbu8c4csr4CV/WQBNDdG1AMAVpC0tO8q3MGk9soOsFjn/Klc+hP0Ai7
	 /IYsvkX913tcrIAUFuZFRXoJ0fKqHR08FC4tHgaqJSAd2n2yWsktmYAF2eO5OyAYmy8IK
	 U+8SO7Rp7f6ScftEtFGm8QIE3onoq8jB2enUGIgjwtU6YeLf0Qt6pOsN63JSCODc98n2A
	 4B7mLb7Y932ca2XB1g/Q9gDJX9XmwOQzsTLDN0xC3m2I0qkVIMkF2Rogla4i+hQZTegLr
	 +9rAoakjrmi1+M81gu/u1tAZIaMcPQCPkD5MThvzf220Hk6EJA9QxabkbiPjcduVc3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XKXnRH9a;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B65606A334
	for <asahi@lists.linux.dev>; Sun,  6 Dec 2026 17:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B65606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XKXnRH9a
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so5249559c88.0
        for <asahi@lists.linux.dev>; Sun, 06 Dec 2026 09:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577656; x=1797182456; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkYfiXMPQbDHHADo6ZYwA0x3Qwnthua9oh9ZMTNSkqI=;
        b=XKXnRH9as4+aAl9qEcGuLXfHJ5V7I7QDhwKFkWtU9VdT+CcCC/z/4yhw/a9No3+sgT
         CxftaMv8thKhPmFSgH026olc2CZ/ozZ6aJVncGZA0aalpMGi5/pkB4KGavEIZieZQiPI
         uhplXN6ye+C1lM5oVpNrYl1gJvAeyUQnf89nCvqnm9xRiGl0py9fppLcb1N8KFWuq/+M
         E/kK5xKUkunFe1hvj3B3FPhqtg60iH2HEdhy5sWPdU0ltAqa8TM1VfUviGb0O4Zmd9RD
         /DKQ7AXhMNy5qyXWbGSdqOS7/eWb+qod12ge1Wt46JF9js6ZEXXteiWw9f4ed02kQ8co
         S8yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577656; x=1797182456;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bkYfiXMPQbDHHADo6ZYwA0x3Qwnthua9oh9ZMTNSkqI=;
        b=l8PjhIj+8eI+wArlXPq0SeMcLyhCgkyf4Mv3RW0AyzTJbRuxPtMY2rYqYv6bqVoqzg
         x3wXtYauL4Y4DSezp97SP4U1mZ7vHUGovjlxuRiLmJyZQCm6MgSG55rjaLKORRNJ4QKj
         Efj5aM97W8AjnhwiZfaVBQRk0+5Sy+tZx2hPTxEYAdiudUfiht4kQFIj/kDzv9C89G98
         ENrWrgHTkFSJcD6wUpRgFJ0Gny/r7VjVK1iryZGeO5/Vw5CSoOtL387s0DhxhQ2UoE8t
         /GvNQz6adl3XrgGSs1VfHsK8Ze4bRn5gclLG0f7L/lQYjdgpgVxoJI+QFW1P+z/24rh3
         YTSw==
X-Forwarded-Encrypted: i=1; AL+hErHCgMkCOuKX9Bei5EyP91MMXuhrAMG7Ivgifgs+XNmGX/WU9s8kht952/MefBjKXUj0WMD8CA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/a9gCuHZSfvKLjmu16j3PVBIXyqxRHGbOJEfGSmZOZoVes8HHX
	7ZWJydPydQusQRx/5RSZpKLCdhHJiUAsk0hNWh+yV9kmJV8tWJ2Ch1MXR+ycu9a/JTI8UHnHWbW
	LUe4SgActmw==
X-Received: from dloo28-n1.prod.google.com ([2002:a05:7023:a5c:10b0:199:f7f6:16f2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b14a:20b0:199:4f68:7710
 with SMTP id a92af1059eb24-1b5d7064481mr7655712c88.2.1796577655780; Sun, 06
 Dec 2026 09:20:55 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:49 -0800
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172052.3906812-1-irogers@google.com>
Subject: [PATCH 0/3] pinctrl: Set missing .owner = THIS_MODULE in modular pinctrl_desc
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
try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep pin
controller modules pinned while consumers hold pinmux reservations.

An audit of all struct pinctrl_desc initializers in drivers/pinctrl/
found three modular (tristate) drivers that omit .owner = THIS_MODULE,
leaving pctldev->owner as NULL so try_module_get(NULL) silently no-ops:

  1. pinctrl-apple-gpio (CONFIG_PINCTRL_APPLE_GPIO=m)
  2. pinctrl-max77620 (CONFIG_PINCTRL_MAX77620=m)
  3. pinctrl-bcm4908 (CONFIG_PINCTRL_BCM4908=m)

All other pinctrl_desc sites without static .owner are either bool-only
drivers or assign .owner dynamically at probe time.

Background: Following the Linux Plumbers Conference discussion [1], the
__must_init macro (wrapping Clang's require_explicit_initialization
attribute) has been queued in driver-core-next for v7.5-rc1 (commit
b8a53320a885 ("Compiler Attributes: Add __must_init macro"), alongside
its initial user on struct kobj_type::release). Fixing these modular
drivers now prepares for follow-up __must_init annotations on
struct pinctrl_desc::owner after v7.5-rc1 lands.

[1] https://lpc.events/event/20/contributions/2392/

Tooling note: An AI coding assistant helped scan struct pinctrl_desc
call sites, verify Kconfig tristate eligibility and Fixes commits, and
draft the changelogs. All three drivers were build-tested as modules
with LLVM=1 (pinctrl-apple-gpio on arm64 allmodconfig; pinctrl-max77620
and pinctrl-bcm4908 on x86_64 allmodconfig) and checked with
scripts/checkpatch.pl --strict; not runtime-tested on hardware.

Ian Rogers (3):
  pinctrl: apple: Set pinctrl_desc.owner = THIS_MODULE
  pinctrl: max77620: Set .owner = THIS_MODULE in max77620_pinctrl_desc
  pinctrl: bcm4908: Set .owner = THIS_MODULE in bcm4908_pinctrl_desc

 drivers/pinctrl/bcm/pinctrl-bcm4908.c | 1 +
 drivers/pinctrl/pinctrl-apple-gpio.c  | 1 +
 drivers/pinctrl/pinctrl-max77620.c    | 1 +
 3 files changed, 3 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
prerequisite-patch-id: 966f215f53d656dcba12a732318ffa81f727cb40
prerequisite-patch-id: 4ee682f4a68b627e44d1974ad553f2575020cb9d
prerequisite-patch-id: 26f9350dcd783c8ffcac88f7e3e2f1d028a199a5
prerequisite-patch-id: 982ad0108955f86a3cdc1e2cfe8e15dd9574f8b1
prerequisite-patch-id: 78896b3cca0ee57ee1f3b5e933db6f5418ab9733
prerequisite-patch-id: b9293b0b5bca13bafa0bf5eda354a710215d8ebf
prerequisite-patch-id: dad780e4bdec405329435dd8fbadf4b4b7ba5891
-- 
2.56.1.915.g69d5ec7298-goog

