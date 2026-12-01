Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166930;
	b=kNiah44RwF6D0IIQeb0vg3JRuKR2s+fXyi4r1BLGWCRyRS9g3PTSLouTa+cenLDMtR5p
	 IDZqpsZw2rrRM2y7OtGPMJycwblbNGldjiUYVXdRrUbKwix9AAZYBiGHhl7XHKGY/nlrd
	 CXf98EeNOlvjvm8hHo4nbrAcx3pkjqtGi/Hl4wSUnazDCxQYh7+YK9lndy5JXdjH5iVGa
	 9OS+1wNb7pjQp+m9Bbaz6e10L8+GJzjHQNDaessAXEkBKoo93Swb4o2QzJrEf6JDPgsx+
	 hLXKMVAa5D8ehe2u8KgqpwoVWzzoiSdxeB9iStvQEt9dLIzarx51k7F5fcDcgcifYjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166930;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=b4qANDqHnQUbN4HxlJf+UgbacVjRCMOAJLQBlogjlqk=;
	b=gbVaZAw19U5RXqehz3WWvZnqHLIymfua+zulnG56F38PvIh3BBS78bsZuyOVUNp5Zrgm
	 E41MJ1uhAmSlvcVIappIktaxBV/+g67FPesrYNJwCXwbcB+M91iIEcYJlKk2vjD3Qlz8P
	 p/ZjgbL3jUDJB1KX+W/ZLnbSrkcSxNjDDkHdvjDa/C0037PrTiQpJJfzRKVYWQZ2F71Vm
	 z3qn0lFMdOcE7b6Ne7qbXYE3I1pRTk+eTJ+lTTehrUUWteatn5+HkwODjLu5JvdWEJ4vR
	 5FcrVK5hFu2C4jfoBovoYRuVJcjOa4IdrRHZ3Z+HYTOO68aaE4rQ4DI1xkKKA5bMgZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHl12WPn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1E8606A31A;
	Tue,  1 Dec 2026 23:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHl12WPn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5AAB1F000C1;
	Tue,  1 Dec 2026 23:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796166929;
	bh=b4qANDqHnQUbN4HxlJf+UgbacVjRCMOAJLQBlogjlqk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GHl12WPnUkco4O9hRrEMVPfNzIb573RhRAq2wI+tYZB/vteiXA0YNv0fAGnmaYxlf
	 2XeUpy+JTXBTqkz5piurcrmIIR6IbtixMMVGVKvFwNDQsurWRMRlvBrTdBFDt2ECr0
	 ESDlGQgYnKWQznrnRa5fL8c7WUPdFyz1kngvRK84aZVFQCtzS9m180Zl5X8OOJmuha
	 ciqGSHH6DrldfR9F5XBNV8yDxSCA59lx3IVxNa262QMOJ5a9wTpcjoxTg2xPCqOuSh
	 tNrE6VVm7iepBIkcipc8ESpSpBjmMpd4iUP6BMYhfC9E7pzU/qPWujFQyf1DT3IEmC
	 xdSUIFxk/RYog==
Date: Tue, 1 Dec 2026 17:15:21 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, Sven Peter <sven@kernel.org>,
	linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@kernel.org>,
	Neal Gompa <neal@gompa.dev>, Lee Jones <lee@kernel.org>,
	mfd@lists.linux.dev, Sasha Finkelstein <k@chaosmail.tech>,
	Conor Dooley <conor+dt@kernel.org>, asahi@lists.linux.dev,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Janne Grunau <j@jannau.net>, Abel Vesa <abelvesa@kernel.org>,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: mfd: apple,smc: Add t8122-smc compatible
Message-ID: <179616692071.526034.6276712327130238682.robh@kernel.org>
References: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com>
 <20261121-t8122-smc-dt-v1-2-898f3f5d6228@gmail.com>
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
In-Reply-To: <20261121-t8122-smc-dt-v1-2-898f3f5d6228@gmail.com>


On Sat, 21 Nov 2026 08:34:16 +0000, Michael Reeves wrote:
> From: Janne Grunau <j@jannau.net>
> 
> Add the apple,t8122-smc compatible for the System Management Controller
> on the Apple M3 (T8122) SoC, which is compatible with apple,t8103-smc.
> 
> Signed-off-by: Janne Grunau <j@jannau.net>
> Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
> ---
>  Documentation/devicetree/bindings/mfd/apple,smc.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

