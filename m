Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307675;
	b=O0rWb2cDT2ROcfT55yOafUr/xIY/2NfvCYWtQxsyZtDYkrpGhfYhn3uTp9TIkav2lDKa
	 vZmi1rzS8104AjmL7/ivppejvSAkl4AOEU6eW2T/OUF84EVDxocATQ1nQF6oRy4G3ozsk
	 YOcxTEmqCLlqxwlsn9fKxu4HiGOZxhbP+QEd9J1hwn9zBDhZgjg+hpy/ac7BVJsAu77ob
	 4z61+I9IbVEW762vvOSxUD/BM1YxuACJ4eykamQkg4yFzLv37JYcAFQMtVKsP6X6HAirm
	 Giks4+MvY0cE2RgLtqEGLmk0yk0EsfWg1Z0TJRjQ5sucoua3iN3R2jgz7vbqm13tFxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MKG5Q1qvw0/fCLBeiM3OtsKLfyKUBmG1mEQBxJI5eh0=;
	b=qNW4rP+qPMEePg7zSLLJ992DetSnYmCGguGz3y60HUlIo5UN8zjGcf/lESaovWBsQNTa
	 Sf6yL+Q2fg/xyyKU74LenV/oKZD7mNujIdq1acsw90FKY0vREut8vh3No0iSJ8KgsH504
	 eq/xbWQtIwxsTd/jGTolaPIFtLnWMPQCwFGQ7ylwxuhuSYE9jCskHy17AaV7FvXFyE5WB
	 bcJ1cMTW1WpvH6UEIAfZTluka1nhMo1Yb6+Labc7kpg6sUiZj9SBqjQ73vuA54GmPz0qb
	 XK1zy4sUKQ7QkHc9PZ9wcVhrCBtW0mPG8FhTBVIXHdN29Kj27FAnI1NRhMMCd3gG+oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0Ta7OOH;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D19B606A320
	for <asahi@lists.linux.dev>; Sat, 26 Dec 2026 17:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D19B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0Ta7OOH
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa699ce1cso6986114eec.1
        for <asahi@lists.linux.dev>; Sat, 26 Dec 2026 09:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307674; x=1798912474; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MKG5Q1qvw0/fCLBeiM3OtsKLfyKUBmG1mEQBxJI5eh0=;
        b=U0Ta7OOHMdHHHyiW+XA4nfUrXvQeF9u2Xg1tcvQEgAak0dXLuCbtpgwAYK0BD3jFOn
         BF8W255gHw63TiIxs3Vugexxt4hLI8y0arhYcJ5+sEwOj/JBIhvbtBsS2e9T8NKSfdzO
         z/g6Ir9OV/pOcszhSRG5ey54NJByHNjGU4Y777HtxTLLrmAa2YJEeWcy6ECPvxpneqDw
         gJ2EpVxJAgBhjpahJDvtPIvfClX7nlP7Jvns7nFjpUgD/mvnDGKSnRuVSF9T4fm3Iuur
         Dd7PRjL9iYOHcX8sL7MVPxFndmf5KfAnRuM5UbjDGCIdYM0ULTkPfHy+PSO0O20wXbJ1
         7BhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307674; x=1798912474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MKG5Q1qvw0/fCLBeiM3OtsKLfyKUBmG1mEQBxJI5eh0=;
        b=v3KjxGCQX5FWy3Fe8lWX819DK+uD1yC4dEt+sU5uOE0tAjviuzOKYLyBOJWQeupJ+b
         CgWh5A7fSgHfWVx1tnORE07+edGDiYr3strwngyRmFlN1xRaOQpNl12C4rv1Kh5kj1s2
         hKmpL+kz4GVKkdHv+4ZN4YQ4EvjAdiVrZqHzGwWQPdokn+e5xkLcejjS82id148LB8Tb
         wK5t3I1MrRz7s/bCXeZ6kmM/ZGONzhoB2B/qZk0RM2sFTmPaN4ky7QTkShQAytWOkQ5i
         zd4iV+Zi64Jo8nXgn9G0CctdISs799zQOtGR+l3NIoQEajs31C53WG8fB3jPtzDrDlvc
         YfVw==
X-Forwarded-Encrypted: i=1; AL+hErGwl9cHLujXRcxDJCbHyJ/ntRiCa6stsDeAR2/ces7y9hY9D9BxBiZW18E82pTWRkrxd9Iw8g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHy/Ca/8tWpio8sILOerl1Reu9rGjy7yOz1hQv28XcwfDR43jA5
	GvwcykIC58XuIUuPPvbA9rvKqQu/elghNKLzoywOBkPCejVoQyp0GIQP
X-Gm-Gg: AZFdTZdjXyJmCna92ni7OA3p14ZmGROz1TRo/LkcB8douoDMLhNHWPhRIp5x4ONSkpN
	yroip0yKeeKtZ+QbIz28tJxT1F9gzAIsWYTQa/86BsDDM9FVd/dbHKgcEzqCv0qfAMhWbmvXs0S
	Dgt70ggO9yZhbByam2/55AY35bfuc0dBIkzdRmml6ffxJcE+COnPd7aBffFyi6EJ9Di0wRlBPZ8
	NvHfixU2+U1ITenOyGtmmVx2K7mAL80uN+YDtuFhgo7Bna5ni59zzPBbCmWRESN4CIRcNpaPBld
	m/U2ChuZ2GcLO3tmJ0YINhrzrSDT9wU2rBh6eXuXl2Oc0LCWpAz4MOMd1bL4EFT+WtIl76TtiWT
	rhfJg7Q2kl4cBwH00Le5Plw1JQG5B2NoykBMCd7T4XQnPoHmMzyWyx8oGjIxabGbZ7+QurUkEH2
	/m14rSRh4Y9cf5dGd8xUS4FuePc0+wNMdaLYn/uqvGoqfh1j52PJ9+9SpGpEJ3vCk4aM6NgXBQu
	wYWBcu7lOrKYTzKa2C870M+5/hKMzdY2tKUCSWij+NLD14/GQstrvO5Pfl/54zUSVsoTwke1rXk
	88Rf5+usUS3WvIdnkGi00JeEdS2XFFiplcd3pvNzdOtd7oe8a5596BDr1KXQeQcgMjjulS8QsAm
	g6j3X86IeRO9mL5Kx6T/hlz1Olk72Z5XaF99EUTz8zCbvEfBJ
X-Received: by 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id 5a478bee46e88-38b2788a73emr22689040eec.18.1798307674388;
        Sat, 26 Dec 2026 09:54:34 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm25055411eec.7.2026.12.26.09.54.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:54:34 -0800 (PST)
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
Subject: [PATCH RFT 1/2] arm64: Add CPU part numbers for Apple M4 Pro, M4 Max and M5
Date: Sat, 26 Dec 2026 23:23:58 +0530
Message-ID: <d565eddfca839e4859a4af9fa8042a920ba2a2eb.1798307360.git.sinha.aryan03@gmail.com>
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

Add the part numbers and MIDR definitions of these CPUs, so that the CPU
workarounds can identify them.

The numbers are from cpuid.h of xnu, where M4 Pro is called Brava S, M4
Max is Brava C and M5 is Hidra. m1n1 is also having the same numbers.

Link: https://github.com/apple-oss-distributions/xnu/blob/xnu-12377.121.6/osfmk/arm/cpuid.h
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 arch/arm64/include/asm/cputype.h | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm64/include/asm/cputype.h b/arch/arm64/include/asm/cputype.h
index 0cfa7b640..ce5ea439e 100644
--- a/arch/arm64/include/asm/cputype.h
+++ b/arch/arm64/include/asm/cputype.h
@@ -164,8 +164,14 @@
 #define APPLE_CPU_PART_M3_EVEREST_MAX	0x049
 #define APPLE_CPU_PART_M4_DONAN_ECORE	0x052
 #define APPLE_CPU_PART_M4_DONAN_PCORE	0x053
+#define APPLE_CPU_PART_M4_PRO_BRAVA_ECORE	0x054
+#define APPLE_CPU_PART_M4_PRO_BRAVA_PCORE	0x055
+#define APPLE_CPU_PART_M4_MAX_BRAVA_ECORE	0x058
+#define APPLE_CPU_PART_M4_MAX_BRAVA_PCORE	0x059
 #define APPLE_CPU_PART_A18_PRO_TAHITI_ECORE	0x060
 #define APPLE_CPU_PART_A18_PRO_TAHITI_PCORE	0x061
+#define APPLE_CPU_PART_M5_HIDRA_ECORE	0x062
+#define APPLE_CPU_PART_M5_HIDRA_PCORE	0x063
 #define APPLE_CPU_PART_M5_PRO_SOTRA_MCORE	0x064
 #define APPLE_CPU_PART_M5_PRO_SOTRA_PCORE	0x065
 
@@ -272,10 +278,20 @@
 #define MIDR_APPLE_M3_EVEREST_MAX MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M3_EVEREST_MAX)
 #define MIDR_APPLE_M4_DONAN_ECORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_DONAN_ECORE)
 #define MIDR_APPLE_M4_DONAN_PCORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_DONAN_PCORE)
+#define MIDR_APPLE_M4_PRO_BRAVA_ECORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_PRO_BRAVA_ECORE)
+#define MIDR_APPLE_M4_PRO_BRAVA_PCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_PRO_BRAVA_PCORE)
+#define MIDR_APPLE_M4_MAX_BRAVA_ECORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_MAX_BRAVA_ECORE)
+#define MIDR_APPLE_M4_MAX_BRAVA_PCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_MAX_BRAVA_PCORE)
 #define MIDR_APPLE_A18_PRO_TAHITI_ECORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_A18_PRO_TAHITI_ECORE)
 #define MIDR_APPLE_A18_PRO_TAHITI_PCORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_A18_PRO_TAHITI_PCORE)
+#define MIDR_APPLE_M5_HIDRA_ECORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_HIDRA_ECORE)
+#define MIDR_APPLE_M5_HIDRA_PCORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_HIDRA_PCORE)
 #define MIDR_APPLE_M5_PRO_SOTRA_MCORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_PRO_SOTRA_MCORE)
 #define MIDR_APPLE_M5_PRO_SOTRA_PCORE \
-- 
2.46.0

