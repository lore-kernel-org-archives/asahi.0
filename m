Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383134;
	b=fw2j1/BF1GzNr89jXi+ik3sLDrrn1ErtcpcOpkcuf81+jICic97cEE11gNBDu6hCp9kV
	 tOph1zD0ah0a55Uc5nPhY8xcYEarulniELZGQ9Ki6e+d6reFcPXXq9ZFxuZ7K+38RyOVT
	 k25uAvPhuzUX3KqWtvwiaEfQnl9Z1kE1TwWI4Oqt5bT9JTclIUxBFjV4MxL7bHLrX9SW3
	 OpY5DXNu2o0BvR4aDmLFYyBAOZSYC3n5efjs7xvtl9C6pLEkm6YwT6n0CXNW6EBKFIex+
	 vGu1ll5XAIm6b2wx4PfV8o8bWwio0BYskZO+/0E2syUXX4Y0O6ARLjMVx3wBq7eg3RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=HBJZ3DdGPcKv9/z1O8mIL0HCYR3h5+tb6UhdzOkpuSs=;
	b=XdN4DTOPhwR3NrcMXJfN1G3dsza4ltoEWGzaR5NiwhY2v5y/hMdn4yygSir0vfShUkAV
	 FPizINMloURrNh8NhLyJGRzsnFnhU89ptLAjKH+I5ElubhtNg1iI7B45fctOA/hwgRg0h
	 yivK2/MZOsYAF917fkrNBtAaw26Nim2scF5MyTSfaAspS0e25isJ79uGmiK3NfAUcmM9L
	 CR//D/ZVCU3R7ED5Vh68oIn1/lmtOUNS5J+tLLnOPKB/KahhJUhjq4NX4wmu22yp/EYUi
	 GdM7D1gzUFbgSoZMQijTfU8xZG4RIy0MzHCg5zvOOAP2tPxD8sfvr5iSN1qhpDUZnMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMFRBSME;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A05606A322
	for <asahi@lists.linux.dev>; Fri,  4 Dec 2026 11:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19A05606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMFRBSME
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1390216c88.1
        for <asahi@lists.linux.dev>; Fri, 04 Dec 2026 03:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383133; x=1796987933; darn=lists.linux.dev;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBJZ3DdGPcKv9/z1O8mIL0HCYR3h5+tb6UhdzOkpuSs=;
        b=lMFRBSMEIwAai0ONDLFKOWdEnvp2E32PJDx2sQG23T+7ttr4/tyLgish5MSKDIuC2+
         H9JXDJvXWnRtLPYIC6YDUUzUE+t9ZOK//N60yUJ9fGuu95R5XjXE4CmZfqkpYI685loI
         2vuTS0R8b0gebul3McKxCn3RXwZ86ZXG6yydVFjUEMgidowXbNXE1vuzDrUqPakMR4gC
         UwMwZmnooIWhbFCh4xICUjrD/i/Q407wKLEMiv9GRDciRHMzsbkHTe+vtpv9JYLzF0vR
         6yJHmxXuTe6JDpdd0X1y54/tz1QsOP0bw2hGy8dV+13jZxXCfl5UZ95amw8nPmyNHP/a
         xrWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383133; x=1796987933;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HBJZ3DdGPcKv9/z1O8mIL0HCYR3h5+tb6UhdzOkpuSs=;
        b=Fc588MHygfVmfz0q8Yc4LCxDHNSkQKtycbiwvu/JysloSUIxBwXQy8hPGzz5C933Ks
         qhIsZIGEkH5G0mXtCrXOe+SWuOVwcVfrXY/vIqU+LC68441lS+212aj9mSdflidI61Xm
         CHkk7fwiI7PGqtLGctp0hkzc+R1PEdYVOy/VgIOfPwk8YKWiMMrbWsjUVpoQe1M0O7Df
         iaFJm7F/K36rPF65RtABGk071C6SIsujpdARiWHz7q+qxHri2oMQ8F21VjREvTzHJYkj
         fH2SAbvhttarc3lItttJrY/ah7PCqRhtBvDAiwiPAyUZf9M1oS1qsUsSUmNfnIcUic7y
         GyLg==
X-Forwarded-Encrypted: i=1; AL+hErESntcS8hazBRqijO8S0yw8eUvVLXvLj2txQFTJ79yjXO+tLGz3AN30Bs7MsRPH3u40JWkjcA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+gX3Ijk6lIr+GGT1Lieh2KIzRKdOSreyNEuPLNhWnPOHZUGNAo
	ulk9HSd7ZYRlnoxTlFVYk7mdzmd/7hp67X1WKNxp7/2LoGhhpavHzzDf
X-Gm-Gg: AZFdTZef7+xA2Y9b8Ymm9HGk+8VIvYbF0UhguXL12q6kREZzrXCphR4Cflb8ELhH1Lx
	QYSOM2e2oEwAFohmM8NqtDWFRSar3HSWx+hGut55ezSocr5oCuS+eonaYpzEMn7bUAcP1quoquo
	oUeFheGxE5Vfrg4LbLJ+8T6flU2f2dRJx8WxRxSM6djuGWTGdcQdmgAyp5fwm3tMeLWA2q4T8qn
	uc4dTp4aCXfuI7FtQkjaHVGXseUEFlWgOFJqVxdrGiRLMGgwELAJ9KeBbyg/MmAKv9jTxfhJkcj
	jg7bazjbLLs9q4MRSwG0AaGCwC8tfOwp5SNFGwc4yJeyfE+QY52Xa5Z/bPo5iLf/xMfbL3bkxl9
	UgMy9kBdXCtjHaMX9/c/lIe2l0N7DGkrqOIQt7F5z4RRWl2+vCPUyGVCwst0DVdE/oM25XjGui/
	dC/pBWNp+DaqabciL4MA90mtshCti96r7siuY0RGw5dUOiPDyWAaV7n3DB1eENsYYYTv25zzg7V
	0HqQpg1HqWb75C9Y1Qw7h1DQ1qPZ/yiT/XL9hmw80OZGs2jmYtoQwkMLm7BACEw6nKtu0oEpCGB
	jkg0hgUuME80R02KFMCSTDfYS5rgWIV9eAV8uihqgNZnFiMOoo/DDHTfavD1PRi+kh+/bcwjVMg
	MXWiLVQHLggjOzQHAOuZRfQdJ89TwEpGKroinOMt8AhGkawcygYcWWSeDn3r5
X-Received: by 2002:a05:7022:b1d0:10b0:141:5281:8a41 with SMTP id a92af1059eb24-1b5d70c4758mr1597499c88.9.1796383133157;
        Fri, 04 Dec 2026 03:18:53 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2400:2410:bf75:9000:c54f:a0e0:45c9:4914])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm6607939c88.7.2026.12.04.03.18.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:18:51 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: gregkh@linuxfoundation.org, hdegoede@redhat.com, sven@kernel.org,
 j@jannau.net, Thinh.Nguyen@synopsys.com, asahi@lists.linux.dev,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] usb: roles: serialize registered checks and
 unregister under sw->lock
In-Reply-To: <axKRdxbxbLXY5ytH@black.igk.intel.com>
References: <20261130154304.90482-1-iasnezhkov@gmail.com>
 <20261130154304.90482-3-iasnezhkov@gmail.com>
 <axKRdxbxbLXY5ytH@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 20:18:13 +0900
Message-ID: <179638309350.28131.17575846917506392240@gmail.com>
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list

Hi Heikki,

On Fri, Dec 04, 2026 at 11:09:59AM +0100, Heikki Krogerus wrote:
> Sorry, I failed to notice this before, but with guard(mutex) you can
> avoid adding the label.

Thanks for the review. While preparing v4, I noticed that Keisuke
Tsukuda's earlier series fixing the same race was already applied to
usb-testing as:

  2480026d552e ("usb: dwc3: apple: unregister role switch before taking lock")
  3fa9acc765d2 ("usb: roles: wait for callbacks on unregister")

I am dropping this duplicate series. If you would still like a
follow-up patch on top of usb-testing converting
usb_role_switch_{set,get}_role() to guard(mutex) and documenting the
lock-ordering contract on usb_role_switch_unregister(), I am happy to
send one.

Best regards,
Ilia
