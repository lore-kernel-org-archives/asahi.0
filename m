Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665716;
	b=fLE7HEyPOO1sij/JgojY7AaaUvkS+gOlFd8KIo4ETfegW+CbTXu4qgonNOR6sQxiKg6T
	 OEwsUo5pRUhR9G06ThCIy4lmmuqver9Gu+gWr82/dKWnXr/RuCpji4VuwNazs6ug+594V
	 R1qWJ6xoUwNjIxEY4OtYh6lSmAUbDQGFeOo0daQqVGmzb+wveZBAjdfBi7f7cyIg6mVt0
	 rMvmAgQFhgOJ62Qohmrq0SL35+FZCCKxldPU3+NlR3eOWFAM13uJUgbEYLIq0TIXtuagl
	 AJFv4nhvqcPZ/+e1YjQpjvZKT9FKGR+84+NDiCJjjY5+KaXNxdC7arlkkH5s1hXC1QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665716;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9/7+n2rDHkLXIQNas5fx0jIeBN+qiUtU5DO0falv8CU=;
	b=LbjvV9V/55fli/3FXShSDMpbCaGZ6ftR1PtfKGUZn1fbsiyI5wyJI19sDXhtFlZq/pVz
	 rvalV0AMdZKffwFykY+E5gHPy2f0Hgm/9kKVhRojg388F+mZZUC2N89ZpDRo/NIg8y7fo
	 53gOrzdibuD+cv+ksQoM1gzIyRfwS9suikevPihkNsqN/l9dXuXSTOxba5cgBhz5qM8zx
	 4dFkMm11iG3s3BGnVNcpyvrPok+/bh7k0z1Gog5SlxSXfLCv3g3tje2iosHS83gqypNbS
	 OEZiUTJ4CGqqQHwWBNLI8fa8+kkdmIPpLQuU/1DlWvVcPKE5Icv+In1411WNXbIHLQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJ7SJaD5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01B3606A32D
	for <asahi@lists.linux.dev>; Mon,  7 Dec 2026 17:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJ7SJaD5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DE151F00A07
	for <asahi@lists.linux.dev>; Mon,  7 Dec 2026 17:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665716;
	bh=9/7+n2rDHkLXIQNas5fx0jIeBN+qiUtU5DO0falv8CU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OJ7SJaD5EC3myAfl2INCxe1+6X/FO4h0UzKcdvqmtWwsFbRvV+Fljo8/7wx/SHNIF
	 yWjmJOa3d47a/45bkndIwNIw61M6k1tFL8eiyln+8HfDgTaiB0VVA4sSMgvF+6YF69
	 mc8uDFbZXyLuEaLLxqDTOHM5SHVrdqc87oKpzdbjceZ/uOTX/07RtcCphYYDLfCkbZ
	 jbAZWo676ynKE5f+UxuTD0LLFcKmCLpmN6dthZL4seoQbNcqas2jZ+GwBEyHDBH16l
	 5vshsw80oMTTOkB7V94tFmT0tA6SoET2s0K2Wj/isnFHNw1GywmCm7gfVQwzZ2DyYb
	 B0bdJaFzpKpuw==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso4340474a12.3
        for <asahi@lists.linux.dev>; Mon, 07 Dec 2026 09:48:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEFNjQ5OKQOX+/TnKUHn5lG2u3thNtqzM8Jrzb76XHqG5iVW5aXZEka8T//G579S42cuJ3gKA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFQgpG28b+5LdWqjFOIY8J0AphpnbADGER4svfAG7TDN9AmZzPR
	Xyq8R/31y1z2LQW8QVm1Eo5RMUPovECGslIyXzr+dz9x/H8LlvyhCmeBLJFFpmhE/HSh11d3h2W
	2eUJyVjkYkC9+6mzJKnySEiS4LX0BMg==
X-Received: by 2002:a05:6402:4593:b0:6ba:a79a:348 with SMTP id
 4fb4d7f45d1cf-6bcc213f1bemr5938573a12.28.1796665715288; Mon, 07 Dec 2026
 09:48:35 -0800 (PST)
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com> <179633215469.35928.14067100508861678749.b4-ty@b4>
In-Reply-To: <179633215469.35928.14067100508861678749.b4-ty@b4>
From: Rob Herring <robh@kernel.org>
Date: Mon, 7 Dec 2026 11:48:24 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+P0bvckEWCTXbKmPw4gokOJQHm_OG0wiLzTGS_ChC8vA@mail.gmail.com>
X-Gm-Features: Aa3M54pWV1tiC2UEo3wc_JtxQ6Wzc6xlWk95bpQUXP5FET0abpI3DNzOM1eQz0E
Message-ID: <CAL_Jsq+P0bvckEWCTXbKmPw4gokOJQHm_OG0wiLzTGS_ChC8vA@mail.gmail.com>
Subject: Re: (subset) [PATCH 0/4] arm64: dts: apple: t8122: Add SMC and NUB
 SPMI device tree nodes
To: Sven Peter <sven@kernel.org>
Cc: Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>, Lee Jones <lee@kernel.org>, 
	Michael Reeves <michael.reeves077@gmail.com>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:10=E2=80=AFPM Sven Peter <sven@kernel.org> wrote:
>
> On Sat, 21 Nov 2026 08:34:14 +0000, Michael Reeves wrote:
> > This series adds the System Management Controller and its NUB SPMI
> > bindings and device tree nodes for the Apple M3 (T8122) SoC.
> >
> > The SMC node includes its ASC mailbox, GPIO, hwmon, reboot, and RTC
> > child nodes.
> >
> > It is based off apple-soc/dt-7.5.
> >
> > [...]
>
> Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks=
!
>
> [3/4] arm64: dts: apple: t8122: Add NUB SPMI controller and PMIC
>       https://github.com/AsahiLinux/linux/commit/ab8224429ddd
> [4/4] arm64: dts: apple: t8122: Add SMC and its mailbox
>       https://github.com/AsahiLinux/linux/commit/ffbcfb46cc0e

Are you going to pick up the SPMI binding change too? Now getting
warnings in next.

Rob
