Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720130;
	b=qdDY/UQhAptG1M8zm8UuItv/5Nu3Ccg5KIcMPM7A+Gv2s63SxAKjo7G7ES15ZuQTaaD4
	 8HyPvJ++Slml9NFWQIq5m/Zf9BEJsdAV7t+/Km9QLUiENMym3AkM8s/kSMZq2kK+BA8Xy
	 OyMRrcnpTRWqAqp1aBMPSQx1J7gymWQu73gH+RpzF4GZK8GTyokvr7EDh7qXChRxR+HI7
	 s3sdpgsRJsfhty1daxPE8EgfetJ9m3IGLtseIVJB1BK1U+r4B/XPYIwYtSoZdjaU2moN/
	 JT+MLuD0MEPddDqI0wzorkTaAVfd4GboDwS6R0eAPhxJ8Trt/2LVMGPAF95hc5yaCug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=Jh78QRxng/ndYNa9xWlWQJuUqggV8j/u8pFmmEZY/Q0fstrAHEP16VZbqkzTWwQSNb3o
	 ou3XewOfkoMRI0y7Te4g3XCHHw16OGV0TNUm6bFLDqa5tCpXdl/l6RHm5XeFaArWQNFgb
	 3RFGj/nI4ADy1ITPFRI51Lnnx+ljWk9oSUlNIJfN2FN8+3Mt7+oDCJTG83J+JgZXNiLw2
	 wB+AC+rclS3KEngJdyvVfcpUOm0OEqNca/RwlAa1OF5zlQYCko/08mzWe6MYSsJmADLvy
	 yyBCHg4lW1gNmmSRGPqxbPYc2ekKrm7ABdDgQ7J4q4rv0FDMtbus0wavE3s9OtEJQzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeDbDhOF;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F57606A336
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F57606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeDbDhOF
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso7682474eec.0
        for <asahi@lists.linux.dev>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720130; x=1797324930; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=eeDbDhOFXTuUMnRSbw7KtndHRz2e0L+hWs51+CBOUcKh1KtWq4cVxY3st6g1S0nynV
         3+kZ3V+hYnRUlJTm5bDX29ZbKIxtDXFjOniXncih1SR9ERS/9oPxxJ984n+RrbEV23n4
         sZPMA0uvFPcrVZPhMB0N+uLSv0zfEp875M5nMzq96TQL/9iI2RbPRZe6zTd+Li32UATu
         gpd3jsrYHbVe87qK9bzaUOMftilPfrv72hiKoDv2qCjG0pzfKwM/D/twRjnaR9kGe/mc
         JFyjkFixssi6nO4mV+vXBuB2TJuPn+E7K7Zm6zmc/YcBZrZsp0SmKb4K0NnCcje+kaW/
         hnug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720130; x=1797324930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=0nAQ9xdbJupReMdNGD1eutgzM46LOqATNJ9w4rSO90D6V2XVYT1BrBu+8zui7hcQv6
         yDgdoOj40tv4RgktcdWNFEYbJ378rA5g+IwZuyRF4tOugHs7hbAjtvydjkR/Z+bZWURl
         7pVHyncGXecGxqXqBcMZ9125HTQxOXNgg3opKPzOtSiCvC0fPhtpynul/hT7AjPz6J/q
         WKiSCnfqtqyppZr9ZVK786xr8kmIMHgakXzjztoTDaQv7q6kibzoLB5rE5hVjfovoVRv
         WVT5eHHLIXJR/Y6PKg7ZoGMmPgeO2/orLYo9SYknuXSdVIfRgTSNnTaI8S7BEOoxhdyI
         cFMQ==
X-Forwarded-Encrypted: i=1; AL+hErGxEUji6VpBXGvSSliJ5HNRLvt78T1OpPWwFi7Bzguj/jpoK32E+1Y05X3qqjUAjt+WWX0WMg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGA4KT4pG0BMazirtr1TIqHgyO0mUB5bqUo1UEpI9iJFW93TZ+2
	CyF1qrXAGDrxMVyHwuEVQBWhexlSSTXf2ZhKNRbX/isWTRgJQ4DJdEc=
X-Gm-Gg: AZFdTZd7X7DrcjZkqGS8sUA9LDbDiZ3CPiTBsTHCw6v53fWKAHqlqNIfoyWW/OGVcrP
	jtDMdoYisA1j2C2KZrtrx2keQvnrFOExTEGUAYtBxXhS9zdOiNixM3ms678kN8ISfH10XUrpfGV
	HjqS3nrP0zLkrEFXbDMaXplIXmxhHqRT8agQUlIp83NaS6rCaD0BxY0/b63QsJR5SF5QEbfRkdj
	+IvfDeyfTM9g2CXBqwDinoixUzv4j81+VdJlHrgKjFMdG8+IYRRZRQ6hoGl3tfYAUX1lw5BoUzg
	XKss3UW7Dg4aeVnZHb1RJThTkKm7Bte8AMg2nKqbnVyz+1Ojjt6mwx3AUym2JfFL5t/6dqGwmJ4
	sJnmyCzT9B0/bgbUzze++7ZJ6L1VgRTBqEHxVGLKtKnlOksuOImnx2gIQjGwMFfO8vUgeJzGPye
	BJLRiLcd7HHF1R94oCKa5CorSjczMVjl1KbxLzyYXKcljo5vYGdse1L3R+SJ1xalYUekZAGS56L
	YWPwNH7rQiS8C3Knf0HsdwGBrIaWogGZGBR0GCX644Av75aoGPzravYZSoug3zA5MmCElbXidPN
	wDZZaYZDJMUz86eBY8XajilgIfhu00Pw4DVVH/7bIOUdmoYatxj6Leg91FAjxKTvvw==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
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
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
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

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
