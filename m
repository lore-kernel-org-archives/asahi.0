Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852837;
	b=1O6UjcJBHslvRatYRXFHtPVOXo9AaTvtby5Nib+ae/ZP8WKlYbvMm7jCuTyFkhHCOgRa
	 818OwXpWk7u9A3GG7aQaIpqW9506fsN9h3818N6YnNKe4IKj7SeHAeXWonxK4rB5CRe5C
	 ypr4AWg867co6IbiSljyyzJaR+LOwvcz7KFgJkl1N7zbzCir9/X7eVf6+Dlxmoqz61+1u
	 9G1I9C2NJHnmgbbtfSoH1Adb2eZBBaabR14uhkoD8SApSiH6xeK7JCL+FSVtZ3KH2+x4H
	 jiLxI0Ny9MEHz3YsSyNtobSbBpxGU1wdAqo8pqEWeq1MURY6gXojhkd4bLmhnrp6BMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852837;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=cMs/fwSAp4WUnPmwHYOdr4jwWAqMHAgGhR/NVSbDI6E=;
	b=zh7+aqXDB/e6kBlme7LwDxcOxlkjO044FRENyykC5wy/jgV0uRTBG1R5LMeyQOf0PL5A
	 XTrofTPMznCtGU4MajIRgfJzbhyiDT9E4GZKxch7r+egIxs1BWjsOHAhcrl9SpNeTqpnW
	 NhQRxc6xXdUTro/JYD08j5f3AwgvPIar/Uo3OE/s4Imv7cuVy5nxs2MtmmkBwTLve4GXi
	 63O8COMWB9wv6e3guvecEcO9SGm+v0aiO/T4H8ikQcDP5gOjUev4LjmGEukCZvZE+hLR6
	 AG3DzI1gRB9/3dmWO/qdbV+vxwqROWPSkgHZrCwBf0Oy+RuTH/lf1+EXgjRn0FLKE8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=K9yjadRB;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C39D4606A334
	for <asahi@lists.linux.dev>; Mon, 21 Dec 2026 11:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C39D4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=K9yjadRB
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso2845760b3a.2
        for <asahi@lists.linux.dev>; Mon, 21 Dec 2026 03:33:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852836; x=1798457636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cMs/fwSAp4WUnPmwHYOdr4jwWAqMHAgGhR/NVSbDI6E=;
        b=1L+OBQgikdP5+x1zrNmMi0r7Bx9ToSL9c1u2D8p3yO2XfvT47ZTvnYEZMgs3zCcnID
         dwWyCgprJtWjkjHx06Ee+nJDwL5NAHNjgnfkI1tTFlKuob5KTY6ND4W/rl6UBTOyKINQ
         dL5U+IADbQ1+01XFH5q2nH22fj9Vb7d8Mw9vTSO1uWbLycS7vZHuehEqPTduAKS/dH5Q
         AuL0ju/qdLXGHDrkaSv7mdhzmhN0z5cPqnjBuNJ4n/PDHt8UNBhlGrVEfegMkWfzrzl6
         /y3aT25hgoolyfZfqGXrUD0r65P7lYgGF8MwG4H9I5ci5ZryN7JNqTDIwFKe8buJV646
         laWg==
X-Forwarded-Encrypted: i=1; AL+hErHqKJ0DIFveQ+GID5QebC5fCw/3dF9Bx4EoYzcxhp3eughHQm6I1mYZdjmX1eGwg06mZ6QIfw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHg5qCbfMMuLRZVWKDGtzt/iSrGFf7W63jZJ52lIbY3K/ZzO336
	ICJmFvha4V0tf/BYnUH2XPL0XT3RW8DTf6vD2TdFr6wxjWtNyZZk/N7GlRM+4WMemN3KqHlHtfW
	SySUcNFTLMBsouGzu8Gp8B2IJdcUMhxVS4C2zsCf/ezOH/SS9X22u6EeTtN51vxRDlj/QUQgBGb
	ZJjkOUDOe58TWqItxL22KPRcO2cuBufP0mBBCRXe6dcqUVuaENYPmuVZ31UpEKt6bVS1PPo4lw3
	BtVGCVUN5l6eCSI
X-Gm-Gg: AZFdTZeRY/ya1nNKFmPuBtgvIs1OYhJvw6L7FUOtWKiWoSgdOzMaf3G1aCnJpyLkJzP
	ZYNUFwsobylWIXsN17eUsyvT0/5VdRaNeCsmrxKB38aMdPuACHa0Z6p0hL25sebyoYN8Q15UqVJ
	vuW2WMcqP2RkIfEeJdQaWh1ABCT9RkfejlL8byo2HyDY8rjE4Its5F/pkUVEroCeml8NpvCXWgI
	qcZancIYAPSUQTARf6hv16XUuLqk1nhD3T1wOp7IKkExBhmmrg9Q5ndrtlYLo2yV1+T+dpJij78
	9qzlg2xb+hvQatJBqXsS4pxUtyYsPoEdvZdIsXJbWfECKf/ldU8693ucfsInauEQXNIdjF4NDE1
	FM1Q5rOLLzsR+SEd9qu0XjC0nRdB5KkL0kPkj6Q4s/OBCkSOwKx3aPXCnp4+TTWX8dCAZrmVySV
	HILqsnwEo4pyyGLstaL5PKrh7kRj1+8hwW62EgWYAICHH8YQyj4fS7
X-Received: by 2002:a17:903:110c:b0:2f5:5dc3:b352 with SMTP id d9443c01a7336-2f58cff7f6fmr59839315ad.34.1797852835865;
        Mon, 21 Dec 2026 03:33:55 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f58a210c6esm3104905ad.39.2026.12.21.03.33.54
        for <asahi@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:55 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso1101329385a.1
        for <asahi@lists.linux.dev>; Mon, 21 Dec 2026 03:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852833; x=1798457633; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cMs/fwSAp4WUnPmwHYOdr4jwWAqMHAgGhR/NVSbDI6E=;
        b=K9yjadRBvPhuolHQybx8pqMowNQAVPpO3fMut+DTWBcWnBkPQgjteBw3xzABh4KRVd
         oCUScoslq1bAkJ/31Ym09PhziGaTAV+qXCVBw7PrWNhXY3qNFa6Q+20e6oBwo/PbtVUC
         T2BLitvOBPwnPpUFIRJfky0xFe/eGNgXXjK6U=
X-Forwarded-Encrypted: i=1; AL+hErEV89by7Y8Ztt2+6PgovaldxCe5KS5PW0fWPUOCGFpDFTlt99UqF1F0q4neBujIAWa3YVhb5g==@lists.linux.dev
X-Received: by 2002:a05:620a:230d:10b0:94a:e36a:1dd1 with SMTP id af79cd13be357-951ddbadf85mr871591785a.61.1797852833233;
        Mon, 21 Dec 2026 03:33:53 -0800 (PST)
X-Received: by 2002:a05:620a:230d:10b0:94a:e36a:1dd1 with SMTP id af79cd13be357-951ddbadf85mr871588285a.61.1797852832805;
        Mon, 21 Dec 2026 03:33:52 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:52 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 3/5] wifi: brcmfmac: pcie: probe again after a resume through firmware
Date: Mon, 21 Dec 2026 12:33:43 +0100
Message-ID: <20261221113346.3527575-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-4-dev@deq.rocks>
References: <20261127173549.29335-4-dev@deq.rocks>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Fri, 27 Nov 2026 18:35:47 +0100, Andre Eikmeyer wrote:
> On these chips, when the platform firmware handled the resume and WoWL
> is off, go straight to the existing remove and re-probe path. Other
> chips keep the hot resume path.
>
> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../net/wireless/broadcom/brcm80211/brcmfmac/pcie.c  | 12 ++++++++++++
>  1 file changed, 12 insertions(+)

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
