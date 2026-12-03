Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332256;
	b=gHMd9TGUhE4v7aUZSAbjdLQ9ZCMasiQXHljApsug33NJ9jc6BTHh8S1m0NwfA5b1Y3AF
	 ZF3ZTZ1rgXT7sYfhfcdefMKf9v9dubAdzivH+TGu+QAH7RlpeSAjXvBJ/v0eW864MT8k5
	 E4BooJ9Rir5D8z0Kfkhr49Y8p6cktTKm4UrAWQ2Jkb6JlwPJHU9j4fs548ce8Z1+YUbXc
	 uB93Ic8Dh4RKc/Am976I0cfCZnpwe/IIijBpbgBko0yEmbc1luO/uvhlevB+gN3ANaDTI
	 wHiOALZiXS1uIQP7Mk9maIyGP5ovnGSG6WVDoibslMTq8GMXf3IAXKJm3tgu+YWjQ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9jpXXeUZk+TrU765zpd+SVRFM93Tox7Gcb0rOw/T3vU=;
	b=lEGD1JEduUslZRE5la9dfNkt3k1bAc5nd9rsreZEZpyvrS3XGxd5sAC23pwRvfckhW0s
	 L7GeutgHmrWkPDzgGeQV4eHEdYSZFaWQobvTzrJiOUdrrlVJCg94j2rhZf7zvF6GNpGQ4
	 YMHrRcWxap2bwB1DLiASWG6aeMNgUfZSsV2dre9a1YXRY6HCRH7FQnsH2eO9/eol1UnsM
	 7Ld3j0B6tFgnH5fHW5vOzdt6ZRVloMREhNKPzHBo1pVn1Btq0AFGFQ8089Ooy4Pd7sJNq
	 sufvgj9KyzPAyBLi/hPDOeM8cKi91+EQUlFtSRl9pWD7dzqk7H44EJwPvbt1e7teXzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FeFd+/Tn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C320606A698;
	Thu,  3 Dec 2026 21:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FeFd+/Tn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFD961F000CE;
	Thu,  3 Dec 2026 21:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332256;
	bh=9jpXXeUZk+TrU765zpd+SVRFM93Tox7Gcb0rOw/T3vU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FeFd+/Tnnwkh5lkRvfF3NGSNQAZn8LM+euqfOlK2BcSzUbrGRqVpGw0TOgcUS8NCT
	 iOo0DsSp0LVVh6TlBCBvJldSPH9sQ7mp5hsN4jpUI7QvHt0yicz9s+lsCMMOF9jWKe
	 kR7oNEMqEepAqB5jPS4kE+Ko6+1A9pvrV4Z8U/NNMIm+E+brs4KEKgthHvAhYlTzNQ
	 79v1zIsn4H51PJGfuQRoF+vw/sCb7ON4dLCHLWTO1NjJdpM8vkwm2xcnksE0qILNTu
	 KwTcCBylMiSlvRYNttlvcL0++eGSfvQvp0IF8G8wjGogGotF3LOi0E0xc8B3OAOPLG
	 vMX2IKGH97ytg==
From: Sven Peter <sven@kernel.org>
To: Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sven Peter <sven@kernel.org>
Cc: asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: apple: Fix property-order dt-check-style warnings for PMGR
Date: Thu,  3 Dec 2026 22:11:02 +0100
Message-ID: <179633215470.35928.828719386605329883.b4-ty@b4>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261114-pmgr-dt-fixes-v1-1-97043a460e59@kernel.org>
References: <20261114-pmgr-dt-fixes-v1-1-97043a460e59@kernel.org>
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

On Sat, 14 Nov 2026 16:26:29 +0100, Sven Peter wrote:
> Fix the following dt-check-style warnings by moving apple,always-on
> to the end:
> 
>   arch/arm64/boot/dts/apple/t600x-pmgr.dtsi:238: [property-order] property 'power-domains' out of canonical order (should sort before 'apple,always-on')

Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks!

[1/1] arm64: dts: apple: Fix property-order dt-check-style warnings for PMGR
      https://github.com/AsahiLinux/linux/commit/5893d67e7bbe

Best regards,
-- 
Sven Peter <sven@kernel.org>

