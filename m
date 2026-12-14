Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214230;
	b=MzLGbRtNx2V/Er/Q+QODzK3+tyZm1ol7eWnvFtdDrkkj+NuSxJaZgjsfM9qao/nElDTQ
	 hCXOpg/vAeRvAlvvEiBg1RTnKDsGXFcCNitJ3EUszEHbNzTCCIL6JTQjOw6rX3IAk7a7o
	 fCL/l1gvnaEPx2KPwMTydWzY1g4VjpoaHagAIXylOU27Z2YUv/DdlF2prGW2ob3Hxj02U
	 20XxvjLKpDmaD0li6LyWqRm+njcQ0pd6t9Wynl5/+jkcNSU7RbLUcg2mtG3wPnUpDPt5B
	 tlVQzdT/mVvBLJFmdS/Gk9oCaxhcEeoEf2PWxcJZF4AlpRndyA9xJBpcXvJJDNiB19g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=;
	b=qoF7MXVXYKICSDzsJz4exC5ONMXnF6r10bUXoVz+4cvb1vc8nrvCnJdYKhUcZoEUaV+X
	 eAnVOsffUqwoFpX2O7M6Yy67ymmM4AsPusGPn/9Zu4aFkw7HcpxeobmQ3SxRAGFyesxwY
	 bPp76toI3y7BqLCnBES1YmNXaXX+nmnGk4XuVCihdXe3WajZ0x9whsHvkKkwgZCarg7Zv
	 JbMvGYc6nggYhBvlZ4hhKfGBYfDDbXK6hrYFRlEc74dPmPSpWoV1NLSyg943bJG/r/Fcg
	 YgvorpCkI+k0ZDGhFpGdbEAJkWLcJI+wfbjHwnIkF6DwiwO2hOZITZkvmlp4ZgAy4gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYee59Jp;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A079606A32F
	for <asahi@lists.linux.dev>; Mon, 14 Dec 2026 02:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A079606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYee59Jp
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-57ed36fe639so1430858b6e.2
        for <asahi@lists.linux.dev>; Sun, 13 Dec 2026 18:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214229; x=1797819029; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=;
        b=dYee59Jp3cVMhvUuj+Jb0o4MwRRwHDvD7cgQJG0EMp3KJVEir0FU9lgotQD3IxelY3
         qHQFeGqTBPXEUd1Pm/zdiLlcrVqwQGSzmWtuw4Ml3SaGn7GACgm4Z9UVzDTKWcHXyjQQ
         D2hDEVr+2b9NhDAjzexcIV4nqOMBjxRLJE7boEufchzwz5VvcrlqQSC82lK8aub6w+NQ
         dXtyRG3KPGE6l58QsZIzW4i5USM3fvfXBFhR34fTS7Blh2BJfoWgcXnwrRdjEr0OZh6F
         EU0dZMQq2L5D0m8vsdhLq6bt+hAVMpPLLn+islCXLb1mFoPymegFu1J2xoh2yvM6TOtD
         XEaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214229; x=1797819029;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=;
        b=Qsyofu3Lo6Sj0S5x/pTgLMTUPS7ywCxPCa4ErI8qadQU2p/WO2E66A0sB2AYxH2w6I
         i/nNUMca8hHh/+KWwVJH9HW0zoqFFdCidFh1iLtmrZoxvB4aDhmX1cgzBuyPpUXTIDyq
         2u/1/PsZxs/8TmtyZHltYAa9E3LylCTHdz6+h7CEFSObVWUe/5qZ9YFx7sWx3rOOdX03
         CbZWoH1F47TKvLKpahNeXRj/+8X61D2J0vxeuEROTcQrwS5dOyEchB5qW87+tSmgzbbf
         hUJmxiPYHiwJf1AcY5mFNxHD9NZwm15vV4mtCbpduAFA4STPMRmWd0KsN2vRhePBJpJ0
         fEmQ==
X-Forwarded-Encrypted: i=1; AL+hErGMvl2QOFjbLh3kAHbCOUUYZIEzYQy1oToCf5E27M+9d9jJwdMx0i1GiMx8jwEi343KBTSOsg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+wZVuofpLC+2GnwLAwKq+HZNJfEgMs4qfkjRJhAy/m0slK05Yx
	6yiTxp0IQHFzBNj95Vz56cQmQWZXCzpCHZ2Ci2BhQdwB8m8ALDWbYPbl
X-Gm-Gg: AZFdTZfyv6EPKkxFUiBnVeMc0smG9qKFbEj2EfSqTLm1f45m2vzXamwcj6PxqW3QQ5S
	lk6MFKJOhBB3Fm/PzhyyJKDCRGhE5HAAbrJIGpQOZX4VJElp56qZZ7sHOutOjP8UgtEBl1ATFuC
	RTvzAlgItp9g0PCstBFGWnfZYuHHyOld1yFGQG9nIUqgJZhmz0Wj9WpR5GN/CmqYaEJiQpMnlNY
	KQwSI2h+6+yt/7aIImYNhTqxZvPCNnkPUrgFoJ23hiXjRJ2/aCxKYn6BPR5Mzm0pmEwlhZr6yAc
	jKOLVKt0emQ/nxnM7UZH+v9j4FRMqEIX0PeqBA2PzstHEqIaeJc0r2uY8qrAl+ZZkvjEMjrzsDJ
	xc5MJSBVkxinIOrM3UeLkD6PRV0MU9uhlmO1qRvg8498sAa984qT2fvq7qDDAhk3xh11a/sEAz2
	vR5NUS+RBgr+4endfIqubsZiUmp3aq5se4gZqaLu1X+gNQ7lUCwdQB1upGYK9cKoFrlFiDWOTnB
	SkmOkR/4PcCevjigyy0UtaGDOCP7S2kD7OzsXhOzonavKQVudZrDepCiLE/ShAxSLTwjBHIsmOr
	Tf81WkIPL9JpO8DW3PcpFjhSC1xSeAr1vovRB8dv5LuPL0uimJjp1zxJBVv+iJ+AZBVzckP4/6w
	hG2oXS7fnczBdj/GZv9lqbFDCRhTZIg==
X-Received: by 2002:a05:6808:1b0a:b0:57f:b073:2402 with SMTP id 5614622812f47-57fe9b3ab40mr6795428b6e.39.1797214229356;
        Sun, 13 Dec 2026 18:10:29 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe6e2ff26sm5119185b6e.1.2026.12.13.18.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:28 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: michael.reeves077@gmail.com
Cc: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	Hector Martin <marcan@marcan.st>
Subject: Re: [PATCH v6 0/8] Add support for Apple Silicon DockChannel internal keyboards
Date: Sun, 13 Dec 2026 21:10:26 -0500
Message-ID: <20261214021026.2367622-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/8] dt-bindings: mailbox: apple: Add DockChannel mailbox
      commit: 94bee69ee6d4
[4/8] mailbox: apple: Add DockChannel FIFO controller
      commit: e50337da92a2

Best regards,
Jassi
