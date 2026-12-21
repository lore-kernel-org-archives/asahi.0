Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852834;
	b=jx9scCSuVAR5A4hWN4W1S5GQG1F1R9hrPe6iOnadEY4fyf2GvevrV6iOs0umsugajCIR
	 DUJDgf01hyTb5bIPtqyP2KWSE5rj5n6itS8T862IyEuEAkTRNtdeqY59SuUzSc9rsk2b/
	 oMqEYqG22u0IhVaO6uLTGHOxiCkRFlLiOLiU2ep7AcJdT+4MgwMURiXnskZEo5kuebZ3x
	 89Hn+uKUydRPlle5JjgHbRPP2kqhh7JkpwLbecqPpglzyPnU0+xWKofU3VoOiA9Vk0EXz
	 QXiL9SvkFLUvb9cEDRCca/DWFdgBI6yyME+xpnIHfz5Gl+Z8AlPqFsDiesKeP7WSCyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852834;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=oTlEAavOxFFfFz8GZ7/kKR4KpVaHm8n+7lNeDowEWaE=;
	b=MgkEbHOuLofzQD7JH5EeNM2eSkOUbXo46uj76KnYQdjffF3WfAjDq97RUYRszLTsrZHf
	 tl72CtQRffpbHSChh4B7Vrv/gAkS1drf+/D9Qy4AwtVWsOJsZLNP3zlGXefqC0yjx2TQF
	 HAdelHRNh2VIPNpY83XhD8kYALIO0HhmOdRxjCAp0VERQ3w/OtMpy7c5hoz2PbAqWBfJ5
	 Jp4b1Sz+BnbCyu7mDcXgAAJI1ZGUvLftBn71Np45KISCxCAyg+oaSUuVqMPGlVNCpCi4I
	 VoKfKSeCi4w4NC/MgerHVcbOikt6JIDh7rewtpV/4hTCpfzaxCjA5hdQqsGImdpI3GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MgYDmv4R;
	arc=none smtp.remote-ip=209.85.217.99
Received: from mail-vs1-f99.google.com (mail-vs1-f99.google.com [209.85.217.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D38606A33E
	for <asahi@lists.linux.dev>; Mon, 21 Dec 2026 11:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D38606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MgYDmv4R
Received: by mail-vs1-f99.google.com with SMTP id ada2fe7eead31-7db1b2b94b7so969514137.1
        for <asahi@lists.linux.dev>; Mon, 21 Dec 2026 03:33:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852833; x=1798457633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTlEAavOxFFfFz8GZ7/kKR4KpVaHm8n+7lNeDowEWaE=;
        b=ZwYqo2PjX31YCZUiDNBYwU3irj3+ROFGLvY93Ci2MpNxJKvwH4qTpGxL9CuifwLMm+
         PmPSurgp53obCJSzPn8IeJEXAQSBnIgnkHQHmBeuHmJAnEsXom4B6NzRGzZ660clJtlr
         gVVAKg/MFC/sokKj13hzxRVmmJRUr9JVB3ZVh3zlmfkYhZq1YeJYJ18J4MbIIczuy8W/
         KeEo4P92egPAM2GYv3rw8235BhfTATQlNBXQdNwVW1pVsLh6aAgFX2uBLLPBIOz6mVvy
         OcLMiihBUndaHXjAdqXrAB9DHpHxYL3DooXMz4OgurX2KDuOjEHckLnWbNH3mDuVTjs4
         7Nwg==
X-Forwarded-Encrypted: i=1; AL+hErHHqpzyY8cj/wUf6fFgP2HKHmHceOGJAQk7n6CjIVqlfhsYDPIXTpCp0FIDKgtJ5Ka/asqb2Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFE579fz4sfuXYUUFTPONv9z9Z1BVswbs/qVaBNIzyN51ol3PE1
	iZK8Mc7o+7AguD2xYSw4cWkY/eSTr7mn6jRWAx91Hfv7GUJt2GvZbuz4Z5LDBBAA2z41JyLHMA0
	S1i5alsxROdJ6ilpd0cEKl+FKnIkq8nWVNh+NqgKVpfFMJ4c86ZnRRnHFRaKpUhfLpB2ERCoA5j
	DheJmOX7ytd4V72Xp1+qnAgNBjJj0dBdR0ISs2+HZoXJnvG3cPvJNJs1AchertOiqd6zatMnMgW
	T0vxy4Pa0k5lECs
X-Gm-Gg: AZFdTZcF06K0fKZmv6nzYUFc859BzPSeDstjddV8D0yl0gChMqaDCWkXz8voWkRxzTj
	Bhb7gsiYKJHJuRlJA5+VNl9GsWLhsSLTzABkzoM8l8+AQ1B/nk+mKw+s5GcJxAncIW0u/14VUQI
	DPdob4XU9QdeM/S2dCNYlCcy9uAtUF8mzzUfSrwLkOicHJzHQp6RP28GdD7BIPIOC0VyofBpUSq
	W0jSIDBPftEMH8SocbpSWuoJkJKLBoy3sfZijn+sQmDKaEE0J3IbaDKkGV5QGbifHmRHKtCeW1P
	p5iUgq2mk6MI7rjL+HbTczj+4i+5hFRYP8pXDOT//zdboBFipdz0LLDJtcZ13zT1ZD46gDdOU5T
	ztUfE87XkoU/2j+r5AjPeluEZQADRvurAn6EUQRLYMdjLGh4y/0gs5lMfDTzqqAT1qqYAN7HE/o
	mv5nQgNMU2WJ7g5SkBAWOPNxIv5p8ph2jPEzQ9jPqKqnV3aRPg1nOz
X-Received: by 2002:a05:6102:c91:b0:7c3:8150:83e7 with SMTP id ada2fe7eead31-7dd9084592dmr1518174137.9.1797852832861;
        Mon, 21 Dec 2026 03:33:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a35925bd4fsm323025241.10.2026.12.21.03.33.51
        for <asahi@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95370f75e01so120533985a.3
        for <asahi@lists.linux.dev>; Mon, 21 Dec 2026 03:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852831; x=1798457631; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTlEAavOxFFfFz8GZ7/kKR4KpVaHm8n+7lNeDowEWaE=;
        b=MgYDmv4RLuoEYE1bZW0Hbg91vQFCjxdzsmlM2eaZcPJ3PEFcPqMd2QfP1ENNTzrBgT
         /uEj3bNcPSHXkpLRriawkOR/eA1bBwT51Kc30V7AeXl7JCr++ikfNWkoLI3FKDdxIE//
         TmPVn/vLIFhCcLRGsbnEyJtyxfm39RXAvKX6Y=
X-Forwarded-Encrypted: i=1; AL+hErHr0p0ZWpfbWvLkq7/bIWSxn603xPYuhXzovR60yUHKnMNG4GHNIXfEB85ycVhScE6pamyQrw==@lists.linux.dev
X-Received: by 2002:a05:620a:4448:b0:954:9838:2257 with SMTP id af79cd13be357-9549838297cmr273113685a.30.1797852830937;
        Mon, 21 Dec 2026 03:33:50 -0800 (PST)
X-Received: by 2002:a05:620a:4448:b0:954:9838:2257 with SMTP id af79cd13be357-9549838297cmr273109585a.30.1797852830358;
        Mon, 21 Dec 2026 03:33:50 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:49 -0800 (PST)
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
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 2/5] wifi: brcmfmac: pcie: skip the host ready doorbell at init on the BCM4364
Date: Mon, 21 Dec 2026 12:33:42 +0100
Message-ID: <20261221113346.3527575-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-3-dev@deq.rocks>
References: <20261127173549.29335-3-dev@deq.rocks>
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

On Fri, 27 Nov 2026 18:35:46 +0100, Andre Eikmeyer wrote:
> With host ready in the host capabilities, the BCM4364 firmware halts
> on this doorbell.

Thanks for the follow-up noting that this also halted BCM4355 firmware. Please
send the corrected v4 logic restricting the special case to BCM4377 as you
described.

Regards,
Arend
