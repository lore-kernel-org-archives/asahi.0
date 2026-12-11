Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015269;
	b=YT4kmyZOcr2MZa77/6na30/fiuti+qa9YRsuV0axNa7iFONmizXu839TVrmmhzPmRxXB
	 UK3Jug/McVrvXx4UXiE2XbARsiLSs36MAuieNwACXorMIGXIl/+W7xIlWv2Ys/m6Y0Sy7
	 Y2aAxfxJEmhl60oOi46pg3yVaIpdolPZcXP+pSR3iCh6epNzDLfnRaySeR6AfoBf+OzjB
	 ruejOi/4qLiWChS1PaDEmtCsxjMxXrGV82cyVG58TyeigI7TTFTr8+zNSvkBT3BSFkKih
	 X79hfz46064+HNUkUKn8dZ3wNUWinn8qGrMLBI8AYdJNn9gPoojoNIKrGQvWg9av2sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=I+yuCviAe/8iib145Sh5E9btxbPhqLAuZ3QBXgbxVRQ=;
	b=Qom5y3h4d+MN4zGaZEHBYhkpEQSgCELY1LcPlmCMGg3860HJZPPnHN/5r7yhrgGS7640
	 S0GYpAEV1AOc6SrIcVLWRFueW+EW1dvPV27FgplYktg9vckek73fglaRloCFiWEipuh2t
	 cfxuT1fp0s52lPGHtbjVWYDt1rczhN0YuBo04sXJehHANNE/ew1BIwu3IAFg19cIFssT5
	 BE96ao+v4qOJILXsh+i78QMzCH/BvgWgG6mCu25ocO6Yu5CaKDq8Pkqe+DbBEDxR8Xhjd
	 z1fb4eegusvp695a56yXgZ4CjlausKliaRIF3ROy3RA+HU6PS15JVRBWtCnZB3h2e2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlMko5XB;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2509A606A31A
	for <asahi@lists.linux.dev>; Fri, 11 Dec 2026 18:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2509A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlMko5XB
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so859009a91.1
        for <asahi@lists.linux.dev>; Fri, 11 Dec 2026 10:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015268; x=1797620068; darn=lists.linux.dev;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I+yuCviAe/8iib145Sh5E9btxbPhqLAuZ3QBXgbxVRQ=;
        b=JlMko5XBF1+IDuwh/8qo7Q23DyMnJAdK64Ml99C6RHDKFYKG3MTBLprNs5C2Yh2aVN
         ZdGLWfgy4ocZCQB14ziPg8dSWgT5ABGCxOULkAXCMdfVBoBEkc7tEjIyofNZlGvkIWqL
         FpB/+1w1OjbSCQnea0/e35+72+Fa7E7Zzh+7SF7bunyDKL7RIhO/v7VhgaaBuzcTh82d
         bLGTfEasi9MWwmQy0EbWqVJRYrXCVPk1EgQjfQekzGy4BlgnW27jE3mhyqY9EqZpZh4u
         AEUDG7ijNatMLcj6jC4JfhJRxeEzleEV2olr1FNw2d/VCyZDCqgEtS9viIVfx4ghYzrO
         sGMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015268; x=1797620068;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I+yuCviAe/8iib145Sh5E9btxbPhqLAuZ3QBXgbxVRQ=;
        b=eZ1DmrtWvUVsBkm4RL7Jo0pHrTnjGxJOzVTTr4aLbuqonNfEs+IKFBBi+FObacXCJr
         DCS/CYrcCrJ1l9UaC6pjS/MHAQe7WEYfh2vhX9tTJfigG6lmp184bW9vtLwogzodJMvT
         cKRw/3cGUWuxO0MArmWSt2oIiGuKk8JVufkPrWZ7hsuZw4+aPUQNuvM4d3U5inhrB2+I
         ZlsFTWQASZzgoWesQI35LCG6k2Rp+R/OUVQNbY8VKqaYcJ4nB1d8PnFYVsMVweogSBri
         y3MS2WHAFgWKGQZBHoSVFevVtzgUwSW9DLTEo07PaNWyR8eYc+9l7/sEh4D8d+eNjR4N
         jDdg==
X-Forwarded-Encrypted: i=1; AL+hErEVcy3lBxx/Yi44KnrMxoF7xf5nWLOA/zAGNaB9/rkr2jl7rwcUxBLzYiNg0N5qaCpShk+TMg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEq8sK+P7LpsS9ojVtKOvr48iaCncLU52ImHGak1yy5Vp72uDxg
	Nz499Ez4w06OsjD5yvGU/ZV5YNoWpvG3yxAluBG4eGaRKzbGSRNE0VM=
X-Gm-Gg: AZFdTZe3E74yQgCUnx2Fin9rhueNklUeBlvh45jnSAg71tCTWeIxBlyjZrp987XEhBB
	NucXThHsCeYJLjI93x1NITNs5w6bJKJxW/iMVWmDs6vSsP8S2RIhrx/S8FXX/YUsgilqSZVzs8V
	d60uNGVHNQUP2xE9yJYgVovBQPS3gRnXBZ96xM2g7pVz/WDRDsbxGfjiRCykRWzwIHn8gCyHSy4
	eAFWo7AygD+c7YhIHznpJhzN9zIt5p0yzgDgw56wQF2J0Fm4e1BETO2Fzq/yECiRFO0tH3muqUv
	iIKhvU6CZjBneh6g5R3SV4kh/q62vedqbfvcmJN/go54gZMN00CFlQ1K463jEDjxl4j+9YE3u7d
	chKrA//e60SNLkNXKebDV4+sWjWUcnlkyj7v66zNdidUcsMPwV1xSNrL3CwB71JveZ+qCvJa24s
	ATs/zepkMrzpWHt95iw2FHeheBp6RgsJoVUo9MeWungyfOoQuTkOll22+KkpL9Vh/TtC4K17Qai
	yAXrMBOn2CHREBoinHogRoNWjy8EN/TqE6qJwoxdJa6shNBxeXq2QbGUi/DzRhFnBmp5QzVQlah
	U2/I3vYbTpeoGfcHOQEhXKlDRbd/zkVvY+YklFTZQ+lVC9HLklRHanpESHXwSN9MnoXzncGkP0+
	CR5oqjjUMRHXDL+cLbMs5w/TvlQ==
X-Received: by 2002:a17:90b:2887:b0:3b4:889:883a with SMTP id 98e67ed59e1d1-3b8ba831287mr2823806a91.66.1797015268359;
        Fri, 11 Dec 2026 10:54:28 -0800 (PST)
Received: from localhost ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee53affbsm2429002b3a.7.2026.12.11.10.54.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:54:27 -0800 (PST)
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 15:54:22 -0300
Message-Id: <DNI4QV0FUTYZ.LUS9X5WHCQF2@gmail.com>
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: "Miguel Ojeda" <ojeda@kernel.org>, "Alexandre Courbot"
 <acourbot@nvidia.com>, "Alice Ryhl" <aliceryhl@google.com>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Benno Lossin" <lossin@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Boqun Feng"
 <boqun@kernel.org>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Tamir Duberstein" <tamird@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 <k@chaosmail.tech>, <asahi@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
Subject: Re: [RFC PATCH 0/2] add platform device registration abstractions
From: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>
X-Mailer: aerc 0.20.0
References: <cover.1796745115.git.nico.antinori.7@gmail.com>
 <DNFJX9J4AOCD.822C29P5VZYQ@kernel.org>
In-Reply-To: <DNFJX9J4AOCD.822C29P5VZYQ@kernel.org>

On Tue Dec 8, 2026 at 3:10 PM -03, Danilo Krummrich wrote:
> On Tue Dec 8, 2026 at 5:09 PM CET, Nicol=C3=A1s Antinori wrote:
>> This patch series implements a safe abstraction for platform device
>> registration (with `platform_device_register_full()`), following the
>> `Registration` pattern used elsewhere where dropping the guard
>> unregisters the device.
>>
>> This would be used by the Asahi Linux AOP (at the moment downstream)
>> driver [1] to register subdevices. The series consists of two patches:
>
> Is there an RFC of this driver? What does it do? Why does it need to regi=
ster
> platform devices? Can't this use auxiliary or mfd?

I thought it was ok to send this with no users in-tree yet because, as
Sasha said in another responese [1], this series is a step on the path
to getting AOP into an upstreamable shape. Would a new submission of
this need a RFC of AOP in the series (since it would be the first user)?=20

>>   - This would allow expanding the implementation to use `Devres`
>
> Please use the Rust lifetime model the kernel has switch to. Please have =
a look
> at auxiliary::Registration for example.

I saw the auxiliary implementation but avoided it because I thought it
was more complex than needed for this case (I have to wrap my head
around it, I don't fully understand it yet, and since there are other
implementations I thought it was ok to go this way) and requires
modifying the C part (adding `registration_data_rust` in
`platform_device`), something I try to avoid if possible.

The registration data would be great to have a safe accessor to
`EPICService` object in the children.

Thank you for guiding me in the right direction, I'll try to rework this
around the new lifetime model for the next revision.

Apologies if this submission was incomplete.

Regards,
Nicol=C3=A1s=20

[1] https://lore.kernel.org/all/4FB8EE79-0D4E-4760-9F8C-FEB6C7C869D7@chaosm=
ail.tech/
