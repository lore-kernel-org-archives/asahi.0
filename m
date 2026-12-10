Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913153;
	b=x+xsSILWkvWYBXZhx5P4jsB72zT5qKvVN96UFrP9rxqx9Jm6I452Y/hOb6VzqZOG07u0
	 mPBdoC6G5gYZj1novtpORX0hauYFVAkj4ZLpUYshpgvQXNJKWbfqYNX4D3aofzqQNs+eg
	 G9aPBW9yOW1N/y8LcJZz8ecvWPK3p5/59XvF0adsC5dceHUR3Qkcz6jI5qVo8c4HIn03k
	 oHEPQp4l/4xSClNyG4kUeAGJh4upEA/6YXWOFOmb5WTYk4TSi55VybvQ9RY6i8ist1PkE
	 tw+47bYQ9nkfQHL9Q+5A/wQ1TmtefaEqeE1QiZKEkJ4NWGQog0yk/5KwSSR8NZb+GtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913153;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ijiV58pLm8g3lNLynPVQ0XOAObz5bGtbk8LAl+kV1VA=;
	b=L56zM7rLWiIIuOgQ5OXb+i2ppaAiJYVlEYN+hL+XgGh5HoV/5ktD36s7fCWxwEmKsh3f
	 x4h+PJadw3pEy5DRugRUdM9s2vIIkAUGiUhD/X4TqQv19zWwz1mEZN9nV8ho6EynHeNnh
	 zcH5/qqZQ8ZrU7+oWmoTaeyCr7QBfGRyKOb4aeGU6pzRzBft59pvBCGLNiNliu7WB66pc
	 imeQgd2GyhG35kJes7LMGk/5RKQXXV1Egwc4poECtrD65sY0tdpWa/cSN8whJlO3ZRmj7
	 l7huS+Se/uztwIMRrY6f4eyPiimI5EhEsDszE+WkFMU9PUIDFEL3/odIH8H6sYjloxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgzRZ9mF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D6D606A329
	for <asahi@lists.linux.dev>; Thu, 10 Dec 2026 14:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgzRZ9mF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 012261F00A06
	for <asahi@lists.linux.dev>; Thu, 10 Dec 2026 14:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913153;
	bh=ijiV58pLm8g3lNLynPVQ0XOAObz5bGtbk8LAl+kV1VA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OgzRZ9mF12dRwXeTsc5hFWdXyqoCmPwPsJdBFHTgb8gNpghOSDxZBU5EZDJ5BEPqS
	 vxxXB80o4KX4VaARWhp/zSC9+06luZoHA/jq/7dUF+QUVAu4tlbNcXuNkzgJ+kx0AY
	 RFllxVZ0XKySs0q5f3oRGMdYm2zPJaNFIMbtx8s8K6URlIDolyGsmyVDy3djaGjXyF
	 X0krzA97wgZsmLhKDOCG1fLehNqszWnExZO0YGCNAL1Y0AK051S5uHsCRJu7xsfiXy
	 1jIHjffHfwGyox32WWkKLO1LagPokGyuw6gYArXnhr5gcQl0O0NQ144Wa7L3rHJZlM
	 Om22FqKbtLxhA==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so20324131fa.0
        for <asahi@lists.linux.dev>; Thu, 10 Dec 2026 06:32:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGrjuLEXY+AKb3v0KItBPC6xDkoca9wYSQD+MtYaRlnkAeX0uQGix4sbtHqcPiIMRLW+AyGNA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE5N7fze8fB/69LX36JLe7coyI1yrVyxY/z5eC1596x9E0Abotm
	e0vYHB2RLjomDkhfRCTroZ037ZhscaVsguTpKhu/86EPiW3SaKL0QdTOqIO7SvcNS3Q9oi0njZO
	apXox0ACPTJv4COlnSU7tpUkfzLgsm7E=
X-Received: by 2002:ac2:4e13:0:b0:5c3:6bf3:3a73 with SMTP id
 2adb3069b0e04-5c3b4c805femr1387858e87.55.1796913151810; Thu, 10 Dec 2026
 06:32:31 -0800 (PST)
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206172052.3906812-1-irogers@google.com>
In-Reply-To: <20261206172052.3906812-1-irogers@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:32:17 +0100
X-Gmail-Original-Message-ID: <CAD++jLn9gwz5yfj64LGgiRwVJYsw3AtSEGGN=PtOK2azqSXXmA@mail.gmail.com>
X-Gm-Features: Aa3M54ojDJHZJKJocyqnPa3pPKBj-INsZPEJwEdZ7bnItG247xM3O1SUI6ZXGQI
Message-ID: <CAD++jLn9gwz5yfj64LGgiRwVJYsw3AtSEGGN=PtOK2azqSXXmA@mail.gmail.com>
Subject: Re: [PATCH 0/3] pinctrl: Set missing .owner = THIS_MODULE in modular pinctrl_desc
To: Ian Rogers <irogers@google.com>
Cc: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 6:20=E2=80=AFPM Ian Rogers <irogers@google.com> wrot=
e:

> Ian Rogers (3):
>   pinctrl: apple: Set pinctrl_desc.owner =3D THIS_MODULE
>   pinctrl: max77620: Set .owner =3D THIS_MODULE in max77620_pinctrl_desc
>   pinctrl: bcm4908: Set .owner =3D THIS_MODULE in bcm4908_pinctrl_desc

I applied all three patches.

> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> prerequisite-patch-id: 966f215f53d656dcba12a732318ffa81f727cb40
> prerequisite-patch-id: 4ee682f4a68b627e44d1974ad553f2575020cb9d
> prerequisite-patch-id: 26f9350dcd783c8ffcac88f7e3e2f1d028a199a5
> prerequisite-patch-id: 982ad0108955f86a3cdc1e2cfe8e15dd9574f8b1
> prerequisite-patch-id: 78896b3cca0ee57ee1f3b5e933db6f5418ab9733
> prerequisite-patch-id: b9293b0b5bca13bafa0bf5eda354a710215d8ebf
> prerequisite-patch-id: dad780e4bdec405329435dd8fbadf4b4b7ba5891

I'm not a computer so I don't know what to do with this. Let's see if
it survives in linux-next.

Yours,
Linus Walleij
