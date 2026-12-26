Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309384;
	b=g46N0vVGoyJcrbwhfYt8YS+SY90a2AM8+9OVGhykEFXwavE0mkfvPVC1NHlGPbaSIF76
	 2GKppUtbrS8ZEShjmG2Lsz6UB8x1YOUETLljDo6g1lOy/SUl6g8thAvKobXif/C4ZBKPy
	 NWu0mpP+N4le4ntzax8ph3GWEhCp/UddADuJy/6x7dGU+WQrQ9USyFXSaQyhtzDHiZuJ2
	 QuOTnSMo73WE1MYCRerx60tBVNB0Lo8rRB7zKJB/wCpiEpaeNe23SH46GrGCjMaX1ZF7o
	 IxEw+iMJptVPwZdn3GyBio4jR+FCrXcZn8YmDXAOuPkb+OooFv5T26cpVXnvCgLvTZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q/neG4+Qifs9hPf1+keVulFUF7pk3UokQnwwRhmi/ZE=;
	b=5hKoROMeN6laAW18DFjq1h9orMArHvgTMmnh9DqtaXjUa9cMsee1ddjR3S/Knhtj3V2k
	 u9H8UNYjaMYKWqFhMn5ppe9brQXx9zeee3b8jHHoydMdiTszAUMOjNvTZE0X97w1F4iWu
	 /oTPHaTmd0q4GV63TKwffIYGtNKYHUQSGOJca8OoHqiLaeamk7Ry8RJI97ETUAhW6rba1
	 8ugGldQp4HCKsP5lzlsKeoTINtOfR9KYUWuHlSavK8wNytjQGLXk2lQywAG8oxqZBnPO4
	 2Q2lSNHEH+MAckpFKE6VjLOcC5PxP5KnffZjWBg+KE7Bm+JjFEKo6mg67Nh5RwZgRKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zypAziM7;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79356606A320
	for <asahi@lists.linux.dev>; Sat, 26 Dec 2026 18:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79356606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zypAziM7
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so4510681c88.0
        for <asahi@lists.linux.dev>; Sat, 26 Dec 2026 10:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309383; x=1798914183; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q/neG4+Qifs9hPf1+keVulFUF7pk3UokQnwwRhmi/ZE=;
        b=zypAziM70tG2Q6mKOQeptGaajFbNklbT3TZVFLj2c5+CAJeIBQNJB6okIYZn8hyJJc
         oEWY8abqO8YV+etwMJu+Kum5nIBms+/cGukv+ra1bmeSYTh5vgG2po8Ode/AHRwD3Pf5
         /pcg2aPgWkTKGdqNsXKb6EB5q5lYirjbSjUPgu7SUDxo02KxeibJSQUQHdpjW74UNuyI
         FN2k3St67Q/UdHN93B8KHcFTbKljcZlvOKfW3iS0w9HHRmh6vy3B46GAYteHM/1n5ZGK
         Aci+4UBOlOAO37pyBsbyrqntLGZhNucZWdStR+0W/sJ5o/CXbrCJkr9H9s6xsgdGLeMR
         LI3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309383; x=1798914183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q/neG4+Qifs9hPf1+keVulFUF7pk3UokQnwwRhmi/ZE=;
        b=KHzPg66vJuxcPZroB6MEqjLBSOsLsW2NckolkEIdZY6JCblGpoO5zxL93T/ihqrkoF
         DJlvl+kEKTWsnTUyjfxidNafICgKptSkU82NU3yfygdZd9JJ8WnEzLqmkPRkoEvOZsSL
         k3xZixvZ7LiCzmbbHXJYVJtnUybdzf3P89yzYP7F1rheWmGV1xhk24P7Pnr8o7CDgchN
         oE7QMiiIN5dtowhGEQmv+2xhk0HZK0NU/V75RXMtx/ABGPqCeuprh6HX6g4H1Mt3xwFd
         bPnXEi4o8sQyv32XHx8ZskudrbYVVl7meboqqDKS8Zr8zip6aiJ/uiXWC3f9GU6MCDUs
         jqGA==
X-Forwarded-Encrypted: i=1; AL+hErFCd3LtXFoWEcygXygu2Qca0zdbvXki5Bc6WTqNPrfckVWpw6HvL7aN4YbA1SKjQjXtsfp+Ow==@lists.linux.dev
X-Gm-Message-State: AB4q+uG4YYPyRYO8uo8kA4PU5IFtmZmkZxnc9ul/0EQwgFD5noAjQ5f+
	6QFVJpBF7cdO/Nb6VlFBfM7LiCnL+Q2EAFa1GoSOBreyfxBtUyOfCoGU
X-Gm-Gg: AZFdTZdclu1Gweyc1S3HBcuMSynDqsmr3Hiy8nDexHbJOPUbljZjxuliDtMnnjp7b4R
	Ec0aiQbvNf5c5J5V5OQ9Q99+a4y5nriahwBnR1haqcY+T40lYH/FWrH1jjadQMfOpCRp5a0ZPSd
	zFFZjNPlN7ay81pEloczJR8J+GQUkif7H15RcqAvkct4WepgmWwk3co3gVQSBAKxgZWcQRc/xes
	fY/dUnk+aAJBN4wJTNXzIq4D8LjGse14snZqRmpv6g6qFccYTt+PELbtsVWI5VNbBYiytmWttIs
	2oY8eXTD4NveDAoNjLmd4eDpG9LdLbg9bUu8/7aoBuxIY5J/BRzENOBZqms3b6/r2NO/fE+4Nyj
	WNzN7SlilWdxUCw+xZzMSqWhsmhVaoVydzPUvDbwQazUYaSFBPsR3+pwlD1DhBRGibxPW91JEZD
	XL3KcT8RQVz+J9WX4uUOPYK6diZD7cYkdZg0Z2JwB7nPGlaRNmA/Tww2VSZluWW3JhBtV89iC/K
	p832Upme1mw4Ea3/FcCI4cWEjPKzjZp5DPYUwLUKY8yzuo58myKztU+URFiCRdL+xUBFSg0M+k/
	NoUPTqCaxRa2K0kDsmlaCciefjVW0HfP4en2IuxcLUT0G6ZnpMx1FG5f4Yy8d8y8UACdx0XNJxq
	J1KkmGpHJ0ssNwJ4smrmWcI/AXbOHY8lEgNp8GDozsEA5CnIdvw==
X-Received: by 2002:a05:701a:6999:10b0:1c3:8010:ee2e with SMTP id a92af1059eb24-1c9b5de3a9fmr12376820c88.11.1798309383459;
        Sat, 26 Dec 2026 10:23:03 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm79050730c88.11.2026.12.26.10.22.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 10:23:03 -0800 (PST)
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
Subject: [PATCH RFT] arm64: Add Apple M5 Max and M6 CPU IDs for KVM
Date: Sat, 26 Dec 2026 23:52:23 +0530
Message-ID: <20261226182253.20231-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

M5 Max and M6 (T8152, Komodo) are not in the kernel yet, so KVM
cannot apply the workarounds which it needs on Apple CPUs. These are the
PMUv3 traps, the broken SEIS and the TDIR detection.

Add the part numbers and use them in both the lists, same as it is done
for M5. The M5 Max numbers are from cpuid.h of xnu, where it is called
Sotra C, and the M6 numbers are m6 mini.

Link: https://github.com/apple-oss-distributions/xnu/blob/xnu-12377.121.6/osfmk/arm/cpuid.h
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---

Notes:
    This is on top of my series "arm64: KVM support for Apple M4 Pro, M4 Max
    and M5" [1], as it is touching the same lines.
    
    In that series I left out M5 Max because its device tree is not there. But
    M5 Pro is already in the lists without a device tree, so I am adding M5 Max
    and M6 also in the same way.
    
    I do not have this hardware, so this is NOT tested and it needs a
    Tested-by.
    
    M6 is having three types of cores, but only two part numbers are known. If
    someone has this machine, please check the MIDR of all the cores.
    
    [1] https://lore.kernel.org/r/cover.1798307360.git.sinha.aryan03@gmail.com

 arch/arm64/include/asm/cputype.h | 10 ++++++++++
 arch/arm64/kernel/cpu_errata.c   |  4 ++++
 arch/arm64/kernel/cpufeature.c   |  4 ++++
 3 files changed, 18 insertions(+)

diff --git a/arch/arm64/include/asm/cputype.h b/arch/arm64/include/asm/cputype.h
index ce5ea439e..2536f8817 100644
--- a/arch/arm64/include/asm/cputype.h
+++ b/arch/arm64/include/asm/cputype.h
@@ -174,6 +174,10 @@
 #define APPLE_CPU_PART_M5_HIDRA_PCORE	0x063
 #define APPLE_CPU_PART_M5_PRO_SOTRA_MCORE	0x064
 #define APPLE_CPU_PART_M5_PRO_SOTRA_PCORE	0x065
+#define APPLE_CPU_PART_M5_MAX_SOTRA_MCORE	0x068
+#define APPLE_CPU_PART_M5_MAX_SOTRA_PCORE	0x069
+#define APPLE_CPU_PART_M6_KOMODO_ECORE	0x072
+#define APPLE_CPU_PART_M6_KOMODO_PCORE	0x073
 
 #define AMPERE_CPU_PART_AMPERE1		0xAC3
 #define AMPERE_CPU_PART_AMPERE1A	0xAC4
@@ -296,6 +300,12 @@
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_PRO_SOTRA_MCORE)
 #define MIDR_APPLE_M5_PRO_SOTRA_PCORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_PRO_SOTRA_PCORE)
+#define MIDR_APPLE_M5_MAX_SOTRA_MCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_MAX_SOTRA_MCORE)
+#define MIDR_APPLE_M5_MAX_SOTRA_PCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_MAX_SOTRA_PCORE)
+#define MIDR_APPLE_M6_KOMODO_ECORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M6_KOMODO_ECORE)
+#define MIDR_APPLE_M6_KOMODO_PCORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M6_KOMODO_PCORE)
 #define MIDR_AMPERE1 MIDR_CPU_MODEL(ARM_CPU_IMP_AMPERE, AMPERE_CPU_PART_AMPERE1)
 #define MIDR_AMPERE1A MIDR_CPU_MODEL(ARM_CPU_IMP_AMPERE, AMPERE_CPU_PART_AMPERE1A)
 #define MIDR_MICROSOFT_AZURE_COBALT_100 MIDR_CPU_MODEL(ARM_CPU_IMP_MICROSOFT, MICROSOFT_CPU_PART_AZURE_COBALT_100)
diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index c1837dc40..924d7b46c 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -335,6 +335,10 @@ static const struct midr_range apple_cpus[] = {
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_MCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_PCORE),
 	{},
 };
 
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index acadf08d8..51a0a4492 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2223,6 +2223,10 @@ static bool can_trap_icv_dir_el1(const struct arm64_cpu_capabilities *entry,
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_MCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_PCORE),
 		{},
 	};
 	struct arm_smccc_res res = {};

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
prerequisite-patch-id: 4c540a39077633f4805a7563adbaf00fd8a30048
prerequisite-patch-id: 3abac7e7a5083363dff0e436f3a304c046f16f2a
-- 
2.46.0

