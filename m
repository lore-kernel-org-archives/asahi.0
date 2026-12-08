Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761529;
	b=OgAglh8blcxTP8/NP1EbcT0MgIuiGIlJwsymjAYysOTsq+HZPMUgolzRG3Saq9n5Nw9v
	 V1LR49VRTb3JT1n+1TbZIDrvwqcfFhuhRyLJQOYYUL4oTcfahDnfk5pjkL2ywEdqzsxBu
	 AyCOWWPjSyu2dl3FD1BLeS6utIb7P0LiI2oUs+2S8AQpiHlCnwoSCG6fGhb86XqsxXEnN
	 lj1aaXDjMP1cD0nJ6c61JAoxvzI/JK6205GKzp2gkLthStTKR0GpcZcOi5mAibc9Vhmjm
	 Z9273zUeRrxVe+mZDThtSv1NgXdoMzfXjcKXasvVN1iLpgh84JrXQOBATgGmhyRb+Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
	b=W23tivnnh9ByuuxgiHOD9bC00K0HEJukWnjALd1xJF5HlNuKm6dBq8WGqJGL7MSC+nrv
	 aaEtsWr1lD/VF3OCkrERl+0Twd6AeaoswTAuz1yKRm4w7CGfXP48l/d1D+fa3l3yNnFXU
	 yHfnKXFl8tZXXSqZSkef4gbl0rh0D8Ix/vejaacqjt2INgR2iCp+E3m652HWW0J7QgZ+Y
	 NzA9eOxFl46tln+EbawezuR6XlfzlrQRywao495S77hu49cGjwPrXQvpZAEPDFlO0CKBr
	 n2gBQGan1DgSyNTyZK1jTArNLptdBAoMi/MpOhIDGKNhLmfh95AN8KQxD8u/aHKkKjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hy//BzHp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEA4606A330
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 20:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AEA4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hy//BzHp
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b6fc6923f7so3524907b3.3
        for <asahi@lists.linux.dev>; Tue, 08 Dec 2026 12:25:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761528; cv=none;
        d=google.com; s=arc-20260327;
        b=GvwVnEuMocQMX6sbK+wm67P0v+I216F63te3IBpsKqfb8thrPdFYoH8XuSwT5T3TLl
         XtNnXzBpOyBHe6lyBLLQHHnouzFSMyLhhG8oVM4YeiAZG66H1LLZrRGMhMEtgTL+PaGJ
         g44nusqL8TWlc9WcW5P5IGK88YQPky8fyKAmX1C1hDqDzFIuQhb082EgMQEHp3oXi5f1
         iUR0A1rEuTZchoLhrZ9Dsz+I1wRGDi+9zOnYLC6RdA49rSCZzZLW996WQSBL/7jiz6y1
         CRqzbZQOQc2bOpR+yfd/c6hhGTpbWQaHIQJmKqpFBZxtxi9jbkFL7KymqTxPVebh3Bop
         ar5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
        fh=9BJnIGGvM+hl/4r9Ciqvw1mzh2jilK7KJUZncv5D9hU=;
        b=pYSqR+/wcYj9FceI3BBZloWhcCX3kalM1JBydDmkSR4Qa0Yq++dkn0Glernzm2naG6
         RCYzQ6RSGCE8yMu63hsVPJqHr3URYTeif0pgjsUm7WRcCm2/23wy2bsAC8C0N9L4hgj9
         AP91MdSJte28wyWB/g/CZt8j0oMIwdEFGzz9US5A78Q3f4Zwhjcv81mRXbDicUeCotMr
         s6RvhWaFXWmTdDu7n5SoBBjT8ZUuh+u5xQWzlCokAOXXfGHQORvAqdA3PUXqdh3uB+qL
         lg7UO5IIve0fInXtqf3yI+/CM30VWFiFs9LvZ8SreYcjGmtk+LeBBkUXmD8gQOIAxiNj
         LSQw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796761528; x=1797366328; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
        b=Hy//BzHpxhcze1M2VUXrMFcMWiKfhNBmM6bvO/DU/dTxd/YlSj4GQlaG0dKTcmio1L
         6GZ42036NBlxWKBqb2xhyw2V/nEV1/EWyBfORcNyfJCG9IdOa5aFZ7DIefZ0dANrjT7L
         l2McX2hTV0Ev+q3fx4mAMgY0Czlyw5UBb3fmkxjpYz9DJRZeA83dGHzemMWdFmPlIco2
         rv2w3bMXlZ1v9tZxWhT8HraCY9tk7OTcrQNp4lqRUf8zJ/MNNxEj83OLbTKbzEz3y/uM
         RMfdP9QqXfC7SYCrJbiACDs0o2BjerHYAQ+wwL5lrPT2WA3fBsXBbU3QywmBt8QthNmG
         KOLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761528; x=1797366328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
        b=dZtn8tr8r9Tz0qzMkoT4+TU/snhIy16wloI7lGaMx4Ee2fIm9+2YDmjMXmkuxSAGFa
         engURvu+FkjIgxrQss7mspTprRvm+sl0aLJ2Zn21mlrH5hxd5b6bg8Qc8G0G1Yy8mqmy
         0iz8DtQQqLjVcEdbpNXVuABeHKRpSn+WFoMK5ZbzZ+jUa9eFFVt+/pUcl6Y12U0oBnmC
         adYj76wZIOCILswSOq1KW5mmGHNsL8CTXPkWi2fUB0WtWwyDJKzLv5wDRSLftdz9I4se
         AU2v+5zckFbkaAnFPeE+dPA6aW9SnQwd43TcRAXvvjLeOAc4AnxemeB5HIYtKMQBAHLf
         Fitg==
X-Forwarded-Encrypted: i=1; AL+hErGTB20aWqUKPMAfcwB7jF8meaBMLiwXO0/pb8y09yC9WtqBqtTwLyoNdpeX6rfaup1U3ZNW/w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKo5kNDjMa4SFMXZstrqbsdWthPxqyoeFpsRSE5VB9o3ITGa0L
	1UNqDGrweeG93kSYM1wYm8DrAsFq2AfRoindCNS7XIBFzZ8lCFIEfDcTEsl9J22eWbYZvvhaZIy
	n1xs6slg+ByB72vzSF9ZqrY1Xs2ekr98=
X-Gm-Gg: AZFdTZeCCZ5ItsCDJ062NPAIwlT1RXpJryC2JAQwmVQj4ONqnNW5XLRgr3/NccRdcbo
	QZ/42l+lsWafjQL0tXh5YvR4GyXHn8yCnZR3WnSe4nNXfbljhtEM7USuLJaB3MTfQnv7U3YaqU3
	xNgmRj1KkWHhTLHK9JxUqK6hmInux/PADva4S1olexSEG4OUdTVo91lneDeMXW/O4zdBB3tc9GK
	c+vb6Jbb52vzTxQqmedEuV9mRiD1wjS42b3zmKMmyBtKCtsndWUC4EYNlkt7FaP8UdipGLFMoxH
	kqnw3pErL5TuSDZ8i+hSnY38PV4x1c2rryB4oY9KGBKsdSgEaTlo7n9ljd4ep5jv+/5Mg/TqUXl
	4qw8/ExAoYruUyhMOT8i98XdfN7thGuQ60lQ2Xmw9rzlRIMBY7PnXpUHXpRNUdf5bj94v39XOsP
	VuhgBtlV1FJgrvqQKgqW0B+osrE5bQQtfATZ5jxtryFzh/nIeZk72YBDeK
X-Received: by 2002:a05:690c:6e87:b0:8b4:cba5:fd6d with SMTP id
 00721157ae682-8b735b9f8efmr1735337b3.66.1796761528100; Tue, 08 Dec 2026
 12:25:28 -0800 (PST)
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208114537.148960-1-dev@deq.rocks> <CABBYNZKeaFbpbnMER7DhwRLEk3sAJ-7bME86JHPhtuZrEh19eQ@mail.gmail.com>
 <AD0424DA-599B-4B64-9A8E-058CB009E37B@deq.rocks> <CABBYNZK_8iKesVQ5ZdxYigOKVLiL2yaRq2GeOL+P0n1vwka=kQ@mail.gmail.com>
 <20261208210552.5c93cb2e@kait2en-mbp15-1>
In-Reply-To: <20261208210552.5c93cb2e@kait2en-mbp15-1>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 15:25:15 -0500
X-Gm-Features: Aa3M54oq3ttWCWqQtLvyXpY2YMY-Sgx4SagtO2_vhUkYZExtuxAioRUZeD3FZIA
Message-ID: <CABBYNZLg0WUGeZ_XRqq5pMWRZ-JRQ10wx9+NY8J+VrN6yan=JQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
To: =?UTF-8?Q?Andr=C3=A9_Eikmeyer?= <dev@deq.rocks>
Cc: sven@kernel.org, marcel@holtmann.org, j@jannau.net, neal@gompa.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Raymond Berger <ray.berger@archive.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andr=C3=A9,

On Tue, Dec 8, 2026 at 3:05=E2=80=AFPM Andr=C3=A9 Eikmeyer <dev@deq.rocks> =
wrote:
>
> On Tue, 8 Dec 2026 11:39:34 -0500
> Luiz Augusto von Dentz <luiz.dentz@gmail.com> wrote:
>
> > Also, typically I only agree
> > to ignore low-severity issues; you must try to clear everything else
> > with Sashiko.
>
> I understand and respect your opinion on this. But at this point I am
> out, because that would add around 200-250 lines of code and comments
> for actually rather simple fixes. V4 only exists because Raymond's
> clanker found something that doesnt happen on my 9,1 but on his 9,1 for
> reasons unknown (Omarchy/modified kernel?). Now Sachiko found something
> in this possibly unneccessary fix and we are already at v4. I feel a bit
> like a ping-pong ball between AIs. What they say may all be correct,
> but it isn't the fun it should be. I mean Linus could be my younger
> brother.
> Oh well...I will leave this to others and touch grass instead.

Well if those 200-250 lines would prevent another vulnerability report
I would take it. And yes, I totally agree it is no longer 'fun' to
submit contributions and deal with a ton of corner cases that only
occur on a full moon of a Friday the 13th, but that is the world we
live in. Don't get me started on having rounds over rounds of review
to get through even simple fixes and I have to read all of them, but
in my experience 90+% is accurate so I can't let it pass as if it
never happened.

--=20
Luiz Augusto von Dentz
