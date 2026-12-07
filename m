Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677682;
	b=yj4/Fd1w5Bp5f2Uw6Q83HNsCU83ItdJf9fMMYQJbduleINScpp4EyJurqnfX3p4D4Caw
	 XzXBiuRph3SilcZyxsc4jvNw7pf2dmUTpy+B0HvwIE+cxIxCb5zJ1GQA/lHlLCxranhg4
	 UgMxN8AaJNG1lUxk/1nB6jGnQXs/rShzE4SHPSXkGo9/5ROkczKjNSd5kwHAdizAqpSur
	 Sv2cwM54MdmIDZo+icKVBUK7c+QZUHmUIXJ9W0/6QeWTsp9X31L4UFrOj6FjTf0+K3Gts
	 FMrVdnba8awmURYig8QIhjZaYYIY0nF5Ies7/9J1tbuvSCJB9dommTDQ17MWNQ/5JeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677682;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ufqAAEt9E8Y2lVN4XyD2JHsOG6xx9HGG8vp0dy/VKI8=;
	b=ErNQyrWTIPoer3KN2dFOdqqYGqi9afonAFaDgyV8waBTFQKEV4pS3+4D27mjaKrxK8zb
	 8SJy8ZVXPDZZgmS9JoNedbURuuALbm6VLy5IpSjuXjGcnAW9MRO/+msEOJCFtn/U+oZGZ
	 VhMcNaTDbyx5xULzRdu/PngHqNH5teQaeaY/43X8NR0XzlGcnYbVh8L6eKvVUTyx0x+yw
	 UCjhow7ZeriVX7f8P645tyc4oSX3kQ9ZRxjHb5qG3zWW6FCu40Fecf1AQddpfKBmVZrhl
	 oIUvtXZxz7RprJy5wrZAFAEYM2UTuBxUR17I9AfaNbSmeeQa9VyZ8sp1PHSkAX/F4FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kkhIEy/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FF0606A31C;
	Mon,  7 Dec 2026 21:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkhIEy/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C10BC1F00936;
	Mon,  7 Dec 2026 21:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677681;
	bh=ufqAAEt9E8Y2lVN4XyD2JHsOG6xx9HGG8vp0dy/VKI8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kkhIEy/O7b6oI8PfQOH2jKHUxm0RbHyoLxJZLGdLLO+F4uTqzoTCsiLXYYxYFeI2E
	 16dtrfTmmVB14cifdKfGfClaYTAuocZUf7/bUeAchSa9/qCUqyQO11Fyh8ceg4Ifrz
	 IqQajqiMi9GjvpK4ItUYxhl1M2+IBmaGOB/Sy7Q2IMtw+nZS5/MMNv9GvwKyYwVw2L
	 ELvLESqWOM8+kOpsmHUYIeL5JSUXMbklWFt7b0qbgi6Tdvr6EpWmJ1Wtd2ZBYkbAM+
	 0b2S2OfueVgzUh/UcVhJWoijC3tGZLOEKd9C5Sp5Q0VKDlBB9T0bhOScqmvOGKb4at
	 4fVhyeFrWSRng==
Message-ID: <1c80a3e7-d0c5-4c82-9c53-54974cee417e@kernel.org>
Date: Mon, 7 Dec 2026 22:07:56 +0100
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: (subset) [PATCH 0/4] arm64: dts: apple: t8122: Add SMC and NUB
 SPMI device tree nodes
To: Rob Herring <robh@kernel.org>
Cc: Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
 Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>,
 Lee Jones <lee@kernel.org>, Michael Reeves <michael.reeves077@gmail.com>,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev
References: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com>
 <179633215469.35928.14067100508861678749.b4-ty@b4>
 <CAL_Jsq+P0bvckEWCTXbKmPw4gokOJQHm_OG0wiLzTGS_ChC8vA@mail.gmail.com>
Content-Language: en-US
From: Sven Peter <sven@kernel.org>
In-Reply-To: <CAL_Jsq+P0bvckEWCTXbKmPw4gokOJQHm_OG0wiLzTGS_ChC8vA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/7/26 18:48, Rob Herring wrote:
> On Thu, Dec 3, 2026 at 3:10 PM Sven Peter <sven@kernel.org> wrote:
>> On Sat, 21 Nov 2026 08:34:14 +0000, Michael Reeves wrote:
>>> This series adds the System Management Controller and its NUB SPMI
>>> bindings and device tree nodes for the Apple M3 (T8122) SoC.
>>>
>>> The SMC node includes its ASC mailbox, GPIO, hwmon, reboot, and RTC
>>> child nodes.
>>>
>>> It is based off apple-soc/dt-7.5.
>>>
>>> [...]
>> Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks!
>>
>> [3/4] arm64: dts: apple: t8122: Add NUB SPMI controller and PMIC
>>        https://github.com/AsahiLinux/linux/commit/ab8224429ddd
>> [4/4] arm64: dts: apple: t8122: Add SMC and its mailbox
>>        https://github.com/AsahiLinux/linux/commit/ffbcfb46cc0e
> Are you going to pick up the SPMI binding change too? Now getting
> warnings in next.
>
> Rob

Sorry about that, I thought it was already picked up. Should be in next 
now as well.

Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks!

[1/4] dt-bindings: spmi: apple,spmi: Add t8122-spmi compatible
      https://github.com/AsahiLinux/linux/commit/ec881cf8b4bb



Sven


