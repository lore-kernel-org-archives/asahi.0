Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227271;
	b=zRT9UgL7bwO8wWAeP2IxucbLIwwsjktPXZ1PIORKsYexRWyl+72Sd4ZwAcLroPHctKYg
	 5uBOdVzUNGgDlNEjAk7eQJ7C7ZWYgRUSmA/woviuhXV/jesRpYXKtCgquWfTXxV7ct8QN
	 1m9YI1pIieeo5UNJGIDO4XOh1JERAuZeW0Yeuoe6/WH3/dIo7X2FK0mTWYV7sX0RFcOuP
	 hE/bDLsucVx7xQfuGz2DHmPPd3rQWxu1iMJVC/bl22VXdJO/An0zgNayYnhlVgYpdHZsF
	 /qmDRTrQaoNE/7F7vG9mu/v0VUPlWHj1L7GywVlkBAuJxnZ6eKXQLawM67sE/xRrSAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=;
	b=CrT5RoOX/3NT9TKsdOjSLsMI+Nwc5Zh+P7rrEUXn4+2xfuoPeVxh/EVXEmvaJL6fOa/l
	 zYtnCaDu7QfdmDLk6VQVmSJ96aVCR4noaU+7G08M8NYGlE+n3QN/BbLchL0CPkFfUvZ9/
	 Ugqv3eeQXdR5lDXTTnAN81eBaCZHuie1yNChf8wahMOHI4kOjhSXvs8BJzz79rhkFKwD9
	 1FgSqCHHzDtAhcsVq/t16lyovDBruiUKaX0gnSoRl/uoW6iNAqNGHbRZPuwhZQtDa3DhN
	 KCRIkKqB9OeGZZPqPgKTkUy+viB2AlCleL94aGukhFAuLBRc3LQOTqySjFwTZBueIBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=P6nONniE;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F5B606A31D
	for <asahi@lists.linux.dev>; Mon, 14 Dec 2026 05:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=P6nONniE
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1615689a91.0
        for <asahi@lists.linux.dev>; Sun, 13 Dec 2026 21:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797227270; x=1797832070; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=;
        b=P6nONniE/wk7JZFY+L8S3535eoaDIYzQ7XRteKXJOW/XSsWRLS8b78Z1OxPZPnIOxA
         l7bcWlpMfToz0SyEN/C3OFHKzNvQcN6/GkhUiZ9YAK3GpsidHg8xqkGdJvuNZe6x1yZL
         XRVtUHY0NHgtp6yqP2XfeAA2ZxmUGVjp13/o0yKRBKP7FYncSINjSrhxTpIz7iZ7od+u
         DyrBzxB3l4cFZWT4zT897DlxvXObNOetrmeJ4WVKIyD66YhQ3umYXTfJaRH17TmQ9tLn
         Q7NvAK9ZSibLij0DRt2sy4Km/RpYUM6WTWRGCYLDeqfi9PNjA/IXD3vYFbF0KU9ZTiKI
         QUWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227270; x=1797832070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=;
        b=1Auy9KpRgl2swTWG/ntCXtc53xRV6c6e8ExQUSlbK3LD3jXDkAzZyxde4CgMqGeLev
         gevpVXQdXEav42pNmzSLUAwO/MdvARgfjOBhqo6RKZATnz+o3DZqVcRcUL5L6Gc6kpc7
         ZUMh9Vn8+lpmNJIjXHuOVQYcUygWDxwo61PgLonlJgL72v9XSzrKPLxgSUiDpbdx+uaQ
         cV+D0I+/3tQHXMqicReiqFsXX9XRTKN7YjlfZcWyrK15CESyjQx4SthDxyNUCVNlvzk1
         TE0VlFi+Baxb6Rb7MqWQ3FXlishQ0pDv9rh07CZ6+7a8jUwuIq5Q6MHQNLqy1Qq4+GvP
         MA8A==
X-Forwarded-Encrypted: i=1; AL+hErGBsF74RIZcpwE3ZKfTBn/AD32lLqyRM9Ys8BoRRpYzIIQc8WyrmNNMEw7Tte96yTa5Aiqk4g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEf7J3TgIsV0+eUu7/OAYXiEbQ6yDTeOnr7pUnK0Kit8CwITv1m
	9uYw4/upJ6sLQ63PyqTHmIlBckOHAHgEBjYrP4kV9qhjRuTtaQFR8F1Xh/rqRagjOt4=
X-Gm-Gg: AZFdTZcp/ao34ONakZhal1sAd/3+EROQ0XvhPVaeBFIhmLRazgrVw88QJAYgC/Vmrx/
	JXs4KN58zF9hiYlI7au9k9KStXwev4sYPo4HgREd0WrCVzzGBdMs6eCBLmNGlrzXI+3+MDMYFLt
	vc/QP8dYUEi5ynLHWvipglsjMJU+GV04icjqnyhLF8LgJGnkjdL5JW/d6uxpoSYm5B6eM8s2zdr
	R7oylwjBN9tmljkX3f965L1gcGhAbur8SHTCJCcN/4jsaP2PNJtpkWmoFNHsggXOGfR6rLuEI3p
	mwdS8UROSI0ueytJ9Ti9HOk0dUt23JPsXr852Sf5FKejJp9UUmu6ivRTrQWEBXL/Q94wS3IlEDA
	MoVAgkhb9s0648ZKFPItSebz9mz459AT4DvWD78oz0i4X2aZ5MlSwiskpn/QiMtHSjm0iDSWmRc
	+/3lsjfzBg5qrmbhHh3ujuSZwB0/W/gmaQRucTakuMoW9EV+5EPIkiJBA294r+OdByCLh3G1FOI
	ms1+RfHj0aYn+xl7U9xV0Ytp8i8820ZC1G80bUzxKdEapMo+Y2mmjHPNeB635cWIzwftleb7m8n
	BC6MYhqXCVxudaHIFyJP14qP33oaecZVjwlZy3gqWaLY7Fq+CqA=
X-Received: by 2002:a17:90b:314e:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b8e06a150emr4493359a91.31.1797227270237;
        Sun, 13 Dec 2026 21:47:50 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm11321152a91.11.2026.12.13.21.47.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:47:49 -0800 (PST)
Date: Mon, 14 Dec 2026 11:17:47 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Junlin Li <junlin_0118@163.com>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	"Rafael J . Wysocki" <rafael@kernel.org>, asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] cpufreq: apple-soc: release args.np after of_iomap()
Message-ID: <ax-DA-jZkpQHTfIw@vireshk-B250M-D3H>
References: <20261212105501.82997-1-junlin_0118@163.com>
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212105501.82997-1-junlin_0118@163.com>

On 12-12-26, 18:55, Junlin Li wrote:
> apple_soc_cpufreq_find_cluster() drops its reference to args.np via
> of_node_put() right after of_match_node(), then passes the same node
> pointer to of_iomap(args.np, 0).
> 
> Keep the reference until after of_iomap() returns, releasing it on both
> the !match error path and after mapping.
> 
> LLM assistance was used for code review.
> Runtime testing was not performed due to lack of the required hardware.
> 
> Fixes: 6286bbb40576 ("cpufreq: apple-soc: Add new driver to control Apple SoC CPU P-states")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>
> ---
>  drivers/cpufreq/apple-soc-cpufreq.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

Applied. Thanks.

-- 
viresh
