Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332224;
	b=rqd1D8tpy0EeamPQw5ZoSvHOCUsNUR0zFY49ZsS6qtqcwVLY0MwbUbOleF5yUyEKlSqn
	 kRHWyRtE06GilQuOn63RcKAihLf/TneBVyS1oYMkZVedpBLhfbs/HQ0k2mYSfukLGb9y4
	 TZjA8qPAL4JaJHgE5nYhAkSmEO7IKeOlb6jMTfx78NUSezklTXoYfxsJfL7P4No5q1o3R
	 vEDlaV0jRqQC92QytycyHfaWOS/WBcnhxXya9z4sU8Khms4gVM9PFHFiocvU6J8z/y2C/
	 yCQDOGWKOfdgrRVtoa+szxhQ3NuUC86jQ2ZiB5esXkXg+iy2jz0l2ffFE+UfrZ6N66Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332224;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PvF/cr513seIF2U9Wmh5Bq6sRwgK7bOxZ0hQyG/VT6M=;
	b=uYx4wc5iWCx0ZGvdvQETUPBBRSjQU/pSksgnvCEAdEND3AY5nsDuDK7xF+6nMwygAo0Q
	 Y1uDUs7o9bMFoHtFj8lQEiKLN05+Hix6OYNgKcnxA/EJoEspbUAIJ7X90U/NqFvCzJVpL
	 JnZAeuFHEGlrFwQ45sNjVovwbIWXQ1b42XoxsemR5jM4WMMRba7vmINwrVt2mgXzIG14+
	 r3tVRrqAT+JzRxCr3ywa4wobMNlXxlm4+G0eCsHXszzjhsUKxhk/kCFEAodk/bk8ALtVG
	 FqF+pimLI27/lvBc2kkIlQ0aHn7kXITnPLl8PAy7oMBNr25i/AM5OGPcqYQSb3+KfDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiEz1ugl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FBD606A322;
	Thu,  3 Dec 2026 21:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiEz1ugl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2EE51F0092B;
	Thu,  3 Dec 2026 21:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332224;
	bh=PvF/cr513seIF2U9Wmh5Bq6sRwgK7bOxZ0hQyG/VT6M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WiEz1uglEdlAU0I90ttp+rU2h6mauGbWX/m9XIxNg6xuX1P9QOnU0Q1oPVHxi+6Mo
	 Yj74sMI1FBhHQHVmPTaVtuBPgRf2fHtbEKvm0OA6raUvrQ1Pl72aSIeXpBLW+8IZFI
	 jBibNJ7B5bS1ql6Oib0o1F88v7GnNqIPHOOOXFC+7xcBLOGr+RDnamaD8OS1Me9VSZ
	 jaBf9wp4mgDlV5sc4Wx88fLi2zGq02CxS/CkqFT9TpowFII8UKEAFHO2MG4LTZxSyA
	 oaXiOE4D76KJByEB1yXAaDAxMYzCB7xN199BUX3DPvLrrh79NfBKO+cbU2IU8r6GFA
	 /qCnHvwUy7KVg==
From: Sven Peter <sven@kernel.org>
To: Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sasha Finkelstein <k@chaosmail.tech>,
	Lee Jones <lee@kernel.org>,
	Michael Reeves <michael.reeves077@gmail.com>
Cc: Sven Peter <sven@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: (subset) [PATCH 0/4] arm64: dts: apple: t8122: Add SMC and NUB SPMI device tree nodes
Date: Thu,  3 Dec 2026 22:10:31 +0100
Message-ID: <179633215469.35928.14067100508861678749.b4-ty@b4>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com>
References: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com>
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Sat, 21 Nov 2026 08:34:14 +0000, Michael Reeves wrote:
> This series adds the System Management Controller and its NUB SPMI
> bindings and device tree nodes for the Apple M3 (T8122) SoC.
> 
> The SMC node includes its ASC mailbox, GPIO, hwmon, reboot, and RTC
> child nodes.
> 
> It is based off apple-soc/dt-7.5.
> 
> [...]

Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks!

[3/4] arm64: dts: apple: t8122: Add NUB SPMI controller and PMIC
      https://github.com/AsahiLinux/linux/commit/ab8224429ddd
[4/4] arm64: dts: apple: t8122: Add SMC and its mailbox
      https://github.com/AsahiLinux/linux/commit/ffbcfb46cc0e

Best regards,
-- 
Sven Peter <sven@kernel.org>

