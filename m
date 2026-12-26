Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307667;
	b=kJ+lOa0eFVVXQh7u7IBOrxnPTNCqVs0UftlXxKfXNQwEJ4GEL8rpWU8oEeXYEB5qYjIf
	 ljQDB7IOrvo0g71ZJhqNb4vQnxvCawv71NFZ2xCxdgr4BD46XxnlNgz62y7JOm5FGga4P
	 PJgM9636eLot3q0EE/WADiSNg3qCnpQNAuwN0VTe6rGXpOGxW6RZvY3uVDg5V6MnsdLVX
	 MYtB7PFS32045RydHfidEYKzP2goi+EmUCOivhyTEoGsJYFcXedQEkGYC37FInd5Xjf/3
	 PJhIuuXcsiBDHOL+YpSbpxIBPG1u2WJJDEqjfjw8p3b/+X7e5FjOHanbR+r1LmmbDlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/pdupuoKo0t5ox6b8eQaMOLtW7OSLbHrVVimXMKZFGs=;
	b=GPod9LYtXewD+6VlGqB9R9LNlt9TVgRcVjgR3KzAiLzJ1CjDmZZsyCW6lNFOoo0ZT/zY
	 n874Q3zUyKQ+fSTNwCoevosgNaIwP9iBfo4luMEiJjj3xC++6yKZ89lD3E1n7abeGNJsA
	 50tKt8fC3ZromConXa5cd3XeqUrSF21uV+QwBQCLE4UOCaL8MlELY2yrDnT8hynVCwnuj
	 W8M6hE+tAfI+J6TPZzYzVNXL0d6K13uAKwHx1KCtfy1QCZ9sNCo9tUu3xxBozi6io3CyN
	 r1/Bfj1XEaFbUaS3jGBfw911xcuMwtsf+eko31n/5G1BdBwdIhARf1VHa+VAgAz5RXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUwoJKrI;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2808C606A31F
	for <asahi@lists.linux.dev>; Sat, 26 Dec 2026 17:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2808C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUwoJKrI
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7995055eec.0
        for <asahi@lists.linux.dev>; Sat, 26 Dec 2026 09:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307665; x=1798912465; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/pdupuoKo0t5ox6b8eQaMOLtW7OSLbHrVVimXMKZFGs=;
        b=AUwoJKrIPu+u0DxYWxgD6eieJ0nj7+n+8MQkcKeMkjTT50vZ1Pcb3x3/MKsfuEmtJa
         kaSHuzE937acfbLktNJ3JjI1WmcZ5b7HGOnUJ0BirI566l0EwfblLHX0S8WxxLhzXMop
         9XFTceb0GX/cB32ODt5+DgeELRFa3cITehRuWpXp0TN+ppRVUsF4PmRCyVEbVE52DKDN
         l3Bkeunnc2o1Cai2txAKhEXE8pNarnXNp4bGCxx8I5YH5weGnJaryqA8/Cl6sc7Y+eOl
         05G1qL8YnMNaOPTQ0/ukhqoFUBl4d/6Wb4L5uplrzgW8i96W79taQAJ8uqO+olmc1l/F
         EN3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307665; x=1798912465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/pdupuoKo0t5ox6b8eQaMOLtW7OSLbHrVVimXMKZFGs=;
        b=d6ldp+JyOmV5aJI5ilTOP0y81/HcI9FVSEbsCo+JzRv6+XW4IrpnpdauIygw4ifjBi
         GdLEh4FuNpjpbSUr7o49lFukkTZuzugBdNZMTGSJFCuplcj4r4c7rOgaJZjmI9qlkzeF
         m5Qp+gzfGbG/nSqOZAFzfEbIoXdiqPyb14XO+G87XypuBPK6wrS2YMt44fZsIfa3GBgL
         IdLEIL95RI+2NHcK1gFmJjCmOsmAeRwitoc3IeAg8KltTTphDL/ikR6AY2KFQ19IrDTl
         8PTySKo5/NZMmdTRRYK5PRx5br+kiIRBwQEzwTYvPxoJcqsCPYfwYW65PYWfjPCjgLgi
         CFeQ==
X-Forwarded-Encrypted: i=1; AL+hErFheXN5+PfFZRp1NrNSsm5L3WACZJunoJ8d2+ZO2o4sznvjkOrnK5X2XWpn36XXaRzV6UZ6Qg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHlbLYBT4xMeLIdSbBGuJRDNadC0YGmsWqQRLjuTK9LQizrPnha
	tVE6ULBgP7iCiwAh7h6flzEdL4YkBFagqzN+VUprSLXqNoWAAa/6ut79
X-Gm-Gg: AZFdTZcKM1+Va0RSKZO9SMxRCgn4kkHhe63P4vc2KxryQA/0YOK3z2ICo899vOFRmyK
	yzqE5X14sNM15ZWBs6GcTWrirA27ZjZH7NuAtMGSPYRYdUITuAIkR6kbRQegh/xuD6zvvP2xS4f
	W6+HTaa2xv8VDcvYaQpzCG67dlFaY1utsp8SSQfLR87x4tvS1wJVNY9FrNtlX8JlzoyUjNd/O9W
	UzvvhhjyN07ZsMDuwkKz+r10UmY04JIhJj63fcORPCx52DUbEwLjWWk6KLWHxmedSYZIieG549L
	EH1oh0PqP77Woa8+F1Q4dBGnzgeo/prXtWJnk0DOE3GlLwRhOXLxqiauGbnyVUupAgcJBmeycew
	+9uAYiwKYqybzPcghlLGwHDDtOku0Y+0hrr0pSoiY7URzf+3Ap/gseLvU3uEWoobdxB3V59pfzX
	tdqHaQEqniLeq7iAYuYFDQvpiZZ7FOCbO+gBS58m1vJNRYBbcjR+TYE4sR4Kf8Ic8RiO9ApGb2V
	TwnZVfTzKXevcK244zopJbF9DttPM1gR6QNPSSpNDqNxmFpyxf/rWRLgTuKS3sMUF3X53YGLMKW
	O8rdWtWvhl7c2wCVkf6kAV7lKfC6Y0ymCp4Do5EhnSanBdxD8dqFF/5RXAUguDg4Gay/xpsKAq6
	WME0ogFm8N1P4xrR/0Z9JkAoJAtXwTDcsOGU1G5zInp6Cct/O
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38b181e771cmr23379307eec.2.1798307665114;
        Sat, 26 Dec 2026 09:54:25 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm25055411eec.7.2026.12.26.09.54.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:54:24 -0800 (PST)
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
Subject: [PATCH RFT 0/2] arm64: KVM support for Apple M4 Pro, M4 Max and M5
Date: Sat, 26 Dec 2026 23:23:57 +0530
Message-ID: <cover.1798307360.git.sinha.aryan03@gmail.com>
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

Hi,

KVM support for M3, base M4, A18 Pro and M5 Pro got merged in 7.4 [1].
That series had only the machines which were available for testing, so M4
Pro, M4 Max and base M5 are still missing, and now their device trees got
merged for 7.5. This series adds them in the same way.

Both patches are touching only the arm64 architecture code. The series is
based on v7.4 and it also applies on current master of Linus.

M5 Max is left out for now as its device tree is not there yet.

[1] https://lore.kernel.org/r/20261021-apple-m3-m4-kvm-v2-0-04905152cc2a@gmail.com

Aryan Sinha (2):
  arm64: Add CPU part numbers for Apple M4 Pro, M4 Max and M5
  arm64: Apply Apple Silicon CPU workarounds to M4 Pro, M4 Max and M5

 arch/arm64/include/asm/cputype.h | 16 ++++++++++++++++
 arch/arm64/kernel/cpu_errata.c   |  6 ++++++
 arch/arm64/kernel/cpufeature.c   |  6 ++++++
 3 files changed, 28 insertions(+)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.46.0

