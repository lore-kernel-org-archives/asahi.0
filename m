Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.248.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730344;
	b=D/znvQcIOiy5mVbwoftGojaXSsafYm28TBeO31JjekHRrL/LWSaeAdjm516cLsaTbQBD
	 +9JmMZU+SYHI3G9ySM/tDQQrl3gL+YYD2+vlJThIjPdZf+9llZOvCgb417yzaEquzoNc1
	 r5lgA3mvKoL+zq0YBf9BFat+EpnYVEflgpr4TNljh2TFAG4dCKtpCB64PpxenrCJuoTgB
	 5XkGy7z7d9BsIGxs9cZOIbu/Rq7fmWpghhmZvy7GuY6YYcs9kUKuu/ciV8IKHTPy6yYb/
	 fuSovAnJufvLjWDFwsMo/80Ct4ObSQCZPG1XlbZKIMlkur3Dxb8cwqRZ5hex1qCW67g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730344;
	h=DMARC-Filter:From:X-Lima-ML-UUID:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iQ8zeher3zLl05maOzSMuA8f9wBWDwkQFS3YduIj5+M=;
	b=4GevLwR9SgEq7dr0BBvAUf5v5sYeJDhoza9meud3DfHfA3ojfvikhIIc3InFVeUV4Q1z
	 QpPFdd5wBTyky32rcE4btJZMFz+apKuOI+/HPmL3Dymqs1wQz/B1QqOnJFrauP6fwIa8A
	 Cu2Jy3dm0+TMwv5FX/aW6XouRlLzmVDvfLZAVdHBfclVSUOYiLahPD1rx8sar1XARKDGO
	 pwkwgdr7+lydmT9Ps5tJ9z5Ri+W+Iiv8x2hJ3W19lZlElUotJgEczjfesAVzwPvGTAu31
	 kjEJv+tNvCuT2bbgDyINo0mqufvzUNqI3SLyZ7xtimiRXqJnuMx8lSlK0X1U2QDgkJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=deq.rocks;
	spf=none smtp.mailfrom=deq.rocks;
	dkim=pass header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b="tSb/ah4D";
	arc=none smtp.remote-ip=91.216.248.207
Received: from mx5.mail-out.lima-city.de (mx5.mail-out.lima-city.de [91.216.248.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955FA606A32F
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 11:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 955FA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=deq.rocks
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=deq.rocks
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=tSb/ah4D
From: Andre Eikmeyer <dev@deq.rocks>
X-Lima-ML-UUID: 9f6412b2-0d52-4b20-813c-39018453bff2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=deq.rocks;
	s=securedbylima-20251205; t=1796730341;
	bh=i9xLAOpPWAc3k2oEEoHwLw3gstoWLW4r6od4Znu6kF4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tSb/ah4DLJCC/7eIf4tBzNvIUOiuIvPayS2MWT5sxXCccrW4sT9QoKgVQJ/Seu22Y
	 NZIs1FTtTfmcqWRTuiabKHlbyOiIgITInB1twokh6tkCZeWlUBQZwjacj68TtdBO/o
	 rZF63BvIM+Mabfw0I3Jrm+pd9w0qCD7n9UKIkBT7sBiSfnW9Pc/o+HXgf+IBG6/SDm
	 mb6qsjCyu5RvnRWlwpYZ6wFz2n5bG7KyCzkXSe9ogynhvsCtBvf9q/JILpww1xiu4i
	 NmdXkO8r/1tleU4fKMgi3gvo5gT7IW47Axxu1Zl8xdhHkEHe+evNqIJMqlY8npEMpS
	 C/EE2G0d468tA==
To: sven@kernel.org,
	marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: j@jannau.net,
	neal@gompa.dev,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Raymond Berger <ray.berger@archive.org>
Subject: [PATCH v4 1/3] Bluetooth: hci_bcm4377: check hci_register_dev() for a negative return
Date: Tue,  8 Dec 2026 12:45:35 +0100
Message-ID: <20261208114537.148960-2-dev@deq.rocks>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208114537.148960-1-dev@deq.rocks>
References: <20261208114537.148960-1-dev@deq.rocks>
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

If another controller already holds hci0, a USB Bluetooth dongle for
example, the BCM4377 is registered as hci1 and probe returns 1. The PCI
core takes that as success, but the devm action that unregisters the
controller is not added, so it stays registered after unbind while
its driver data is freed.

hci_register_dev() returns the index of the new controller on success.
Check for a negative return, as the other drivers do.

Fixes: 8a06127602de ("Bluetooth: hci_bcm4377: Add new driver for BCM4377 PCIe boards")
Reviewed-by: Sven Peter <sven@kernel.org>
Tested-by: Raymond Berger <ray.berger@archive.org>
Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
---
 drivers/bluetooth/hci_bcm4377.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/bluetooth/hci_bcm4377.c b/drivers/bluetooth/hci_bcm4377.c
index 72a9f269e8b..8c9833d625e 100644
--- a/drivers/bluetooth/hci_bcm4377.c
+++ b/drivers/bluetooth/hci_bcm4377.c
@@ -2410,7 +2410,7 @@ static int bcm4377_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		return ret;
 
 	ret = hci_register_dev(hdev);
-	if (ret)
+	if (ret < 0)
 		return ret;
 	return devm_add_action_or_reset(&pdev->dev, bcm4377_hci_unregister_dev,
 					hdev);
-- 
2.56.1

