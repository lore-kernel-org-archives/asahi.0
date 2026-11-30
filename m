Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053398;
	b=1cttUDtNIrG8hdF3D2g2RweniZATrc5vHtRvsjhC+TWs4vO1N8RpHG8wI1wuvxXHIUDy
	 SDmBhOsHXJ3HefggbbvPcaEaVFlReurv/lzLr2o0ioDtZjJFhjfuHp0x3hUYIu6APNkbi
	 HzDbrAS5pnj1Huy1hvTGHAcDzAr/8W5z6W0ZqXYYQKA0FF8s0YNiGGrAeYV22sruyF72y
	 VKKPOt5SZSAvENNc90Bl5i7ILL4NL0E5GG2O3IoNS962So576pQm/C4sVf+VhqpWyPigZ
	 FVVtfatpODyjYUpsxsN1oY+i1Knd86wdLUYATnrLiuhT4H3UQ1QaRbPm63G85b0QJSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053398;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XHKJ/NlYjUkWL+PgZtlqmysHcYhW5dEpNpU1DdA2WdY=;
	b=nXoPytmf4NZANGvEl3rRxlSE+yiKD9yUjrXh+AFOmPPoWJ9n7efaUEer2aK1ovgMICrk
	 8cYn28xdat8xfYjOp8es1C5YbPcr9Fa1n/7JitxX0wsTBWflK469XdN8AAulaL+v3mIeL
	 S3ihOxQSN3MZz/zcbaa+mEfZTnC/XUa/oqjm/2CInuCp9tkKiwbRjbUPQ+nzLIWoLYp8Q
	 GtJ6MUJU6Qex4jd4O34q5gCvZSQJ6sI/tHtgi0z+7uhjm2jea9OrMTJqGyl23H5EPrwY6
	 MG6BU0qdpy9aHgLRq9bkEhnow3oTzX4J+PAUFfNTVPZzUVL5p5CRnMHI5rkTGQARabg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQTmjfWo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D879606A32F;
	Mon, 30 Nov 2026 15:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQTmjfWo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796053397;
	b=M0rOxhh59z1RsA5mV0JxeUwxGTmItV7sM5JZSvmudWVgZG+YdWt8DywyzqTHfkADdl13
	 +pxMoG9xXg/KAXRQTFgVM9UePVI18CAipeNwvbyNgeErpOJ1riV5qpxlQ88KK7g8ah+vl
	 chqbyk9k59ASfdldSowrd/1yNxlTKjmJ+MpGtm0miJR39Au6VA/6YkrjbWsAAA1B1nym5
	 f4JJKO0FjAa10XUFozflLQ5mhDzVWMwt52H0IbKPtC2fP4oEQmaeTjVQBaIQu94x+HmVw
	 Kj5aW9du9GYWmw6NPIlygp94mI1dbS1tlhi1Xkb+7S4oeXD9dHE3xHHRrU1EN20PF4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796053397;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XHKJ/NlYjUkWL+PgZtlqmysHcYhW5dEpNpU1DdA2WdY=;
	b=wDITwFDV4IMdYdUZDeiZQDqDNHOJAZxJSOytKfuIh5tjPPfUYkjiFxgew/gmdzDKSOi4
	 pjQkpsVZqAVlGUMExwmYFBcmLBAw5SGNq1r4yGskekQ5a3Xsgo+C+SQYBiaiezz/qazRf
	 wOoJOdEBd2n4FaDOt8BSOc2UogaG8/Lx7pqJ4PwUnlv1wxkq9/vdtlHUcRcgBzuu5YaDk
	 lW5ZQob7VRtOPyVFPvwKncfYAG8W4NRzzvjVqCUr6vGrMRTGvZ4HcQCqnBFef5wNQbEo3
	 1CrpYLgKsYs1ffw0VmAGD/tAOr8FF8CExVVWGH1jqnLuYIQSliBoeQRH6tMse84qyNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 64BC61F0089F;
	Mon, 30 Nov 2026 15:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053397;
	bh=XHKJ/NlYjUkWL+PgZtlqmysHcYhW5dEpNpU1DdA2WdY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=HQTmjfWoD/YxAixLS/vfWF3BKmI4dsMVNS6o9Y742Qf31iO2fG4kQZNMIi5EWs28G
	 ssZ7PqgolaTZU8zkaKf1bG2sPn48kqOABpOCFLOxlfN02Lp23+qaYL/88DS+bbD0Ry
	 jIczxmCgZW3vox9BLzez3zGw2rDJdPJHl/D/yrh4k9etmghKEAjySqxpWCG/qsPJYz
	 t34wMNzGS7+DvFSBDwk9PIIlqQbaRR7cOld0B16EusnLhX0otrEQLpbtEQQPnWI8Fm
	 W534NuN/g84Xn7f/4XB66i4FGxuamw7DCl7sYR1BMEXLMJETkpU/O95k/r2nVI2Cdz
	 sdWLduDzduACQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E3B844E932;
	Mon, 30 Nov 2026 15:43:05 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: heikki.krogerus@linux.intel.com, gregkh@linuxfoundation.org
Cc: hdegoede@redhat.com, sven@kernel.org, j@jannau.net, 
 Thinh.Nguyen@synopsys.com, asahi@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] usb: dwc3: apple: unregister role switch outside
 appledwc->lock
Date: Mon, 30 Nov 2026 15:43:05 +0000
Message-Id: <20261130154304.90482-2-iasnezhkov@gmail.com>
In-Reply-To: <20261130154304.90482-1-iasnezhkov@gmail.com>
References: <20261130154304.90482-1-iasnezhkov@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796053384; l=1810;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=X1uJxvR2rjH1VgpxBWmw/6dL0lJt0x+rOvXnbrRRPcc=;
 b=qgZv4rMpWcpJH2OkMRFShE84l7DBrX7hfl039GUSyBNuc2iTqplQo70yY9YFzxnd8zMr3p5z3
 HYk6nLkLi2ZDWYHk/s+/qEGzvtHQ/zEUkx0KdJjeOANsRuUDl+hsD/v
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com
Content-Transfer-Encoding: 7bit

From: Ilia Snezhkov <iasnezhkov@gmail.com>

dwc3_apple_remove() holds appledwc->lock across
usb_role_switch_unregister(), while both dwc3_usb_role_switch_set() and
dwc3_usb_role_switch_get() acquire appledwc->lock.

Calling usb_role_switch_unregister() under appledwc->lock creates an
ABBA lock-order inversion against both sysfs attribute teardown
(device_unregister() -> kernfs_drain() waiting on an active role_show /
role_store callback) and synchronizing usb_role_switch_unregister()
against in-flight callbacks under sw->lock.

appledwc->role_sw is assigned once during probe and never modified
afterwards. Unregister the role switch before acquiring appledwc->lock
for hardware teardown.

Fixes: 0ec946d32ef7 ("usb: dwc3: Add Apple Silicon DWC3 glue layer driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Changes in v3:
- Add Cc: stable@vger.kernel.org (per Heikki Krogerus).
- Move the AI coding assistant note below ---.

Found and drafted with an AI coding assistant.

 drivers/usb/dwc3/dwc3-apple.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-apple.c b/drivers/usb/dwc3/dwc3-apple.c
index 1f474a8..035aeeb 100644
--- a/drivers/usb/dwc3/dwc3-apple.c
+++ b/drivers/usb/dwc3/dwc3-apple.c
@@ -487,10 +487,10 @@ static void dwc3_apple_remove(struct platform_device *pdev)
 	struct dwc3 *dwc = platform_get_drvdata(pdev);
 	struct dwc3_apple *appledwc = to_dwc3_apple(dwc);
 
-	guard(mutex)(&appledwc->lock);
-
 	usb_role_switch_unregister(appledwc->role_sw);
 
+	guard(mutex)(&appledwc->lock);
+
 	/*
 	 * If we're still in DWC3_APPLE_PROBE_PENDING we never got any cable connected event and
 	 * dwc3_core_probe was never called and there's hence no need to call dwc3_core_remove.
-- 
2.54.0 (Apple Git-157)



