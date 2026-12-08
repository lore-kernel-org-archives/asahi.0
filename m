Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.248.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760360;
	b=LpqnGbdRavEL9V5/PVFBXUiQxL5RdhE8v1Y06oncFSYoxKadc6q5GrlaJMRFAfn3zoP+
	 JvWl31M+EbEWVZkKDcZnOD5W0u/q9xCrdoMA3sg0XssPgsiWn+YgUanAKr5N7UL+dNaKt
	 Y/5wOhRJHQdQcn1uN+qlr+Q8bbgDUjLLqXBcRT5InOP7QOzxmkq90Su6SPdhcaikHUzEV
	 9OvBnRTA4sdZS1nTTA6VNGrLhc22nEm6CPVBEuHgkhhxDaNF4/tPxqrBAMPgTNISwDs4g
	 xYFJyySidRcx9US63U83GiJkBczOk5XjvbryVZzh0Wgws+J0VfJqi9/Hxcsu9cffnKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760360;
	h=DMARC-Filter:Date:X-Lima-ML-UUID:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=xlraG0Y6tMQdSt1i8OirTuWDBxnibvPXMVuNTGAFtTA=;
	b=PblfvFiu7+yrMUOymnbm6C97sF60UIX1oGEHTGN8mEvyULRwydHZ2bCEPfXSpElF4SAh
	 mZTZF0cizRTN4alwZE6sC9xVVJNEH9ieUw0+KVuaFFB9Oar4p5G4AmAV64aAeiDrSbSlJ
	 YFhLSSHXqZXBOZ9N/eEGNhYK3wJPwa7ojQByJ6jCxMUEBcEslKPyGWHZwZN/peNZ0JMJY
	 yJATNLxKrdg5bJXTRSsojtoyMwmyyjFlJQfRc7IXcRwzreMMGsRAiiuot79xAjesHP272
	 0WV4dqmPBcVRCIjRpcpwXgEYpscoW2eHaVNBAupr5eluasO/nTlmTX4mvGBwQhGjkcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=deq.rocks;
	spf=none smtp.mailfrom=deq.rocks;
	dkim=pass header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=ewRWVB97;
	arc=none smtp.remote-ip=91.216.248.212
Received: from bulk0.mail-out.lima-city.de (bulk0.mail-out.lima-city.de [91.216.248.212])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95139606A32D
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 20:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95139606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=deq.rocks
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=deq.rocks
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=ewRWVB97
Date: Tue, 8 Dec 2026 21:05:52 +0100
X-Lima-ML-UUID: 678ca4f8-6664-4483-8adf-597093c1ead3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=deq.rocks;
	s=securedbylima-20251205; t=1796760356;
	bh=xlraG0Y6tMQdSt1i8OirTuWDBxnibvPXMVuNTGAFtTA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=ewRWVB97ss+4Na4jBDNGOE68FWb92zQrEjymt7qHbawDMT1Fi7fXgx+wE9w5tLcOk
	 Xe4rD7YaQNa+92q7yCbcz6BonHXJJCnBjaFvHRO/kGtq2ewodMEhFijfM3yKQoICzh
	 p5Fq0tkKwBa9VaX4i9sRJ6u5N2HRukVeURRwmhSpqAFLJbiyOQGPB7kqKpWhkS6n0g
	 kTRo2zFhXd50Y5LafLXV+Mro4s6RUzknA7zfn8WCth7UvGSNz8M/n9ThF/LcKjcyLp
	 0C8zNSxmNi7t+SUzJW0P12olWf9bKkWP/xrBXoOATpFFgA9RYa3EeVzGmaxXqctOYs
	 3gkufRULHS1Qw==
From: =?UTF-8?B?QW5kcsOp?= Eikmeyer <dev@deq.rocks>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: sven@kernel.org, marcel@holtmann.org, j@jannau.net, neal@gompa.dev,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, Raymond
 Berger <ray.berger@archive.org>
Subject: Re: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and
 ASPM
Message-ID: <20261208210552.5c93cb2e@kait2en-mbp15-1>
In-Reply-To: <CABBYNZK_8iKesVQ5ZdxYigOKVLiL2yaRq2GeOL+P0n1vwka=kQ@mail.gmail.com>
References: <20261208114537.148960-1-dev@deq.rocks>
	<CABBYNZKeaFbpbnMER7DhwRLEk3sAJ-7bME86JHPhtuZrEh19eQ@mail.gmail.com>
	<AD0424DA-599B-4B64-9A8E-058CB009E37B@deq.rocks>
	<CABBYNZK_8iKesVQ5ZdxYigOKVLiL2yaRq2GeOL+P0n1vwka=kQ@mail.gmail.com>
Organization: KaiT2en
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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

On Tue, 8 Dec 2026 11:39:34 -0500
Luiz Augusto von Dentz <luiz.dentz@gmail.com> wrote:

> Also, typically I only agree
> to ignore low-severity issues; you must try to clear everything else
> with Sashiko.

I understand and respect your opinion on this. But at this point I am
out, because that would add around 200-250 lines of code and comments
for actually rather simple fixes. V4 only exists because Raymond's
clanker found something that doesnt happen on my 9,1 but on his 9,1 for
reasons unknown (Omarchy/modified kernel?). Now Sachiko found something
in this possibly unneccessary fix and we are already at v4. I feel a bit
like a ping-pong ball between AIs. What they say may all be correct,
but it isn't the fun it should be. I mean Linus could be my younger
brother.
Oh well...I will leave this to others and touch grass instead.
