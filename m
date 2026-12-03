Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332285;
	b=pCDouKiRip1sG+3y7JfVLmlwj/7/0slvruTQKjqtdX+3WnGAqIddqiHogr6li3Z83pgh
	 CsQPRqbkF3aO5cphnFj0r5FSgWd6uOPH5z9ktF5Tuhcl69C9W64I+8XBzxbeC1elBxRjy
	 PqOOs/2/W3SvjEfjLDaPk6ZSfj5l7Wk01agqTjv6FcGvYg40m8o/hjOqFm+6HqtCutfgB
	 BkhbW7bvP+eS7nOC1zeKwNlLZML/g3XKgS2is720IB3whx9gUCdo5CoARx/Z0dPVgcz8A
	 MZUzma70gPzG79X+HcPwy+hAX2saXAUxrSD/gCy0W2vaKIg2UORZTtr3/DNsBkOhMjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332285;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9XPBRembQsJJSAOPeFsKoq57wGrafKDWwrIEOWGc3jQ=;
	b=4n8UbxP2/1HW3ufRFfco0GBj8c0NSZUQNt6IbIK0cNSpTr80W7czIFISGQOMquYKAgr0
	 to+IZcvBu20418rvcgltR3gVwor4nHIeH9C1sOoX59fQPRMjp/1yTxoRngp02csQmBeEz
	 K5+HUDZImb/v0qcI45+p+wJ3GQR6ZbcrWgqN+Qw6MT1DsicHokb7GyHoGI6HMaNS0f8/O
	 PQyJTRnj6lUHXzOpFHVFcIya5yQj4xFPe8NJWGEoMvYSAa2pZIxtc5zkEhThjH3VgcWBY
	 +/IjiLsC24NvB1DJnhwH9oykc7l4POirS303viQNUcLLPUR7jntp8gPZGkuXmxxtuZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Et7ZKqYt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B39606A688;
	Thu,  3 Dec 2026 21:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Et7ZKqYt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E3391F000C2;
	Thu,  3 Dec 2026 21:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332284;
	bh=9XPBRembQsJJSAOPeFsKoq57wGrafKDWwrIEOWGc3jQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Et7ZKqYt1jLJjMV09ip86pqW9iCT791w04n9bctPF+Lox7zyI2JCMwu0UO0U17xW8
	 HS/dvybfNfg+tet7Ttnk164OsA65HszMgyI1hNMN2AOKBmKIL7PfaGYJdakArNWn0z
	 wNprFzN0NCBr9hgzyLIMSYb72fTyudFEvdbG+/LuYNFDAw0mb7bR2s6bcJoqgzp3f2
	 pj9Na7DQ7ieNuUSQ0G7PzpoOJD3O9N8yisf0QR5UVsCVEGj3/6J/Dp2Vaa1qZhkISi
	 /M/Gq0aeH0t57nzUUs7BDOEjCBnYX0ooNUSER0ylZa/Ep7Tank+9XEz45jhCs3b5vZ
	 ZoG10aeFuDvGA==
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
Subject: Re: [PATCH] arm64: dts: apple: Lowercase hwmon node names
Date: Thu,  3 Dec 2026 22:11:27 +0100
Message-ID: <179633215471.35928.11169345970156527507.b4-ty@b4>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261114-b4-hwmon-nodes-v1-1-7d0a9674e3ae@kernel.org>
References: <20261114-b4-hwmon-nodes-v1-1-7d0a9674e3ae@kernel.org>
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

On Sat, 14 Nov 2026 14:03:35 +0100, Sven Peter wrote:
> Fix the following dt-check-style strict warnings by using lower-case for
> hwmon node names:
> 
>   arch/arm64/boot/dts/apple/hwmon-common.dtsi:9: [node-name] node name "power-PSTR" is using discouraged style

Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks!

[1/1] arm64: dts: apple: Lowercase hwmon node names
      https://github.com/AsahiLinux/linux/commit/0d7d86bc125a

Best regards,
-- 
Sven Peter <sven@kernel.org>

