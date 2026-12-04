Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413312;
	b=UuxZpfx9Y+iYEY39qACMMpYIMK60HAsGiqYLY1M7aPauioiCOFWqLA88oYj+8ZD+j4w6
	 2FKhqysfwBI++fYLKH4QFdDF7ylRcHBm2KH+9lTEijNEChzTQpNwejnZDx8cv7pWE8Z0n
	 DR+/ci/6icgT1yvbaKj9022/cvXfLnKsqj5cP8wHgla02MP8R8dF4eBDux7h0IKsxUlxz
	 PmAAx0/GnvCDlk5vTDUoUxJOITCU8vGOPaO1rjRr9xFRq+XDEa8DE7utjK1zMnG58r1oT
	 IxkcLdi37l1YHgZ64Smawq3BmTFlfABtOrjmBQsVTzA8iwW5NkVX9bYJ2kohBhenowA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
	b=OcH2qXLHPN/CMLEw5WL1PV6NhH4KX5qbV0RXEJ25mLuVxdB16Ncuad5994wYOfxnXFjD
	 2eQb+DZUobBOHwHYMjI/Kn8JEEpMKIdXVZdxVUUdipUXrmniUGWwO5GWJ7/CWLTYrr/Z1
	 D4bwj0Cpj1NQWETqxnbuw7CNFvX3l4WAtzaKVb8PoaIS+X1TpqDZEOIlAtNiMwO5KlXhJ
	 Xcz9v1sh8B0l3nydMVpi4i4yffu8QkIlYzWKDYtqu6IjgCDryCk3vwMjMp0TnwZMcDtl6
	 MW4i/bCHIvUiLTahStLfCG+jWHCauX71QmmKLulXU5ied2Q4kbMn0wsaHSt1bHYZNHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMJ54LgS;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD6960A2610
	for <asahi@lists.linux.dev>; Fri,  4 Dec 2026 19:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD6960A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMJ54LgS
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38692f62b22so2632992eec.0
        for <asahi@lists.linux.dev>; Fri, 04 Dec 2026 11:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413311; x=1797018111; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
        b=bMJ54LgSH+OfbdlaHFP2iRgkOjeUpcdObWRv1/w27kXyA/JKIw/fhVk/9mLpMapTfW
         enZWy8v6SJtcUv0ny+jME/WrL/isOT1gxiNj3OfqT4ieuS2O2warZ9m4OyPstK1t5eNG
         qLF61JXoht1V6I7aIBvTj5N1FcVnhnjX74GR7vIyIQARFm9ZRCEhILVLL3ow3gPVYOxj
         dt7BhdgN1Smq+dS30PhsITuZ/pJC+gqayg140yG+LjKTFcHqaOe3cFGc5mcDsaNW1p6I
         RSDL1nAqG6DqJZxW2uReA3rYhFCzPskfqrDEjdbQYyo7i7+EfynlCxI2eol8bqf9jvir
         F1OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413311; x=1797018111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
        b=I7g6a5Z/TkMVBbAS/bYT96ij1s/X0SDboVfVp97MncAt55OoOV4KlObHCepvUaSIMQ
         E+RYvOk8yAX3F2h53R7euGlD9jSk2KLnGSrqnEltOerk2MtdlotG8VLMbzbFzymYOZoE
         hc+Ia73HOTYBiKv3pUmfxkR8VferG3srvYvkqmeyym0hYPinucJEFMvKDvL+laPdHH14
         NRZkCcRmetpnUgRpojhLABTOkIn3XdAOHa1DuKMAUqm1ZnmKUN5JU7hZ3Jvo9YpEsJB+
         64uI4F8hdD+vIhKYCZT7urWdL91Mlpx6ij7irPAh5ob1Q4FaGXCf7mP0mMaQGUKjKDnv
         1iVw==
X-Forwarded-Encrypted: i=1; AL+hErEvNKkvQ7XTt+WkkfA0/aAhzAwOS80WXCCpdIEf4/8RfiWBk5TtNmHXbgipXQ7AualdkTCQcQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEczEtR1RP5HPYkU4oH63jzzMpXshCKgr2s+oX62tBKwJYGqwgB
	DwLK3X1b01hpKImLFTrE6Enlsp9tDmxIUuYMnuWlP4jilKVQ19Yg5p0=
X-Gm-Gg: AZFdTZfbm+zJVAp9C9I9ad21iSlK6T71cxjcF2O5ytJMul6H0q9TJFhWPimMLxMK25a
	Aw0kv8n0ok1rbtdzN5uVhpmJfJjN9ijFIRTY8vzEcoc42mRH8m8SlUO3op8OkzM8yDahYhEK0QK
	euhuUz07vqNevRflnBW4HmTf6MXGAuzBM/2rx+Hch3ObNU6kF6y6fewJLcUc9/OMdKV4oc81mOH
	ssyqCvw+X+WSj6IuU3qIFF7aazlGMSJsrUPUBzE1wkgZg9SR/cu8PM2VP9PC4npNDtmD+sj5S5H
	6xjP2wYO7NxBBqzuF70RJQeCjE9Qva2PnblBi8Y5UxAerqiNaUHvxJNTxNNbFLA08oTkHkWtqTF
	XQDwQvcoa6VRN/EWd8TIMRsKjD+8rR0bMGoSQwFDkGbDU0oUeyx8gLpbHabWcvLVmAP4oKTie+w
	pKmSBpHcsg268Npsn9Z7fC8cMO7n7tluyiQ+PvOoPN19/Ntu+GkYYD8dQD7JWLuDE5L/7iCQSvp
	yoiWlrf7Tf44BMK3O2HgJkricLQG/o1wLeBgey955//FsqOSiC88D8JsMp1Kth2gyz5iWvF+4bA
	DOBxXDu+gVE0R+i9sIPf82m1F5Oz0Rwgqs724VezsQXCj8I9wLr6BviBqxC6vQ==
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr2964192eec.11.1796413310765;
        Fri, 04 Dec 2026 11:41:50 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm10733124eec.8.2026.12.04.11.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:41:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: k@chaosmail.tech
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dev@deq.rocks,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 10/14] power/supply: add support for x86 macs in macsmc-power
Date: Fri,  4 Dec 2026 14:41:35 -0500
Message-ID: <20261204194135.2846-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
References: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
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

> I do not see a dependency on CONFIG_ACPI. And it should not have one
> anyway, AS does not need ACPI.

I agree that AS does not require ACPI for anything but
Intel macs require it for adapter interrupts so i will
just guard it using CONFIG_MACSMC_ACPI.

> Is Apple actually using every single one of those formats?

Yes, most of these formats are used by very old Intel Macs (pre-2015).

