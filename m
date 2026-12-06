Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523335;
	b=SZK3A/spp0NBfjdXMa5CL6xzcuJeTdsotroRBNR1k6lLWXRigmMZyXrYd+3CQt3H0Fh8
	 IDp0JVnMbmk4tKBjhljOINEXcLZu36Pmc/APU+oMLiPg2gEl6H/uqdGthbVNXL3LK9axc
	 7TUHbdF/oJqOal86/w1dsY/cC+tidg4x+hn1Uk11KHaTQAHdDW+VcXFXwIpuGg9ocYL4t
	 GS88mPF3m4IRVX3H6j8brviX13jTGKFg3gyKHxRieARxalLW8IRBaxF/4OXK3JQpWAZkJ
	 JucAISyH0SmfyX5Yui0iOx6ujGaNMJRQUfb9nozNBjfoZjEvsUrprpB+XT3q2y7IVoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
	b=FW1vfBB8I6sjWvIPtG+vS2Ln2kcdwxt4EQx4Cuhb3ybnhzJT5cw9j+VM2XPb3pZGOT3d
	 O4SpHzf+sWUQvZGuKusVhngI9Au/1huscGVTKoAnAYgAxiX1/lHOaSRZ3k3y5GK9AZ/Fj
	 rTkCsn+/bRIGYmh56ZgyAdFMIVR4io2xrdZ8epzFuaxrKiUY5w1xbPZCX3FqgaYy/o8+S
	 iPTBo3PeZh06NtH6Gzc+vX+8k2zupROqWx1x2BONFj3p4MBRB/HvhEafw9jDiWiGV+6Fc
	 lIld5F4MxW4xtjYiCkSImXlWm2OvWWEdEVtSMxskYnBHSjldmMnHprOGJzeYrGJ8ZfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WQ/9Vnnr";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA3C606A31F
	for <asahi@lists.linux.dev>; Sun,  6 Dec 2026 02:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA3C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQ/9Vnnr
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38190551625so2680731eec.1
        for <asahi@lists.linux.dev>; Sat, 05 Dec 2026 18:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796523334; x=1797128134; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
        b=WQ/9VnnrDR4OpSikN8cFZmVilOxzLjXhMgSr4eqOyMy3zKhzvfIPJXdI7aOciQvf0W
         58LrZdwlW54IDJ+20zKx5xwPyjIJMd1V6zP/AG3oA2mK3n4cN6/VA92YDih+3LMox3l1
         g06A7Nj6iVjGRNoIZCLWz1/CBNLPcUnj9MO885td47Q+anuwzusw2p0KB+BarsKpHzfz
         Dtlvuk7i+/fDG2B/rDWuYi1MWDt9n2Iv+dnrh1OygPxaX3u9nhc3m7GFtZNxHieJDLwp
         5OOucgY8Igdahsk+flWA5Uyt/9FOfoejwyPx1Pw4zBbUOoXve6oUBoSv9rVnH7FtGayX
         Fcig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523334; x=1797128134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
        b=euYH+5rq4RkRP8BJgQtwLF3OEiv3GLsvhvTYlu79xn7por65qbJeB1L42hc3y8XwUD
         KK35TF0owL6JUgtz/w2pN/Ud0/7GuixDiFfF1nHAH2Y8fL1xdQFzrZmJ+L2xozN8owD+
         /FH+RwXmc4fTHr67ZHHAg91csuscNJnM43Yw6cjFXIILK0uZ61c6z96Ivy6dlqFZ9UVY
         p/tM5FMbcxDqk7R0PPX8RAvsvVmyAwEU/3baAm/7fEvi7FvlbcacX0ZXlQYQcSKJNIbZ
         3BIZZZYi44i4XCB7eAJwyD/+z7088mp9ZREEhEtJs9Czqq9QcimLeMPp6B8KdUHE70HR
         JyOw==
X-Forwarded-Encrypted: i=1; AL+hErGKz+scTkAK5pMqgi/7sgTkLlPufHyQ0RFPIH72l6sxKr7plxDsXzxIhqzAngcho3JPJ/T3Ng==@lists.linux.dev
X-Gm-Message-State: AB4q+uGCjwYKpgnv/29wRSiop+jDl3QqwSjK92xOBABxSnEsJN2O+lfm
	sZRVdB3Flta3QAR/wf0+WZPpyMkjzdHyK/T3vNnoIdi2LnhMXhAl6gM=
X-Gm-Gg: AZFdTZfwNdIe7GxzPAvDrNLuBFdXfa860hl38vt/8Paw+0A7uYYRlvJsLdJPszSrdzR
	kcCwAc7e836Caio4fL5o33W2Ld6Il16FDSvQH3GvVGf1QJVQmE64RkM+iBacPmc9DBv6zwTgaFk
	LUzSHAPRsgHitUbArZlyMV/56uyuzAZ35VH90I7E7SFp6cy8kJX9ScuqNLK7EzZxtrGEqlySDX/
	f5gqjHMNAFY7KZ7tHXpFS5RfWxMwAVHsGGS08TwEntvsq0p1ditzpskIyazk7p8nPIihY4jvgCZ
	St63fcBJ/RGMYvD9oEb5vJEazVXAj1DzAFTXFmaVkWNlpwqcwkLnx3YuwdqYV4NC/+sVNfqXHpe
	19OCK8CepJfra7TFDau9/2HBWbpLvfKibgz+6EC9MDcLNr/BRHbO1xD+Bic1D8/lEE+S/htin6H
	vXRys/5pR4SGnfWDu/dnABKpTYXy0C2SoDx73e9lHLb0nPZvJ0pxHE9C40lRQDz2vJVw8ZHb+AW
	6jdkxDW1XT2ETiStREZiCzBexwZZCwm4z+cMNkP3VN18tuQ1/KXzpZ+nrZ7xjcvbwYg08ukNhA/
	wsJuIPvZt3MmSNrOVkPZRaBxB+GvJNkJ9PlUreuZDpT6pz9Drlwse4DM4bzYdBc=
X-Received: by 2002:a05:7300:ac82:b0:386:b621:d8ec with SMTP id 5a478bee46e88-3875218f90fmr8161032eec.19.1796523334091;
        Sat, 05 Dec 2026 18:15:34 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([117.99.50.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm28483047eec.0.2026.12.05.18.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:15:33 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: linusw@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	jic23@kernel.org,
	lenb@kernel.org,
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
Date: Sat,  5 Dec 2026 21:15:22 -0500
Message-ID: <20261206021522.5225-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
References: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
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

> I see there is a precedent for free-fall and shock detection being reported
> like this in the ADXL372 driver.
> 
> Still I'm a bit confused: is it *crystal clear* to a userspace consumer what is
> going on here?
> 
> Have you (or anyone else...) considered just adding IIO_MOD_FREE_FALL
> and IIO_MOD_SHOCK_IMPACT? Wouldn't that be easier to understand
> that this dubious use of IIO_MOD_X_AND_Y_AND_Z and
> IIO_MOD_X_OR_Y_OR_Z?
> 
> (Really a Jonathan question but I wanna raise it, perhaps existing
> drivers like ADXL372 would need to be changed because two wrongs
> don't make one right.)
> 
> The orientation thingy I don't fully understand, we usually deduce orientation
> from gravity and a mount matrix translating it such that you can see what
> way is "down".
> 
> Yours,
> Linus Walleij

I did some variations of what you're suggesting in the previous version of the driver:

https://lore.kernel.org/all/20261029085504.3547-6-atharvatiwarilinuxdev@gmail.com/

But Jonathan said that I should use IIO_MOD_X_AND_Y_AND_Z instead of custom interrupts, so I removed it.

And as for your orientation question, I can't really tell you because I don't know either.
The names were taken directly from the macOS driver,
and when testing I wasn't able to get an orientation interrupt at all,
so I can't really tell what it means.
