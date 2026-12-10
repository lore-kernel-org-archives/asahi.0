Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903791;
	b=3cqSDYg5+52rUnyJ+GbVxkECi0aw+f9IYzALYUvmvJOIH1VYuc42c3tWD0BRKk+Rejqh
	 9h2iuvSuP3gUopzMIeIgYj3xjBEQddLYUP+9lIfDFDbJnlHIhLKKL9Libk/16tX0LUUfb
	 MAfzZFpIjyvjYMiIemE+UY49a2HUV8W9XXDzs6+8EtJCL9kd2klYinlVBy641KPajBM2r
	 URaMQ4fXOnMHUjH9eEOvWcYDc9gkH7Mmx7m8eR7DvF5/LiirsAB+2dHlDkqyRfrDXx7nH
	 7GPGNbwYIm66FkmjatdX1JaEXv5gXQnK+vBAp/n59tvZy8HOPbdtnFj3P+5k1HSft3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903791;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=GWlT0/5lT01QIro/vtrc8wwtJ41rrTArg8XI/otXfNY=;
	b=Al5fjAeqyqXsXTxUCTcHqriOWOFUUGB8ugI+L0PoM7YRmJdxGyEpP/QOTjPut1sP73w4
	 GqsEKMuZgWsyNq8iz548Bi5JbC9qSMiKvtqzk3Wl5YnaGfMoFxhtRAdHVYE0lcsEh+Cjo
	 D56zt4yXywcNM4GRpqIrOuoUcTJBw2yMZZIDeWuCYGfxz0DrA8y/S4s4uIKH7NkmigV/n
	 LLuGr+NwPLIQQBPLGs4+XGLYjlyaLFcN+itU1zCJ+b4/bT5kbIhb+Ah7h45d841hIVCiD
	 HBb15fctCHFtqXEbR2CwHgbCy8CppX4C19Ctdgl+BKVEpL84fR/gbnmw/9xzG/6/bSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=IG8CcgCl;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75415606A32E
	for <asahi@lists.linux.dev>; Thu, 10 Dec 2026 11:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75415606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=IG8CcgCl
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70758dcf4;
	Thu, 10 Dec 2026 19:56:26 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: sven@kernel.org,
	j@jannau.net,
	neal@gompa.dev,
	florian.fainelli@broadcom.com,
	ray.jui@broadcom.com,
	scott.branden@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	duje@dujemihanovic.xyz,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org
Subject: [PATCH 1/3] pmdomain: apple: Unregister the PMGR power domain on unbind
Date: Thu, 10 Dec 2026 19:56:18 +0800
Message-Id: <20261210115620.123676-2-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25fcfd8ae03a2kunm8cd6c27a8083c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGR5NVhgaTUtNSUweQhlOS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=IG8CcgCl2i9b+cV6u7EeyZ6/aQgRIvhfFhqGzGMqEXRvTjKybz8AAajwCfxXzyJNxaBCq+MPrv6Qm8QZt4oSpr5sx1bGERII7tjXOmkGFSSC+xV5Xh5WDnt1Wev4d6dMgCO8CAFrxEehcCnX/jQKAjsNB2Ct+YkN8VN8qwYZp+0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=GWlT0/5lT01QIro/vtrc8wwtJ41rrTArg8XI/otXfNY=;
	h=date:mime-version:subject:message-id:from;

The OF provider and its domain survive unbind even though the driver
releases the storage backing both. Install a cleanup action after
registering the provider so teardown follows the reset controller
cleanup. Also undo domain initialization if provider registration fails.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 6df9d38f9146 ("soc: apple: Add driver for Apple PMGR power state controls")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/apple/pmgr-pwrstate.c | 27 +++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/drivers/pmdomain/apple/pmgr-pwrstate.c b/drivers/pmdomain/apple/pmgr-pwrstate.c
index 1f6c88481152..abb03b3c0b8b 100644
--- a/drivers/pmdomain/apple/pmgr-pwrstate.c
+++ b/drivers/pmdomain/apple/pmgr-pwrstate.c
@@ -190,6 +190,14 @@ static int apple_pmgr_reset_xlate(struct reset_controller_dev *rcdev,
 	return 0;
 }
 
+static void apple_pmgr_ps_remove_domain(void *data)
+{
+	struct apple_pmgr_ps *ps = data;
+
+	of_genpd_del_provider(ps->dev->of_node);
+	pm_genpd_remove(&ps->genpd);
+}
+
 static int apple_pmgr_ps_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -258,9 +266,14 @@ static int apple_pmgr_ps_probe(struct platform_device *pdev)
 	ret = of_genpd_add_provider_simple(node, &ps->genpd);
 	if (ret < 0) {
 		dev_err(dev, "of_genpd_add_provider_simple failed\n");
+		pm_genpd_remove(&ps->genpd);
 		return ret;
 	}
 
+	ret = devm_add_action_or_reset(dev, apple_pmgr_ps_remove_domain, ps);
+	if (ret)
+		return ret;
+
 	of_for_each_phandle(&it, ret, node, "power-domains", "#power-domain-cells", -1) {
 		struct of_phandle_args parent, child;
 
@@ -272,12 +285,12 @@ static int apple_pmgr_ps_probe(struct platform_device *pdev)
 
 		if (ret == -EPROBE_DEFER) {
 			of_node_put(parent.np);
-			goto err_remove;
+			return ret;
 		} else if (ret < 0) {
 			dev_err(dev, "failed to add to parent domain: %d (%s -> %s)\n",
 				ret, it.node->name, node->name);
 			of_node_put(parent.np);
-			goto err_remove;
+			return ret;
 		}
 	}
 
@@ -294,15 +307,7 @@ static int apple_pmgr_ps_probe(struct platform_device *pdev)
 	ps->rcdev.of_reset_n_cells = 0;
 	ps->rcdev.of_xlate = apple_pmgr_reset_xlate;
 
-	ret = devm_reset_controller_register(dev, &ps->rcdev);
-	if (ret < 0)
-		goto err_remove;
-
-	return 0;
-err_remove:
-	of_genpd_del_provider(node);
-	pm_genpd_remove(&ps->genpd);
-	return ret;
+	return devm_reset_controller_register(dev, &ps->rcdev);
 }
 
 static const struct of_device_id apple_pmgr_ps_of_match[] = {
