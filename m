Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=xCPRDemSKh6SF5ZDZVD1Y0QHjXIJA7cSf+rHt6Dk/zDAln/uayw3W+EzwFicX/YmQM/L
	 9xQ1WA1fRcQZ7B3x5mqO+7galBrk9Yqc7nEZWjd2u3D8bOpkvlFlkPjMIzlo/2eqRuZre
	 gRRGSJ//YsQ6dodlRTklDmOgjXIpNB9FDEbVEkBPZB6whaMwjCzk2tDrFsKC1DiMdllyL
	 9s8cyXSMSz8i0Q37ti8/MieKisADb+Pld7Ke07JMpbvcLcvgge3z1auZwsqYT5AMizREV
	 XuybUKxuk0A18eXDgsSbbLbfDKTxEhQFY3PuCQG+kfGaNzWgocg7z/g8cnby0ZE4WUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=cfeGMaNRsDvPo00Dcc/pO48WbDmHIW91j7t1u3s2t0Xl5l1/JnSQT12xXLGGjmC9o0st
	 BI0mqgx6Na8Y7wcXRijjGNjzzbonWz4b/uvXNdZA4O1Uwx14jAUS6GrO3b9Fv5VE5oPkb
	 ENsmQVe0Aa1TZQOfJqwzx0oIXSWps4GTZ/mUHWruoU7x0lvI2C8y18San1PzjUSWt2P64
	 VOk1MTRmarcapMtvz1H0a110lgb2gLhoux2+Z+od9BBXPVEgApomRz/J6Iy+86cxA0D2B
	 TReDFbMg0MdN33LeMVjWfSSOqGF8Mno4+gHeu/liDWrT6HLCxKCHjHBcdLH71+wwg6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpuvGiiu;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA08606A338
	for <asahi@lists.linux.dev>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA08606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpuvGiiu
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c71feeeaso1723201eec.0
        for <asahi@lists.linux.dev>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=xpuvGiiuGQWoFE6dAbFmQsXHrhTyKd49MFyK2t1yqgVI3B9EcEVuL1g5IJqVVUYfJT
         TWif3vTsydacQxwMccO4HgiLSwfTPzBWkEZXiuD94W17aZf464C9QvRuQ+Cv5+KKk2If
         /aLAJf+ejZzFmPcWIgt3VxzR/Cmh5+tKpGyyhM2dtgUpodIMr6Y0FoV+PmAhGCiSG6pK
         zPvH9LFDEA0Hi4Dd2rW6Pa0TqK4qPTgzYcWpPqkyPkUZeTif1A0roM47HFqcPKdRCXo6
         wRR2ckHbuNVRJdmXTX3OxiIu4PVqOTF+FhY8/IPP3QNkZ6Db+MYx5wAtv9ysq58RV/Dr
         aMJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=iFusZyiGP+x8vK8CXppSD0oLuqgxe58owMQS7x/UhpRUDoq83hRMpGMaBwD3EPW/1+
         usHFiGfXskdwjXKD1AVjCsV7497junTKD9d2ubVb6scJ6DRDlxcS7FloAPkrfeZZZXuy
         bqgfnJ0UH9MOAZ4Dq9GpXyqCxCseGqjRWszcWM3fbQghsYHLm5Q9kgkwfSC2S2DGQ5Bq
         70MiF4nWYou9KcPc1tWGFy67LYS0CXzCDmVMsUR+GkY6Jxe+DdZ4HU86ZmmaYUeQj6f3
         wSm7NiwZ/GtCN4eC3RvgA0EAPfEDm9HEuzparvKCabf9b0dt3N1emIRyInwzmsu4a9Eh
         nSBg==
X-Forwarded-Encrypted: i=1; AL+hErFHdR9VAUFkcST2oshR5X0imegTdEVjmSczup65AQ7oFOGL97i3hTaDLBEtF8FCPeHFWgQhAQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHERuNoR8TQsVs6pxjkksHSBNYOxLWbnJlUkCSn9uXq5qSyHKJ8
	v+u8BxZRoeixLNWQL8U9aLSb4gOZRsOd8yYFodHRSvF5j5q9TLd23bk=
X-Gm-Gg: AZFdTZduqzV7A5JLs9gMHVWwyNMEZL2T93BYcGsWN0LrDaTMuvi9DpjxyWVkpzpq9KQ
	gbypl0pnYyIA5AKZBuCb+ybnIK5HUbNMfM/MQEZj50MSeJFlfBfBdc9FTwDATLVA1Etet0Fv5/P
	Dq/Oxc3xajAvtwD8vAoEssfGKf9MjgtJ05/efsdggeTWGqf7mAsg72IxnSgK1M0KbLgHsnV4L3L
	nW6R9T3T/JrDErg7QM14bOMbhV+Ba3rENfSGPlYdAvNutR/YaUV6j/KlQPnDL9v4IzmEEVMh5em
	ty5pjpTyVKEqi++J8zrLK9nexnI96ljp1pyPwlj5nIu1p8D0XPcGDTbCX/V4pEHFVTbs6y9ReEz
	iKRsYWb4frxbFE+ShB5gozsYiMrC31YPpyOhGuCVMO3XjrUNaozFMuksrCnERP4KAa7POh4DEqX
	+FMiRl+FAqXYiuUiF6dWZrwfuYDIeKxC6FblTQNXUVUIGzJKY2OcOkTEjzUcZadFyiQRcAZJmIa
	OVoUQaQ5baHfCOWj+ck18wlfOucLllfr1AKGCO7rc5Yo5vVZxg80aDKHlxFsDWJAaVfDBF/ELYe
	G6JIs+u3U6qMDPXD92prr3wqRDvWUyyxNG1jZRVtsBbD3LAOXLeOkCs9Fzn89Q==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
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
	jic23@kernel.org,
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
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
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

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
