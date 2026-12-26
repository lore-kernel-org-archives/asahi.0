Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307684;
	b=gQ87CZrRSXB7ai+yIIDWODcO3zSbpc91+LkuFO9gwkbkWUxXjgFxxc9RVVWRxJOu2pOa
	 AViewC/Ur/syEvvn0iy7+V1FZiAIgrJbOHbgxHvfyx6rJhQVTyFMhuJaTu6p9uADDEAy1
	 0h1yF0GhCNf4YV07fVjWPt+/545EJqjFwPz+0eq+MBP9m4VZLuElJVJyoD6f4Rn/+bR8S
	 X0MUitedIf1/XnDeW75bCEM/66U+6okS8oGCxg/qZd4ROuLQrODwOcaJl2D1j/enVD5S+
	 SrcHCIwXIBiaNchy2rgf5gVTliWfKA3TE1RUshX9I03cXI4ptgKlWYI50WjwwVVJH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NkViYoew7X3VJSkf9gqjbj4Wrtro11JuMk3vRlTq9Ec=;
	b=U7OSL/9ZqGCANwVqbsc5O/fpo9GGZe88tgxKbE5hIIV23TKUnGnH3JUNXIoDol5yFPFG
	 uKhgfCU4nFYpT34O49FavGwwCQoWLf6M4BotKJ728SCOEIE8f2UeqyyTzW36NTUN6bETS
	 HlMDduQB0TYF05lFa517W4ohkQ8nPiXXldMk2mTYxOdvpkj6xhEIlRYrlu9tW64q97TZV
	 +FL8cq9XEgd0KFAdvxdyNvWjOISJeo3a2PoRkxtwCQXT3+wS/Dw59d7s+Dij7M6ajiJyh
	 34MMHoDwEaIjT6TU/Ots5ymsx/Oh7CR1f0pIV2Jx1L30413z0H4BGjB0piRG5vNhl1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sed5qQt7;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E434E606A322
	for <asahi@lists.linux.dev>; Sat, 26 Dec 2026 17:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E434E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sed5qQt7
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d387cb0a3so669730eec.1
        for <asahi@lists.linux.dev>; Sat, 26 Dec 2026 09:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307683; x=1798912483; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkViYoew7X3VJSkf9gqjbj4Wrtro11JuMk3vRlTq9Ec=;
        b=Sed5qQt7lH6ebCJCX16y817GtsEceQfpp5pbF6jQeU9qtNi+9SZh5SPOzwpggFE8ah
         y2SeTdJWg4HolEi90aV0sgbSSfXc3FySPa5fb+Rr1OWvX8Ee5Ve3/7JfejW/lEysnefx
         WXMAhEBKw5mUu8sTqaOgdbBj7Voc9+/kPKh0+M8LVwI1SVKBgV0K3CtmgYiUQp0ikE0r
         d0gyuvdBAmDtuyEGBj8ly304jEqF5rArPTdGjrq+RPAF2xamBLJ5JhmPl9woJxNSlRXk
         WTpcNt4YUxCv6Kxjw0ud24FyMphSWfmKwOPEEpssfFN7m71tP6ud9h2LCGiZOtsGmVOJ
         MReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307683; x=1798912483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NkViYoew7X3VJSkf9gqjbj4Wrtro11JuMk3vRlTq9Ec=;
        b=bMgPn8UWa+rLS1X5NTKkuKuX/5bLpi5t3ouz/gObx6q9OIe3e1UFSiRiPb+SLgtr1v
         A6rh/K8i/6UGPO4Xlnggo+qk3/mBnSGjTbuNC0HV0mx3WxGpQgVEI/SXKReiVaFDBCKu
         E4JKDKfXKhAHZvVxeql6fTjRGj/mO/x+ByYYk7wUdodHQQcuoDKZJra05NNpxozf9AZ/
         I/U03TbSXh5/vzSt2Zgm4M2OKtBgcDKSbn9wnNMVbRWG0PPzgD6HqU4Jcus/j2X8okSq
         7gdldPAZRSVb01weYNFl6VnCXhA5GQYlRMRiSfh0vw5KdhftnLXeUdE70jjwqg6rVr8L
         OyOQ==
X-Forwarded-Encrypted: i=1; AL+hErFwYz/TDuuXEpdY/Qq4SwCB/ln4+yVwDrlQ6LP0+Zm3Lnm++1MUxTp3AQJjcdCoaKQKAMYjaA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHWyKPNr2XCK4fM8pBOTN71NF5LSB3l+2BAnsdakyhml4vF9ccb
	kHK3FfzVg4LaPJLU9H8Vea9MKFTj+nwwGjB05Fr3TrrUMe7lYh4ZEfvE
X-Gm-Gg: AZFdTZfGsLpeZPQtoYB4UauBo8nNZJq9tGSRYMdyxr2vhjHtIUI5uXmZGZPhNPcz6b5
	Y9solPNpuKB/qbyjiiB85otgKRn8soD1DoWJ8TF6CdHIURvY3abrMeKdrkZulBq7SNx9crCgVvc
	9sFXP2zOKgaMA69XVpkFSx0U8YGyZy//q3uAHN8qgitd2SWoho+EneTc7cD8Z0ualQLqnl1Io7Y
	ro3BJZ7leZB329u6U2GdKhtohvnZT1rHtpETeZnTqpkweejpvRHLV1hb4zfPyGqA1ZO1rxx7SVK
	22jOl0HHXsUS8O09HS+i2xcAFUSVwycU+nsXGz5COSEoSY3BjYJQc0kKsI3Qwrp7XvBm+cvjbzZ
	SD07x+XV2T6OcwF0D065jztSQK5PA5QZ1bkl9bTTXbWe48xBZ33B08OCJ7z6PbbRLyA4OafcMJN
	kx9eNbBpku87Q5/57iRtJ8ubvMc2GBe4hxwwSDog01Sz7ugZeZbphPOAViOTov69vgH/UoUAWzu
	GWzQvgjGV/m4tHXgpn/zwI5o290VzYupmaMNFpN0emyBZ1D3B9EYcmWzOflfgdxYsJq8xGWeHDQ
	SB7Hid6cjvDmWr2DA+f5Lk6PHYVh5atYfR3P4Qawua4TjUfMdC/hHhReKsxiz2U6fG+XjcipLSo
	wW8wbJ/EWFcA94KPQZsILwGcoYi55QtSRE6tT1eiGP2ZPOMjq
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr16472467eec.5.1798307682885;
        Sat, 26 Dec 2026 09:54:42 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm25055411eec.7.2026.12.26.09.54.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:54:42 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	maz@kernel.org,
	oupton@kernel.org
Cc: fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	sven@kernel.org,
	j@jannau.net,
	neal@gompa.dev,
	michael.reeves077@gmail.com,
	myrialsarvay@gmail.com,
	yureka@cyberchaos.dev,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH RFT 2/2] arm64: Apply Apple Silicon CPU workarounds to M4 Pro, M4 Max and M5
Date: Sat, 26 Dec 2026 23:23:59 +0530
Message-ID: <aff8135f718bcc6a27932ce5ecdf94f79d8dea1a.1798307360.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798307360.git.sinha.aryan03@gmail.com>
References: <cover.1798307360.git.sinha.aryan03@gmail.com>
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

Device trees of these Macs got merged for 7.5, but the CPUs are missing
in the lists which KVM depends on.

Apple CPUs do not advertise the GICv3 CPU interface in the ID registers,
so without the list entry vgic_ich_vtr() gives 0. KVM then uses only one
list register and traps all the common registers. The broken SEIS
workaround is also not applied, and guests do not get a PMU.

Add them to apple_cpus and has_vgic_v3, same as it is done for the other
Apple CPUs.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 arch/arm64/kernel/cpu_errata.c | 6 ++++++
 arch/arm64/kernel/cpufeature.c | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index 0ded97d7c..c1837dc40 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -325,8 +325,14 @@ static const struct midr_range apple_cpus[] = {
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M3_EVEREST_MAX),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_ECORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_PCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_ECORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
 	{},
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index 866385b49..acadf08d8 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2213,8 +2213,14 @@ static bool can_trap_icv_dir_el1(const struct arm64_cpu_capabilities *entry,
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M3_EVEREST_MAX),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_ECORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_PCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_ECORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
 		{},
-- 
2.46.0

