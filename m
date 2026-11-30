Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035951;
	b=cnLubURSa5VPTWVaNG5DscnHGSFLDy6Tixh/FAIuG0LJwcugqGvpWnYCMA7A4vDoME80
	 eJ6204EhnZpljyHRFUUQbDLNsh89UbLsC2LJmgvDdU61Fu/NN6WDwrd9jcEH8paYVO91g
	 8R/VvEJDLxUed8HeoalMuvpYPQYmj2XdhP3esj7QCnsF8+Qc2E9owf24TSP09MA4l/QsH
	 erhsiswf9TaV/4c2zr5qLMM6QIcPwOn/6nCI0f0qbz3oqnensSTYK+R1PK4t0ZTmZVNsj
	 ukQiymvb/njRWhtZkn8C+ireAm/qZkY7kmSOJRLd5ypO+I7ozce3tTi8iVvZGNfThxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n7mBvgY2RfQ2aPH9cNZb4iU8wRcG1GqONVN9R7RO9oc=;
	b=H9FlbvezWVvQV6aRRJCuzZ1m8DQRUjmCDxot0Sf2bPXvEecgyvvFIFKNPkc9mmKWpeuu
	 Wpxicn7bvAK3VFox+1RgxOUVQFLTL/Llo9jzLtKO+E4H9W7L3pVK6/s2EMnPVlPli0wJ1
	 xmml1jiNba9SxxJnoxiHdzDUf/jt9vcwCgikft041N8SlHoKkipv1SPGiIH+gnOyMxxjC
	 YO31kKXbfeTKb8bOfxR8IHaoZRCiFmcTJOuCQoRQmC8ALZ9ezafGMnjLSXUwjTz4Auwkn
	 4+gJbCu8qrIwZ3ciDJyYP18XJdKZdnFdyIT/DW5YKBzWYAUzTd/2ZkMdOD1mYe4B+XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZCvSfF0;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD93606A320
	for <asahi@lists.linux.dev>; Mon, 30 Nov 2026 10:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD93606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZCvSfF0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so71030935e9.0
        for <asahi@lists.linux.dev>; Mon, 30 Nov 2026 02:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035949; x=1796640749; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n7mBvgY2RfQ2aPH9cNZb4iU8wRcG1GqONVN9R7RO9oc=;
        b=LZCvSfF00J88kdCAz8JDHZmJ2iSpAo72Ev1jvdGi8cPlwiPI07Nh7kuuwzt5TDe3d6
         cqEDi5zD2qUqqSUWR98dVmkp1Ia2ak+GclMFC024KxvuTbllThV+a5VLyygVFNs2ZFKf
         FvSyLAN+DRjL/y1VYrIvn/WV6fnJ/Wu6DCD7GiQj1MB+6R63mmpOi5qw7ti1aNxNsHzZ
         6c94V6nweUDnGYmRD5vVfZavsHv55TUt0exKhynBFsd7/38MKxt5uaQftDdyKN2UlDFg
         CaB9hzwXfCkNtDZvJuB9maWFd6XGAFwQ87jZxIWkFeoU0ApSJDRhlJAlQNltopjr70kj
         PoxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035949; x=1796640749;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n7mBvgY2RfQ2aPH9cNZb4iU8wRcG1GqONVN9R7RO9oc=;
        b=i8bEvKH/HSDpAKjH+58yVrpKz4r2K306R0F+P/gSo63a0CwfdjAfZ7ucYbh+UK+K6b
         gpzr9Wp5Gljw4A5EV66603ozqzttDAhsH1x2CjGdDt+EjTX6muBJ8WeeovNG5jkjn+Vp
         RgRxV9seeT3iyIWRd/bf3EhxAf2jhiBcL1FNLAvK5p8vB5sPaiboKB6nasX8vVZurRwl
         CFpIvrVMcJeMsmuRA+oFxsILKjU0i3QuXVpj0zE4y67Wge+bFjUMjm+LPoChi8I3+1Hp
         vSRRF/H9L89GZRLg/SE3lX1Xk18wYdzmAgdsq/u5LySz5GO0fmJMjS5mvN976elcizqO
         hxCQ==
X-Forwarded-Encrypted: i=1; AL+hErHgoj7ttqmxnw7gzGml/Dt4otz0ZnQHVAvMs0s7hCftl2A4v0Y41E74/ho7HSrdYlJAjqaEeg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9H3bS+jo9Fjj2NxV0MIc3Msq9HDw+Ye1fPTEpwAEWgtDdBWpwA
	u2+Wlgq+5yaUslXXx+0U4HUCH2LHDnqLRLCdNT+GmA/dOpyscZF1WvIl
X-Gm-Gg: AZFdTZddUJWZ4IGmcjGWlFsjPXrva9uftmg9fbWVOrLhP94u/LANoTO7GXddlAPy0Qv
	gDPzIaCcOcZA45vatgITQOPLr8xFNB+STG06q3mQD+5+Z7zQiucWsVI5xkB0ZU21hJDHQIrSI3x
	TVO4Ina7/9tmirN9roENs4kX9UzTUGG8VclOZmceywDDwAqQF00eG6768U/C8KO9srKU8NTatIg
	Htfw1i2JkhRLngrtPIO3hMwRVcqKfdLhUW+aYKYrMij/Im16+vSm3eqMFS+iZlzVQbVsNyPiL7u
	we+MLxztOOljP420X3I17aChO0pFHIvMTrLswukgNvwK9xfSTEN8yZwqx1LV1zATvc/ykGcy0ae
	0j70LEYOunjt9EE2JQL69jMrVkPsmR+KkoOzS32SvtR35eZXgJHnvhsD3sA5dNB5Knf/ZyQSthD
	jXle6/8X5cgB+UKE7CxF1NC2KezGXKCuAI0DDSA3ZXoqEhyLDwATIE/sGizKP3WfltcFRKsTdhx
	1cE7L/q3sKwdJv/4P1nL3TagpmP4eQu0/fNDpo8wEtVdGGfJzNNAxjvfjj4HdPzQqHU+fDbO19e
	ezfnT6zyE1KYaa1YZhduj4BaESLC5n9aH2ZyEt4rT5Ql4y0=
X-Received: by 2002:a05:600c:8b2b:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbc0b76e34mr100822885e9.2.1796035949395;
        Mon, 30 Nov 2026 02:52:29 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1270000735e9.13.2026.11.30.02.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:52:28 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Sven Peter <sven@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2] iommu/apple-dart: Properly check the error
Date: Mon, 30 Nov 2026 11:04:16 +0000
Message-ID: <20261130110418.3531-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The apple_dart_device_group() function expects pci_device_group()
(or generic_device_group() for a non-PCI device) to return NULL on
failure. However, both of them return an error pointer instead of
NULL. The error pointer then is immediately dereferenced by the
iommu_group_get_iommudata() function.

Check for an error pointer instead of NULL and return the error.
Small related change: the kmemdup() error path relied on res
holding ERR_PTR(-ENOMEM), so set it there explicitly, as the
function does in other places.

Fixes: f0b636804c7c ("iommu/dart: Clear sid2group entry when a group is freed")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---

v1 -> v2:
- Return -ENOMEM again when kmemdup() fails; v1 returned the group
  after dropping its reference.

 drivers/iommu/apple-dart.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/apple-dart.c b/drivers/iommu/apple-dart.c
index d8302128b465..779be265acbe 100644
--- a/drivers/iommu/apple-dart.c
+++ b/drivers/iommu/apple-dart.c
@@ -981,9 +981,10 @@ static struct iommu_group *apple_dart_device_group(struct device *dev)
 #endif
 		group = generic_device_group(dev);
 
-	res = ERR_PTR(-ENOMEM);
-	if (!group)
+	if (IS_ERR(group)) {
+		res = group;
 		goto out;
+	}
 
 	group_master_cfg = iommu_group_get_iommudata(group);
 	if (group_master_cfg) {
@@ -1001,6 +1002,7 @@ static struct iommu_group *apple_dart_device_group(struct device *dev)
 					   GFP_KERNEL);
 		if (!group_master_cfg) {
 			iommu_group_put(group);
+			res = ERR_PTR(-ENOMEM);
 			goto out;
 		}
 
