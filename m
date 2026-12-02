Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231578;
	b=iFyyJLIOpJlP3hfnhpzBB3nH7+2XCl9Xd77sD9qadhiOYfvNUvCJTTdDUUtT2TfEATDa
	 qyxccjeTDdug9JmOlHm0TIEBa7oj4046KPw9HJg1MbqDthA2e2FaZnqP24RymdzPXiPMV
	 5jooUYQhBnxYrYsWTvYbN0SUbnweh6CxlHdXHWVKTmst7D2JpLvEwyQU7x8VJ5HR5Sk4h
	 2ayuBfV4oV2a/uAd0K/idw1syVLtSyKSNAmFjYy5j6xMQxYRvF6/H4RVWfYH1CZLyYIr+
	 oryrheBiJpQ8Jolsc7Js9pdATzNJr40nAXWvoFUFifLG9YcPmS7Q0vel/js0yuS7GFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231578;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=b4NJZaJ917QdS4djUw5QLHfI48NYbk/O3eL333oyKyQ=;
	b=4hdntkttgDgE01OFiuZXqGSQbiTfHWnipNaGiX61q2TDMBFGWsxdzeUDuTqk9+AdO8e0
	 T9omQ2yzbiN4Q6RX+B+fXBe/N9K+anFwiLSulELR9g7UbO31Nj9G6EcONd8TTcluwOGK5
	 iDjy9Bq2+KdTJM+fgZm7XeuReqCtntGUhj8jm4TRjACX581JR+p3LpZeTw5LmHcEaZncG
	 UsM9nkmWA+0hIU6ePbemoDY+PoDbOv53XzMojZVBi6c1ye1uktDa4g5vMaAQdkZyKpJ+P
	 GHkxdPejEXhgpF9fjw4sKxHb+qEkiAS3vbxvEyMr+Gqf2fN5rIzvi/tIJg7Cz//XWKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8ZR9oeQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543E0606A31A;
	Wed,  2 Dec 2026 17:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8ZR9oeQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 320171F00893;
	Wed,  2 Dec 2026 17:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796231578;
	bh=b4NJZaJ917QdS4djUw5QLHfI48NYbk/O3eL333oyKyQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=O8ZR9oeQ5EGDvoXoQ9RuCpOnN5EEAfqbqbQD1fB6GbtqJSYpncuKaTrYaVMypo1OZ
	 wvcjp5TuLHm4x3apwZexHJ2L4whZiaGEw40+UymgfFwL9kHyCj1lDpQ2HbKiW7szUZ
	 eYhYWNJd/DSYx5vaQqLXt+3DTd+YCys9FfNeDAuKhxJ2l46wFe6It1PIPFrW2GHMDZ
	 EKDZlKGR5NP30Za+TV3lQpGyh+mYvUDoGVZ1HzKZHhCuN9KH6IytVi+X+YnES9X+h4
	 PdpW2GLsMrAc6sIxFKeif0hQHVQPmmaRUvFENs79PQqy7jP+lqsJwLHJ4HMD65Q3GP
	 wdPCJwE3E7zTQ==
From: Lee Jones <lee@kernel.org>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Stephen Boyd <sboyd@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>, 
 Lee Jones <lee@kernel.org>, Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 mfd@lists.linux.dev
In-Reply-To: <20261121-t8122-smc-dt-v1-2-898f3f5d6228@gmail.com>
References: <20261121-t8122-smc-dt-v1-2-898f3f5d6228@gmail.com>
Subject: Re: (subset) [PATCH 2/4] dt-bindings: mfd: apple,smc: Add
 t8122-smc compatible
Message-Id: <179623157351.167.8704134528197013035.b4-ty@b4>
Date: Wed, 02 Dec 2026 17:12:53 +0000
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
X-Mailer: b4 0.17-dev-80538

On Sat, 21 Nov 2026 08:34:16 +0000, Michael Reeves wrote:
> Add the apple,t8122-smc compatible for the System Management Controller
> on the Apple M3 (T8122) SoC, which is compatible with apple,t8103-smc.

Applied, thanks!

[2/4] dt-bindings: mfd: apple,smc: Add t8122-smc compatible
      https://git.kernel.org/lee/mfd/c/305ccd9d991c

--
Lee Jones [李琼斯]

