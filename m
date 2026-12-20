Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774084;
	b=fF+JCcpfbweOumEs6b3pTPaZwayFELOff+cAjuZkBVIIOjfy/765+MHi8Gox4vJkF43g
	 opF/UdpHAFrJ8ZlQ/QTlw0EyXpgsQClA7nqI0XTdbSQLJeOv3PNM6H/zoDB462xkGgJm2
	 zS36DuPhYfxPgw/gciUGn0WLx0Z/JdupaP7Q4QaLB9UYtbHnKKYh5Zohlyy0eKQrHoR+b
	 OyI0S/S4aqKHfiVMYCUxiof5fqPyo8xfXTtWnGNsD0VDXJZBkuFzFtRONKB2YcRP0i168
	 3KEac834x0m0cjCxVLonHvTckD0Kn6hoPgENWMfpqWyHYX4/SCoqlZEGNUw3a323/sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774084;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=pje7hLJ/KFLHYyJNpS5F9qFHiWudlE6WQmaoIS23lqI=;
	b=LlMqWmcPJByrju0J9CS6JMMmSTANWbuhBSNnLHogATmwPf5kCNa0z1X9C2oS8Yz7VEUW
	 whjTisN8xokmgl5lwSagnYhHGgW/SkIiopwH8u8UR4eHoXx8O7LDn5YcQHl6eKthjKX+e
	 rjD8gAOuFRu7BexSwmJaL2kLX+jHcaZMDBp9M6Nt80lgWcZZRe25NAhggo3Q8VUR+HDga
	 OhlQSqksOBSaO6GQLuRclLIPA57Wox3oc3qY/ftPLP0li7vDpPrry2E3QhI8zmxjonh28
	 b6E/lU8F48upUKfXBSVr65bJfnqW7Y4cMeYABdaSJ1Eo4nZ+bRcdZDRTRPpsmr45n0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SkAIvdhj;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E719606A32F
	for <asahi@lists.linux.dev>; Sun, 20 Dec 2026 13:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E719606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SkAIvdhj
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f5298ef30cso30590515ad.1
        for <asahi@lists.linux.dev>; Sun, 20 Dec 2026 05:41:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774084; x=1798378884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pje7hLJ/KFLHYyJNpS5F9qFHiWudlE6WQmaoIS23lqI=;
        b=Py/fPPPMfShTor4WWxb+ro01dem9nptOwgxu4vI98hMUioCKFoz4B0TVT05TKHvtkO
         syogPujLb1ShlLyS99YlvRUmK98vpbRo2VX9ZiOszkN83QN7DgC00jxrl63pKa2On1KM
         MVF8CAhe8W4CMElTHg0ivyV9hMzAxWe7/tzQptKqWKp2mbKXXDj7ZGOIawsSe2dFqIj2
         aeNWcwiHrYNWlqiqZ79xPmYci7Fwde0ePukL6djeF1RVEOXpWItOfOs4ZKmnkWel+x8D
         O1kdmQQk+jmktu/IymmNR3gg2JpiswStZPzrLiV0Fjc41DqcWv9FECIng2ZWdBY6wSnn
         GvCA==
X-Gm-Message-State: AB4q+uGMb8MnlXjxSsj5Yrq9Em17acbV10GrhR/AbsN6jkBTuMoOGwyJ
	Bit2xZl+OvEWuZxLQDIIkKeCQ9OPPfkviPawV2AVdBTjAw9jVeKktFQtWg2RhjW36/KxfuUXXhL
	LkR5BTRnOU1geCXSyp/fq41t73etK0AM6SsN5ISfB2GrRRnSNsQnvCYfuBEHRfQrdp/Wo+w7FLn
	8xAdyzj7yovP9DRAs20kXaMlKFwhco36xcKu46Xqcw3ATTD1mqbg56LDGN4+C53VdEGqZ2gmcYH
	juwkX+JBRwwf7cC
X-Gm-Gg: AZFdTZf74QUHMa9qH46bEzAivicnj3/lHAsFEXqtLZpt3XNrYiymviVQWNRqlJRcO5h
	/Vbq2Swv8pIA58+ZEMruEIxbRqOGIxZSRS/j9laRhsay3cR13HJqee1x9KbKNd3baKuZxk9n5wg
	Kf14+ZzsFSRf1v51cn3p+icNtyF86Y/qpycaAokI7L5kjng+f/7CHqhjHr3K4dq9A68pYyT3m+i
	HSh4GYFmaU9UPQJcdBQcP+qgDoh5U6CZeqUZbSX0W2W5BI0/4ofe8GdWveX//l5162h6tg5v8Ey
	U3jNwCfCnYyZAJTeWSePsGGbov+RVgy7SpfRykceB8/Tl7Fgd24a4CH6Zatpswq9k3kgvC7phTv
	JA7U3zLkE55j9QFBtknYiTgKhgalsDdNzuhPBCeLBJShZDRLftEO4EbuU4t1gFwAvMsV/B++zWE
	rkOLtBmrBfpi4wSOf/9Upz4lw1YbyqFMvwsw7997oJvARk89s=
X-Received: by 2002:a17:90a:e7c8:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3b9b43621b6mr3417635a91.51.1797774083771;
        Sun, 20 Dec 2026 05:41:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b0d4bdc0sm3145614a91.3.2026.12.20.05.41.23
        for <asahi@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aae88a7b5so2247550eec.1
        for <asahi@lists.linux.dev>; Sun, 20 Dec 2026 05:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774082; x=1798378882; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pje7hLJ/KFLHYyJNpS5F9qFHiWudlE6WQmaoIS23lqI=;
        b=SkAIvdhjmmUZkZSNo+q+FXtAKW00IdcH6n46LNhADO4Dz360aDYYAByEEou0hglmyH
         leUuoyWWEd4zz/RohN5Lza6E3TLlJJB3Viic+U9IzcmYxxhBF4hbE1SlAmqaVXcSZoeA
         Hnspzg2qSayEMNYwczGyPlzJzWhhpmMQF8J1w=
X-Received: by 2002:a05:7300:2d06:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38abcd506acmr557180eec.20.1797774082188;
        Sun, 20 Dec 2026 05:41:22 -0800 (PST)
X-Received: by 2002:a05:7300:2d06:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38abcd506acmr557150eec.20.1797774081647;
        Sun, 20 Dec 2026 05:41:21 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:20 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Daniel Berlin <dberlin@dberlin.org>,
	Yureka Lilian <yureka@cyberchaos.dev>,
	Neal Gompa <neal@gompa.dev>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v2 4/4] wifi: brcmfmac: Add support for PNO version 3
Date: Sun, 20 Dec 2026 14:41:10 +0100
Message-ID: <20261220134112.1913270-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-4-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-4-0b38e2811716@gmail.com>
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

On Tue, 08 Dec 2026 11:05:20 +0000, Michael Reeves wrote:
> Recent firmware versions introduce version 3 of PNO settings and result
> events. Unlike prior versions that only provide raw channel numbers,
> version 3 provides complete chanspecs, resolving band ambiguity for
> overlapping channel numbers (e.g. 6 GHz).

The configuration path still drops every 6 GHz scheduled-scan channel because
the pfn_set channel list contains bare u16 channel numbers. Version 3 is used
for the parameter layout and result parsing, but does not enable 6 GHz PNO in
this series. Please align the commit/cover-letter rationale with that actual
behavior.

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
