Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413410;
	b=5OG4COv5bViOjr3NmUptVZRcagzqzdrhDDzbLUbenjyW2ZUsvr01odyVnv4ToAaOpaBK
	 //q6ahfg2GWS5140F8/JvvhQ+0Oq8v+beu2nysjlie3VOdmwv07Nlh/SlMP/31WAYCoEM
	 WQI/pdmTfolJ5XmqH59wCQu3ItZcWGK5ncJL5Z8MqoVCA71dP7G1+Olb38aYOYYAjQYyH
	 wk8k2ZofH+miKSHeBQaalG6OSvgXyArd3a7/voXBmOXWMjZsDaRZ8vCncx1dbvd84lXys
	 emb494d0jcCabWr+pd78OQKUv/sPGp/+dW4uRQ3aMZpPeCLFz6EVjs8+rNLlhCbRNwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
	b=QSiT2eBNe1xVdpyM9T2HoQ7ggdm2kJJiPweJPRHk34y58vwzv1hIbHYVHigC6rHtEEDM
	 2HliG8J/MQyIHCMy7450pauONCNqfybA5tF5cSXQkpjZlKnpkRYvJovuQL6VZKcrmsMUR
	 9TkKdbNaYWS0BlSLu0l4uEy4XdTfSsD76ru5XhzNpWnmxhuAniqqh3b7gXrjV4Zx8SMRW
	 5IIFJmSvsO6VpgvmUX6meBSQjWQvdHIjEND+MHLf64WXo5uCa2foiYX2NZ6e41M29o331
	 lM0NDgMZS50iQdr7cqvLBIgCqqmOt4O/qFcdSOQYAwoV6yMH1adkbSep6ZAKTSyhpvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fzo1k09Q;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E23A606A6B8
	for <asahi@lists.linux.dev>; Fri,  4 Dec 2026 19:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E23A606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fzo1k09Q
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso1628965eec.0
        for <asahi@lists.linux.dev>; Fri, 04 Dec 2026 11:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413409; x=1797018209; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=Fzo1k09Qzhy7LjD3cQ31ZWDLiDFEcXIKQOk6tDM2AegUoqa+I3jHkpf7ELn900M27P
         6yLgsOl681HWKEtPvP+u/bUlY8ijqvMBJPRlxKNqECaGgPWaVPebzMy7F3oV/gfdGkTj
         j9YjDXINmas8Di76DALBgF2H8jx6cyyUvBnNbn/2+b3H640dVimwCf8ynK5BuYcViBPz
         dLYTXReR+bGlpklbivFINoOO5GQQ0oHUDEiErg4MY8T4I3E0QG7ROLx2PkGOiLlwUekZ
         VHAalWYaumguf2GtBYOfmNoqyKtkhpdt68NsjYq4AMQYEhjmk4UGhAwxBNgq3gIU+FMp
         e6Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413409; x=1797018209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=zzzRTxiENlWV1celPsr5oB6QlLNigAxHgaDb501LPQeaZYYk4Kgaz2ot/SZ3iIJtaT
         Vzo/LGWA7/7FsPLXGwaC4ZB++5PNn+4ix2t0tesqvNZw2QvAt3fUndeV0VU5KXQ79fIm
         1ZOkdC1N5AaLnttDPl60vQCbCIJd/Dc3OJTOuQ8HuiWdyRsbZuV0byxSXPeNs4xei7hz
         1/LwUwV2w6SC/fkJjPmQXUlLjGCGKnsz7y8X9BE1WHFP7eozgVJmABeGhKblxuGz7is9
         vMdUgC3tBA8Epsw2AgCWBy2rM5TSgTanb+7Xc6ehiRUKHiEeOA8dPvzRkLOI0ivpuwGV
         6Uaw==
X-Forwarded-Encrypted: i=1; AL+hErEn9DnP2n2nLYO+za1j6dThnO7MGTRBt7uu/cGlZ7CEf/TopoTakp+cjUpGnlA95By9DPyxiw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHD0ehWBBozcnTFTdnurDS51fu8nDuvCI8AUFiWgur24oheML6e
	tV6Ulin5m+zt1Iqxnn0Qwki4dA3Q3dsXE/XujWxEH+2p/A7YO+hWcxc=
X-Gm-Gg: AZFdTZf57PXkq3i8ULus+CUYel4IPMVP8HgTsgFqxW4DrfGyL8GFMFYwcVltqIQWKLj
	CwGE4NNTBSLRN8jo9sj1o9ajihedHTkZ5RKPTOqn8DPvDs/EriZI2sbe48pS+rd54n7ZeIfcouc
	sviOygyvIcyL1kHeG8HnrcJ9uVmnIHHCGEElnglo3Clq95Yz/VDJsn9G8/LR3jWmEQnfhE5ujNI
	XJo+5e8ZEGV1ZnPnjMgVqw1py3M9Eb1YhQMq7Z7Z47penp8XXwyEGDpOoMWnYl/Kj8JBB0l7zfg
	AXVTIWQJECZ4YJYbhspm8URxvtGAoco5XcoTZQgplIylh3PPeiioLgdmoR7150En8N0hobcsBq4
	FzTFtNQCEmLUD2x55Ogl/M7avC98gjzIrFlH1Y6gcJGpzsVHBILRg7xisK352FMNhHCXYqKhH1x
	dVmMaSgNBcJ33IbaYgOqylmCL7A7ceAeh1ZQGyit6C9XCl+H8dFlpoq1Q7g/rIdtGQEyntSP6zA
	4O2c36rogfHWDdh7oPHG6KoisakLo/v4ZRId8Ra3NILusKKqZXJpDsB4oMGnw/+QUsBg+vV3wH1
	PxQd4ZsNgFNk9SU12P3kU42IGX2fkCUso75EKHLDrJMnEFairw78xuQMPxSkjQ==
X-Received: by 2002:a05:7300:dc14:b0:386:d917:8d8a with SMTP id 5a478bee46e88-3875219719emr3538675eec.27.1796413409302;
        Fri, 04 Dec 2026 11:43:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm15679300eec.18.2026.12.04.11.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:43:28 -0800 (PST)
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
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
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
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 14/14] mfd/macsmc: add ioctl to access smc keys
Date: Fri,  4 Dec 2026 14:43:13 -0500
Message-ID: <20261204194313.2874-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
References: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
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

> This needs a key whitelist too, AS has read-sensitive keys.

If thats the case, i will just disable reading for AS, or if you can provide
the keys that are read-sensitive i can add a whitelist.

