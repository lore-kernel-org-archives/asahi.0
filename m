Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167714;
	b=ROjuDZRNPZPGT6y0JVI+Lv+KWV4fc5DE9nh+3Uer/KtQ25VyP72HAJLCmLA4uRw2nNa2
	 KO+M9zqdEew8zE5p96yQdN2f2CPfrwUk7weRAVSCdAISw6hCZfiRzjXhwwpGdE+C2xAD7
	 ZTP4Kz5yPRz/pAuRpkGC9k/BHxKacGtgpUyBwi0pyBdh5pUUt/DzADnHYuSoA8HRrBviB
	 NryqpHkOr5QziOWY8UCWl7nLhZPawvF277kyxIdvwZDlzBFZoOEK2J744lQOFC3yZQUHM
	 bidI9/E9SaxlDwraxY/O7fm0mEH0dYLEBJX5UYRkSl1CRcrV9VjS/Qm4HzlOOLrPs/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167714;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ohcvzDO85PYo7aHqr1pJDXyVQVN3kEUifrrHuqTsFVs=;
	b=EVrlfdqmoIoA2LICV+QNmGBDn7cAJBrlXVKgnM/UMLjFpiDy10InWreZCAJDpCzqSIYU
	 snGw3NPndbbVeMfoI+85v8aKCFONlEY8cAxkbpeuIeKdImelLBMSmJlAuxG9LfyftT2VZ
	 oZywsCTR+nQibNyQ7+wzIFk6CM9/MbZgJbg0sU3tRFTLYNEqU/XNFG7fI/RhTyWc1i0Gg
	 jItFqoNpqXGxUK2GHyZu0G0t10cU7eo9n24crqCaSamudVs2EGzMVkEEoAoUT6A1wSl2s
	 4mDhcUONDdnUEaie6JBLEm7bCceRZRrKMvD85/PuNPG49XntB0Sc7EVeel1KpCfHS8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yby3F6ZD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D669C606A320;
	Tue,  1 Dec 2026 23:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yby3F6ZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4B11F00897;
	Tue,  1 Dec 2026 23:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167714;
	bh=ohcvzDO85PYo7aHqr1pJDXyVQVN3kEUifrrHuqTsFVs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yby3F6ZDNn1xUrsG+sLbQQ5o+GPo/saG9g4GmBXPaBHi1gV/Y7HKm5z/SsknUI9IZ
	 J/wKyrFguMrIUgSxyAHralCYQROz/AehlR9m3Ouh1YGgZFDtelfga0RKFpC6D4bYHa
	 SEdbqdJ50Bj7hH81wW/xlI0Fk6BjkCPryPF2A6wtKzqo2P9XyJQSJnTqoEn89iL9P8
	 fF3n32TKDmu8qAV0zDHqLlYSnzNVu8PgIb/jVRTOg9UkDBlowCt4DKyOQP/SYxKSV5
	 8cJfVdL5X5s5Sw6xtEqMD6sTLb0E+0SiP9PD9ZKZntlvkoMhBpdKGcrnxQjnvg7k5R
	 9astEQEsUs4Hw==
Date: Tue, 1 Dec 2026 17:28:28 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, Lee Jones <lee@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, mfd@lists.linux.dev,
	Conor Dooley <conor+dt@kernel.org>, Janne Grunau <j@jannau.net>,
	Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org,
	Neal Gompa <neal@gompa.dev>, asahi@lists.linux.dev,
	devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
	Sasha Finkelstein <k@chaosmail.tech>, Sven Peter <sven@kernel.org>
Subject: Re: [PATCH 1/4] dt-bindings: spmi: apple,spmi: Add t8122-spmi
 compatible
Message-ID: <179616770819.764826.14750119123347845182.robh@kernel.org>
References: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com>
 <20261121-t8122-smc-dt-v1-1-898f3f5d6228@gmail.com>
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
In-Reply-To: <20261121-t8122-smc-dt-v1-1-898f3f5d6228@gmail.com>


On Sat, 21 Nov 2026 08:34:15 +0000, Michael Reeves wrote:
> From: Sasha Finkelstein <k@chaosmail.tech>
> 
> Add the apple,t8122-spmi compatible for the SPMI controller on the Apple
> M3 (T8122) SoC, which is compatible with apple,t8103-spmi.
> 
> Signed-off-by: Sasha Finkelstein <k@chaosmail.tech>
> Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
> ---
>  Documentation/devicetree/bindings/spmi/apple,spmi.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

