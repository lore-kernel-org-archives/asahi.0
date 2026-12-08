Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721352;
	b=gpqMi56EuVL/7rEL+BHkbHaeIdLf+kYQZB4u9nR553nwrv6ABrbWfGIUb2auXzXqRABB
	 cM06BrU0UWDuGaM5jDCtf2VAAAyu7woFYkkYkqqXWbTMqmSYZRcEUwl0MKM9df6rwgocO
	 HsCrZkP6TH+foEGOLBtTwau56xUmOaIPD4Ky762guO3UboVt75x7Yivppflwk0Pm8Iiq5
	 f3yl0jgSKg+OCxA/xKf/ege4uXUjwGEkxKEzkiIe6aQBdzfR/T4SM2bBzKl9sh2E1b9+W
	 aWv81ppmfCcmZNrzmXpRTT6gNy3EU38xWRhAGWy9V/wQmblPMcg4cCbMMqi2Rfog8EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
	b=ack1NH+leT/074NRVU5QRamQO/mMd1kOKOtTrfidU7eItjgDLzC/0NsqH2e0w7V2fKTD
	 X1o6q/xXmLu2+tydeLjhcMpw4O689S/ltOO5uuryxHB0q95xcd6mHB1+bCG2rvmcUqdol
	 XzHUZRvX8Qup+mZZIFYLLqYIyfB1Nz5Oawt7Kxjh8n31tN+mltktWMEW4Mqw80NiXgz/V
	 JPRxGsTr3Gt9Nawm2CZPPp/b8CXujpoOHfBkvfQoaRjazAeE/8aoGOriUY/F92zbcJ8NC
	 qQM/5ws5kKi+ZuOAND+/zGWd1a+9sURewLH+8tHDaS3DUNCuVkn0H+YYQ5u9XMHEC7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4v5+cvV;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CCD606A333
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 09:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82CCD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4v5+cvV
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38692f62b22so8944038eec.0
        for <asahi@lists.linux.dev>; Tue, 08 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721352; x=1797326152; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=y4v5+cvVOjo1xe1Iv50Y/kcl+5Cm//SqPEOcgfcXGVsnWhDe+TctDegUQW5Yio/rzP
         UFcllfGgie+uSnYK4jsvHn5z0DS44NhSVAOUMhCmRDZ2uRwR8h5ZFxZKRcUlNSyMyXnz
         J2SYt4Po/IRsUUk16VhT9ZU4cZjdRJqsnRWUPLjbMrMYCfJc2cn0V55tQ7ie75uI3TvJ
         pBvkWS7cNP/JbKl1T+DiEMsBtbaDUmLIrlpXBnlDhz1dVAX3Zo+TFGXEtZWIZ2AtrSCj
         G7/KkDGsTplaGB7V5pQQOdPT1+GCw7uAjvDTLc2gnIDqvgw8B8gIE168y3+4qJzjjnz4
         SJfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721352; x=1797326152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=1YWKMhQieFeak2iP+FdpFuimfqP6qPLUsxOzu9HQBaJ6Kw8wOeTz6Pw0JwNqXF2kmK
         j9EDUYergqNJ8emuD3pgTxYOXQMGV8SehjGZllUPsf8mEAIlwDWcMRe6XD/34eHkGRw8
         kBZVFUpAQ9RacUAsrC9dZanVamF3nGl9QPNv2R4XbML9NZ6kWqWJX/kh3zL1T+KFRuqp
         DftNKmhshUyMgJ1lY4tPu0drVbfTHa3+6ILv+wSqVhg2Cubh/4nb0vTDiljXvijzwGef
         5OIWao18FpcMDDQtK3RsUITfjWk1c7eWagpCTXinwgrU1/ELldAouVbXb+vskF+C2yHj
         pn9g==
X-Forwarded-Encrypted: i=1; AL+hErFhjrrOtU8AcUOWjGOhvYQxv5vuHKheZ46FkJmXNg+YHEXHsLcaWBljoJ4jQM9YSkoleVvENA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGfT/RrRFiS6Oml98qDNmCfDzk6/KtLyIctU8+00vqBuA1G8WDp
	NoTFwVi8/ubBHTz3SLElSovz6OprMVMxqL5LIUOXRm53XTspqgWTHsk=
X-Gm-Gg: AZFdTZfot8NZWuqC8h69f38uOy7AA68oIJmfW7h0nBUtahkdPy7buCh8Vcp/zf5XpEi
	gM0Mh4IqC6BLWyJ5pabkmmDDlm9J34WfGKDetu0pZtCKGwo2d2g/8IoqkUIjkkZnmmOqsVU7w4G
	PNDI8kElk/J0R6YMGxDtM5zdBXcdHdyks0gaHp/cYVW6v3uL4dNEQ00dbh1RxWwuxwL/gWFbqv2
	iQiGw84ivcv6Y7yqphsx6fL9CPcWd2iBTnDUBFPktlXLIWrtacbt513DyBJXBg35s8FqWxfe7Gf
	BakoCZi/UXMpuZYDI5qlzW/tyvYz+H0HkU4SgXSNooE6gQVKfjqmZJ0XjNNipFdengmJwPU6Yn5
	1kj/BpxflbSgIor5PRQ0k/rtfPSN8dkGUlXPKuYzbw5DvaFFwBx1HbUtjNvYIIJ15x2tVXbpqVq
	cyOVzU92RdkdFTwLU4VIaojF6kjWU/s+7VpdOr3TivojgHVje4SVLKxYQ58ksQ9Tyi/hk0AlQG6
	WRQk00oIrYOeuP48Vmwtinzfz3HYWp08wHmrBzYaR9GgoUj/DDIxJY648wL+ZYs9HtVTRQzMqO4
	8Ca3eyEi7PvCvrt2FQpwwGb9WhuB8zHVBbBLVhqkceViVRCdIFPKxvR7wmSqwoE7C9VExjvSAjg
	WbHoCP7/wCW4=
X-Received: by 2002:a05:7300:430b:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-387521f68dfmr21539392eec.33.1796721351362;
        Tue, 08 Dec 2026 01:15:51 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm54172712eec.28.2026.12.08.01.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:15:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	neal@gompa.dev,
	nuno.sa@analog.com,
	pv4k@odayny.com,
	rafael@kernel.org,
	sven@kernel.org,
	x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Date: Tue,  8 Dec 2026 04:15:38 -0500
Message-ID: <20261208091538.5389-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206230741.12ba0f93@jic23-hlaptop>
References: <20261206230741.12ba0f93@jic23-hlaptop>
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

> Orientation is a less obvious fit.
       case SMC_INT_SMS_ORIENTATION:
               code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_OR_Z,
                                         IIO_EV_TYPE_CHANGE, IIO_EV_DIR_NONE);
               break;

> Normally that's just a course threshold on a specific accelerometer axis and
> so has a clean mapping.  Might as simple as whatever axis is normally down when
> laptop is on the desk has a reduction in magnitude to the point that some other
> axis must be 'more down'.
> 
> Do we have any info on what triggers it in this case?  A bit of experimentation
> on moving the laptop through various orientation changes might allow it
> to be figured out and perhaps we can map it to something simpler!
> 
> A directionless change event on 'something' is rather non obvious.
> 
> There are a few events that are really non obvious mappings due to complex
> maths (double tap for example) for those we have no way to describe them
> generically.
> 
> Here if we were to have an ORIENTATION event, it could mean radically different
> things on different devices, hence we need a more precise definition if possible.
> 
> Jonathan

I did not get any orientation interrupt at all, i am just as clueless as you are.
It might be that the interrupt is only available on even older macs, But I can't really
confirm, As I have no way to know.
On macOS Any SMS interrupt just notifies the AHCI driver and prints the interrupt's name as debug info

I have tried:
	- Setting the mac upside down
	- Setting the mac sideways
	- Dropping it (Created a lot of DROP interrupts and a SHOCK interrupt)

If you have any other idea's i can test that aswell.
