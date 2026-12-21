Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852839;
	b=X3Lid99Nh3usTDlCIv4hr3g66tjqotp0o98rysUcrJ7yC8YbqNJNLsMEQQdQdTZkMFxu
	 IO7kNznDRJH81PieOGepHghUnRPizyoFDEYcEu2kvDKLj2fAMKyzMa3Jr2bhgYo0Mtv0t
	 5bdtiZC6bGR7MbDb5t/+JmSnJvE1F4wCEUJJVh/SGqF6fHpR4dZdbBoMZB30BGALlDl4X
	 KbUONLxtq7YrqtPJlnTQFVm9xSPlgrutGHG2/HneRpdHls3uoJoHWLGOzu9+73fRz51Kc
	 gf/wAH5MVpPNOgrVDFdLYQFj3ybIhWfwsOKAH2SSCwfJL04bx98xuNG/YFHnb5L8f7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852839;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=RWurR2olstzPPPtcIMeZakbvtr9hyWuYy4Sdz7YsJrU=;
	b=prjf7wXHuYJkFphOOBGvYYxMFV3L/h2NclpQlHjd1kmr51Jrur4fECPlmM2GMNjCZm/1
	 S9bVqpp9L4p2xjnLUUC42dUYTUatkPTh2n8q9B9OrAl1frBjvaXd8fJh+MqgKpfy3EwYD
	 57/gEcdE4jAafT0E9RRCmwlYPAUeN0ZcrhJ9RmO+rKasJ7m8JRTrZgAVATqV8rS0KJta3
	 9XHJg7b1MZEiOzqSRqoVbOC/hAYQLRvMnx08dvi/rsx26WLWJNKhujTetmfv9CSgh0Qhm
	 mWpSR+ivZLgTn+3eHpaYb/gFjYZzuZU2t68oPMcc/FvBXeN4isRt9PVy5nuCDqcNv+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=eBPkWQ9n;
	arc=none smtp.remote-ip=209.85.128.226
Received: from mail-yw1-f226.google.com (mail-yw1-f226.google.com [209.85.128.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE028606A33B
	for <asahi@lists.linux.dev>; Mon, 21 Dec 2026 11:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE028606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=eBPkWQ9n
Received: by mail-yw1-f226.google.com with SMTP id 00721157ae682-8b8f73b7093so9899887b3.1
        for <asahi@lists.linux.dev>; Mon, 21 Dec 2026 03:33:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852838; x=1798457638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RWurR2olstzPPPtcIMeZakbvtr9hyWuYy4Sdz7YsJrU=;
        b=InW0sJKGFurzsntWA6oN6r2jI33Xk0w2oGwQTgBNWkGK8Nhrrd+CGik9H0ZTBwQrwn
         bIN1Tm89o86TTt2kPm8r+axhXN6HCBHlsc1aUk5Qq7YvTVncMYAJ5eES0yq81TyugMIg
         foyhJ7rKLteGacPkmPKD9pSh0adsbyVZVktLSwhsAgbiW7ABjM/pMhYyourhigNeNKDS
         gMSh8vnRn551fBDgVZdtghFip0JG+HcS/ApsbN2/sxXIRfnymPa9/gnUDcd1ggZ+4pcd
         gmn2Aidh3CAPuJz1oP1kH9Go5V3GEjNJ67GfAT0SpgfIwZjYhjHDKpBWaDMMl/BfCNUH
         TLYg==
X-Forwarded-Encrypted: i=1; AL+hErH2QiY3g1Q1hKn+ZwhMts4W4T3vQVat+DJzSotHESphEt0DC/RacBLbYKObnfMNRDelLJ2rrg==@lists.linux.dev
X-Gm-Message-State: AB4q+uETf6HsItFvOGi9hIAEqMRrEl+RVGsnAPfbFo6DJaYopUJGQ8g2
	5Sl7rC+Yfq9ccVOwQ3YaubECx51w8nhBzO9SNte+o5EhurIeavyIwHNDNvBFliUn48sjVUay0Id
	2E8ZHbHMVmw0+M6GceZT/EMQ0fzcU0t59nmfrcyZzYYgQB7WGK4cXMq84ipYJ6hjTl/ZAaDawal
	hezSqIp0ZSr0wIp1CjzogXUqr4yz2GnNQHHpkGnxAAJEcaGyx3WTiPMHWJ7I+PwLpcLBbb8gCT9
	E10ftZc1/hmB3s6
X-Gm-Gg: AZFdTZd+IVokbg0MK/QF2WTsNgbpCNtdUtyyH5ke714UiJRM/uPabLXUpIV4fAI0vp8
	DDcn3TWidNk0lJlX6XMeDg2sNgidtH0esuWG40YCJFnkZWzyMIUMr50jCnsEZrDmqEEFvwfp8GQ
	awhX6/NQdSnEp6NeR3gBo8UbEziAnp1/LBpDXJLIxJYZKWY3jYi3RtPjBhhLDVfwjaJRZJhUniM
	uC4BRgB8ly1pbF9rAGx2Lofxwok5fZiMnANPap7R7ejfUrKtVAIV6emeYOR498IfO2I3nf9oHV6
	lUanCcQ9aiZMDbyY0SLWb/8H/z5KnlpHQ7IMTStvTonee/iiq4b273xKjfDRjB4ZopNbhFGAEpQ
	AUmJO6D/PyUiYZ2jhLUurLO51jX7sYiXTa+7ptJXgUn2jjjhuZHDGXipfsIckUCU8nmMYXYwDl6
	LZL7EJDB/tGrIAfwAJEbq4VG36oZHU8h93yjpN5/WoGrT6CMR6z/dj
X-Received: by 2002:a05:690c:560d:b0:8b7:43e3:7d87 with SMTP id 00721157ae682-8b8e33f9451mr12338507b3.69.1797852837669;
        Mon, 21 Dec 2026 03:33:57 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b8e3335409sm654007b3.13.2026.12.21.03.33.56
        for <asahi@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:57 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94d50bd21f9so888059285a.1
        for <asahi@lists.linux.dev>; Mon, 21 Dec 2026 03:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852836; x=1798457636; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RWurR2olstzPPPtcIMeZakbvtr9hyWuYy4Sdz7YsJrU=;
        b=eBPkWQ9nZbTOVccY6wvOiDcNFkvOkPO/RRi+G6IN0cb0NxZ9UCgfrH/26G7sv+POed
         3i8Yy6lbRbPOssyDmlW29NCX3Cbb3amsnZFv80c+oxU7qB2Ip+mjvHjjHaTMuAsKMmSg
         +SiVNpYEuJWrIqRgvqicsAQWqaBOd0LD3gzsE=
X-Forwarded-Encrypted: i=1; AL+hErG+p0sA67xLYLPSzHf1ywBHbGJ/g9ntOMLWfme9y5cwSAR+WyzcBvJquMjM5bs47gskr793Kg==@lists.linux.dev
X-Received: by 2002:a05:620a:a8cb:10b0:94e:49e3:9fdb with SMTP id af79cd13be357-951ddbaef77mr888659085a.64.1797852836148;
        Mon, 21 Dec 2026 03:33:56 -0800 (PST)
X-Received: by 2002:a05:620a:a8cb:10b0:94e:49e3:9fdb with SMTP id af79cd13be357-951ddbaef77mr888657085a.64.1797852835732;
        Mon, 21 Dec 2026 03:33:55 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:54 -0800 (PST)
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
	Yossef Osman <Yossef.Osman@proton.me>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 4/5] wifi: brcmfmac: msgbuf: do not wait for tx status on the BCM4377
Date: Mon, 21 Dec 2026 12:33:44 +0100
Message-ID: <20261221113346.3527575-3-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-5-dev@deq.rocks>
References: <20261127173549.29335-5-dev@deq.rocks>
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

On Fri, 27 Nov 2026 18:35:48 +0100, Andre Eikmeyer wrote:
> Send the delete right away on the BCM4377. Its tx status still comes
> before the delete response, so pend_8021x_cnt drains as before. Other
> chips keep the wait.
>
> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c  | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
