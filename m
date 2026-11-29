Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795932923;
	b=LYrFgnMS2LGuEPk/XJd/s12s1gSgznbfkvftCVQFvo085zzTRybJxyoLTAxZXFS6ESmB
	 6j4YvqQK8IuoxiOY4vu1HXtl5sGbE7txfICK03lBnz/ZPmCa6I2M7PuSUVlI0wpZvZHJN
	 FltvalqMSmDYQ2dtImuKp0o3ozkPd2gkzjBXn6cM7ro7fdZKjTfxKwt4N/8GkyDL2MnpN
	 2RNRQDeMXl0eJCOIMq6FSbVD7Ano15X6qfi3s5Djuc0toIh4DlybkKyAosTA5xumgc/Ne
	 gnxWubshZu6Yfu4B7yeyrcPRfsaGCmhqj5WVYzq1Ed7QrOEWq56yUq5IQcW6nIzOkOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795932923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jpn3f5bbDnAPLTEa+VaxCV2dcEWXJm9UYuR+mngwnRs=;
	b=lWU9I0/3nwakAK0MyPm+2WAGhiHVx6rfpvGKy+oAeH/xZxlLc2d5xYmuLdF0WSrpAvxo
	 FMVGPteFe+Hy1ufwVd+JofAoKwk4B8FpfVF7bvzxynHtZ8otG1mfop2gVTrvuC0t58gdM
	 mlkhtDc7Dj9kry7YtZtz5SSD96XiwNGbUpsTNYEEPM9CzB1uhS1F7zXSOBOoLvV6QEQYd
	 u/xgowbUYph/3dDWelikKpt7Aenku4BcPNesxKGCBS0GQ75n/AoIZYE54B1j5tMDIWwSp
	 lG5CvvsbYkUmL+E2Dy8hsI8gqy7yv8gXbwasz3XQ6wjxRBl+S0+cJFcYnYO2ts1O20Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9gb8aqz;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3202E606A325
	for <asahi@lists.linux.dev>; Sun, 29 Nov 2026 06:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3202E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9gb8aqz
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3834437a12.3
        for <asahi@lists.linux.dev>; Sat, 28 Nov 2026 22:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795932921; x=1796537721; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jpn3f5bbDnAPLTEa+VaxCV2dcEWXJm9UYuR+mngwnRs=;
        b=L9gb8aqz4b5BnZe8Kp6mPt8kY6JGFc52xkOvoWeKzeFcvHSFqEg7DLX/hiOYwqJwdg
         NtW//Jk6NLz48S94UDrj24CZUG4Tg3YZlRunfruD7kCSSCYAKi9OFmU8lugMYyaUHxpO
         j83JFGXyi68MUfYWJUwA259NogUCXh8itDgJ3NkgnOWLDQjybwvdwmdCuR5FuBD/ztje
         52Fdt8JWEvmX9RdQN91gTA7Yt4PX0arf7VQRhTWjTHt4WZSR6nHsSGTIFcUPHGRFo3gj
         XujL9BwhSvHecem36CCZ+z6viUzzh4+LJBXIZ8n3dn5TEkZF/FjjPRsSBuq+rJYxdTql
         odsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795932921; x=1796537721;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jpn3f5bbDnAPLTEa+VaxCV2dcEWXJm9UYuR+mngwnRs=;
        b=128EqIvRWdMeqeuCDAvVC14Ag13nwjlOQg5VrRibFYU+TpqfzJOB3YGeHOlIkkAcR0
         5ju6m+ObWwGIaBcJw+fTIWlySPjI0eKh85UO53BAW8z89GSl6TGyNze+lBly2R6xBfGI
         3EYOBIIk8ficaiH+JNygEdG66demB2kHy+JqT2N9b7A4t6GgTn7F+tQPLkpcU4x1mtPl
         nzNomV3JnqH1okqF5Hov/HvQWrOTDDIsTQGWnxOl229VpIAJclQhouzDiFqGeSLCgq/R
         FPpClcKb/tZwYpb+E2PnQbTxd83kkq5IZy+LCz+NoevX5C7MQXmsRIUfHvqb1/HLBzGh
         wQTg==
X-Forwarded-Encrypted: i=1; AL+hErE/M+NouLRO6YTV53m2vl4uapmhLMM+Nn6HLx24WH8mrYtTn56u8FtBf8Hy69IMUmBg+7DskQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8q/LnwAwmSXmVaMJRqbLLbHEPN3h3DR6J0X8wUkC379F/14d8C
	Dg4H9DmpVtDzb8Ea6JCpyDutEiFyLxNWPCY1fddFgL+tXam3SQLrkkcA
X-Gm-Gg: AZFdTZdGYwWyZ6KEbVd+G6LNoh3bgSUY2WiTRv4TrzNHWo56TtGChKWCPrVWyKGPDve
	SUOkcIa4aeak9NbeQhI7R2Elu+SNqkviKRzrCpPd5LeSmdljykibKYsJxzGF3BaPK+mXb0vGtku
	IWsnpAK6jP7cHL2yUAzbtqAgw5cB9BJJTcb9Wm/M/GakbuUEsy4quJhXO8cwc8dgqfOS07u/lm/
	4niF1ZidDyLKRdujmCNOgu3yXbOwDfdAuEY5gz0zqnXkle5d0Q9UO5IZGhQHBaQfjLvs+FVUCMg
	CeVP0clxXMClm8lWN4h3z3iqh7oYN2DI7XvkNsMAbFyYUU3czf0lBkeHGpZWyjInOT/YEUt2yZa
	vEpu06mZlS4TPxsrIYxZ5mhsEaP9yOD7KBLTiDhppqFDOiYAnjhZXlUVadkwX/9jQjGb574Ddvr
	qiqAoMWL8elHNi2DK3A5IARWVcvhh5AfLsjpyt3vT0Jq1iiEcDJ6NrnA3Wthzaw0R/qS3mH3H2A
	6/AhLUZmTweDsZWtZmtci7m3xrEsYxAO8x+7rXI6NLfi2zQKjtF0zgn0kjy6IBNF4xkaANnOO49
	FLiVOiqnfKB/TxZ1c9eUiStLD/Tn5yp0Ncd5BUc3vfjP6H2mrndlLfrQ3lHCxdVtMhR+bkqV62i
	nb9WrnkXTXRldzErgqsaZ7g==
X-Received: by 2002:a05:6402:210d:b0:6ac:c1fc:8a98 with SMTP id 4fb4d7f45d1cf-6ba37ec77e3mr23335254a12.42.1795932921234;
        Sat, 28 Nov 2026 22:15:21 -0800 (PST)
Received: from nixos-macbook (20-144-89-188.ftth.glasoperator.nl. [188.89.144.20])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fa8basm13323361a12.20.2026.11.28.22.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:15:20 -0800 (PST)
Date: Sun, 29 Nov 2026 07:15:16 +0100
From: Jacob Procee <sn125164@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>,
 Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa
 <neal@gompa.dev>, Martin =?UTF-8?B?UG92acWhZXI=?= <povik+lin@cutebit.org>,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, Frank Li
 <Frank.Li@nxp.com>
Subject: Re: [PATCH v2] dmaengine: apple-admac: Fix position one period
 ahead at period boundary
Message-ID: <20261129071516.0a3c7bc2@nixos-macbook>
In-Reply-To: <20261030073909.21966-1-sn125164@gmail.com>
References: <20261030073909.21966-1-sn125164@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; aarch64-unknown-linux-gnu)
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi Vinod,

On Fri, 30 Oct 2026 08:39:09 +0100
Jacob Procee <sn125164@gmail.com> wrote:
> Speaker playback on a MacBook Pro 14" (M1 Pro, J314s) underruns at
> irregular intervals, audible as a tick: 8 times in 3.7 hours of
> playback. Where an underrun was caught (4 of 8), the ALSA hw_ptr had
> jumped by one buffer size while about 70 ms of audio was still queued,
> and a kernel trace showed the DMA position stepping back by exactly
> one period at each of the 6 underruns it covered.

v2 carries Frank's Reviewed-by and Martin's Acked-by from v1. Can this
patch go through fixes in 7.4 and is anything else needed from me?

Cheers,
Jacob
