Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746570;
	b=hExhTQ5cPKp5OjY80aYpphl4lUhHI4Gh1XGCTQyf36icK/4zRx+fioXSzdGcB7HQ4LX+
	 KB2L9Nb960cUeNhUbcddY2sMqtfgWRgo3+A1xrFU+er4179FNNvJcO0Ej9u1vavgF8zyq
	 ct2qG7ukQyqn07xDJdb5V98WJQMa/1aHenOmqEFkH3fJ7VnrNlxp7uOfpcKcSsKVXZjLz
	 2VXGnTxUmYExiDjg2cv2ssL5er/Y+D8oZE+P2ZEYxIs0+NvR3G1dxnOW3CVvFnxOB/L/A
	 MWsGbQlVa39Mbbm1JJI/biZO6f+Y1MEZixpMzBLlCn6lUqHsT4lCnf35ZEpgycqoe3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
	b=B4+PRvm3fo90yJRBd8cbtJ3RNxkg87ueCLdtLI9IU4cGtvwWROUcBcw2bW/8jNwa8Xqx
	 srg7lLpkjCRUPjrhUiF5QD0L+rsOguMaiVEA+zDEJ90z4Bq9gHw3SsTjjjnFVhkNFqHe3
	 A24aiAZlDDUYZLmN7YyWJhKpaY/wV8aniJwEIWiNSAhHqxGRftDdpJssJini46gP0gINg
	 K0h4Di58740OZmNTKUrZGsocAEpfosd6qVdk456T6dBuT+Dha1YW0B9p26MW0WP1YVwb/
	 8d2usamS3EbkqX/ctROXusj2B9s2bIGixQIpUbOoj7inzUGeuLJ+L3T8xO2Ct4WcePg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsONcGXc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21806606A335
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 16:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21806606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsONcGXc
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4d07494b0so11221127b3.0
        for <asahi@lists.linux.dev>; Tue, 08 Dec 2026 08:16:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746569; cv=none;
        d=google.com; s=arc-20260327;
        b=ELtkwFOX2qC378fiAZ162oz9QY/0tyb3xpkrjPtF2Rd1OzmMuBSoqxlX1KVP1DyYXh
         YJwDgxyJiiGLIeBMdEBFTkbBCTXj/42RL0LbVt/6DRex9qPRR3gXtM2S4b+2gOZGq4LI
         fHEWJYTOHV9BD8n2p8neRMl8CZu98PcGD7ZZftWvR8VgKtv6M9otK0i3ij4nfsp5XYE8
         PJkN/gFX27VMak/DSpmUrn1aJ+l020yYQ9zjyuHnE0SiiOeeBTohvOBd5mJKVigWCFsD
         vacGLSg3/p8jd9iObw7Qyfu72HlyB4sdROA9ShoKGiCNV/O02Jxwwa2fK91el3Usrpz9
         VdgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
        fh=yEzBPgUZpjdJlC1YSEv2dWnAsIundZ4VI5GfS8RaAmE=;
        b=IvG8ionLbMVw9+6Whd4eguPFxURgU4vaJ7Wil+b3+RdReCB/ARNUX0hXUYoGMJPYOU
         3zs/lZWGhP+5hC/P9CiQFDXvhjB7hWrSKEM8dTyPFRdiGc0ej68S0tSjLLi07cq7+yYw
         iSmU8FRw9MXvxPpoFKwD+5Qp7acfadQmFfMRVdPcAn7ufK0/WQ1VWmOGo6+AmPRCxsOi
         G7kW+GsV+gtgfdUhhc3ZPnK3+OcMS7AsX/jDtmOuCBZSIHTq8aWVcWOpGPjJ8rj9cw3e
         aN+xwmRFc/DFEf2HsIJY7NmFkKdMf6VVmWmfwvXE6MBwXTB2n/WRbVAdGLELuLRLthPe
         w5JQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746569; x=1797351369; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
        b=BsONcGXcmHveZW+7lnH3h79OrNqW43uZ4rdCzjs8XqpzlTOHhgFvLkdwq4s/lwGdaG
         0d8viLCJuWIv8SIOliARHUMQwdA7m3PeBgAOIXnhEDKbfvgdYdYJDEqZmat7E+EQcF7o
         VV+iEWdFP1n/ZOwYeXDyKnPTo1WNsEd6fLfyP6axMasNP1WwrNRHlOfzKApv5RHkJ9CL
         BR839mzuZscnJO0Yz42TW8q7iOD1ihcECdvKoESVpuh+hJcJPzasuQSgrXqqcL1c0D25
         LqA70ubzcgkIKkKAcZTbrM58wOvGNk6sZOdiplS1fgOiI5UhWyohZildze7fniWSqRhR
         QwtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746569; x=1797351369;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
        b=Avo7QbzhNwxI/dY5eRF8UVHd83bL65047kwEgR6ED2XwhWbNDnVDMXsCX0reFzgiWD
         jcHc2VAz4a2fWLXKXU8WV0x4f7QTL4Kb4Qwpmdcgsyxns0XQ7FGat9a74pyouKg0O3qO
         GKTDEqfug+p6SBHhbys06MGlylcIXj0lxnbRlMpjVgmFQhFvWYmifs2S6WRFCKA12jOK
         y5bol3L2KAlHFNWtWk2oUpfak9/tS43x7vtJfLwsxxlnKnVrFYIoS9dh+cYLqDhCo9ye
         r0K6ey42CL7VnXaXZz97WvbkNYsJumaXE5GNAP9pRLRPgLfBNCcGIHnxixYijnUBMtR5
         Yynw==
X-Forwarded-Encrypted: i=1; AL+hErHeMvTQTfGXyzfYPJkpRSfTiq1aVM38UOrNzl5zip0b5J5dmdmaXc/95Cw0hbSxvfQ7UmX4VQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGY5k83N7loAwABS5Oon2j+NQboAquyHBoPA9o6dcbg7mdPxDCg
	hA8AefFLEYzTHrEDoTj+tLxX6J6IBE6gP4K3FQU/DGtljnY6beplhPthj+2x04nmJPwir2U6HmV
	g8wanlJETpGN04oYvMECanY/i06LNdnptJRJhaqw=
X-Gm-Gg: AZFdTZfHMnthrkdjJJKIi+HcKSkWR3lLThKud/VjWZdfFdPMfwqtEQb4cOsGthhBuXn
	cFgWo4M3MYnCye9VKiztl9DNNNLOMIbxib/wsxT5FuXqZBJalOBfVkZqmwIy/3eT+hU+TrPlSbB
	IFfYqzbRHQKIj4ZOYbOqdeYxGfK4hNskJaj4IR/+fGWNli7FL7IJmoET7o/Aj/Dwcg5N2NjppHO
	hBnC8HjYap7W4YDxebDsqf7/vE1mpA8D/vC/1cbdPHJECiSisBhIPlRbMgBT1XxUoKdr0tXmEMb
	15Ikyyjqpgld00rMIto2C28TuLeUaZiHR0suAql7JZa5o2XKl5WFkjTRpQ8XByHfk/DlHRywl8a
	K52oATwZfziuRmtowE2VIHITWp47H3r/7/zeypjORJLq50b5xKgYulQGMMyyEd08W3cnBnsLZ3M
	YpbTBFg0XW2QRboss2n7Jm+3PsVaJZ6frHHKJayFgTFFCbWOcd3MdClI1T
X-Received: by 2002:a05:690c:6606:b0:8b3:b01:74c3 with SMTP id
 00721157ae682-8b724e85348mr15554027b3.23.1796746569001; Tue, 08 Dec 2026
 08:16:09 -0800 (PST)
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208114537.148960-1-dev@deq.rocks>
In-Reply-To: <20261208114537.148960-1-dev@deq.rocks>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 11:15:56 -0500
X-Gm-Features: Aa3M54qVgaP7F-kRKH7mq2703WFfacQm9_zct4LgRrkOeq_3XxhwKG8s3oPv0KY
Message-ID: <CABBYNZKeaFbpbnMER7DhwRLEk3sAJ-7bME86JHPhtuZrEh19eQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
To: Andre Eikmeyer <dev@deq.rocks>
Cc: sven@kernel.org, marcel@holtmann.org, j@jannau.net, neal@gompa.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Raymond Berger <ray.berger@archive.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andre,

On Tue, Dec 8, 2026 at 6:45=E2=80=AFAM Andre Eikmeyer <dev@deq.rocks> wrote=
:
>
> After ACPI S3 the Bluetooth function of the BCM4377 comes back without
> its firmware. Patch 2 probes it again after such a resume.
>
> When the previous controller is still being released, the re-probe
> registers the new one under another index, which runs into the probe
> return check fixed in patch 1. Patch 1 is a fix on its own and goes
> first.
>
> Because of a hardware erratum the driver keeps ASPM disabled on the
> whole link to the Wi-Fi and Bluetooth chip for as long as it is bound,
> which holds the CPU package at PC3. Patch 3 disables ASPM only while
> the firmware boots and restores it once the firmware runs, also after
> the re-probe from patch 2.
>
> The Wi-Fi function of the same chip needs the same after S3 and goes to
> linux-wireless in "wifi: brcmfmac: pcie: S3 suspend and resume on the
> T2 Mac chips".
>
> Tested on MacBookAir9,1 and MacBookPro15,4.
>
> Changes in v4:
> - Rebase on bluetooth-next
> - Patch 3: restore ASPM when the probe fails before the firmware runs,
>   keep Sven's Acked-by, the change only touches the error path
> - Patch 3: the commit message says only that the package no longer
>   stops at PC3
> - Add Raymond's Tested-by
>
> Changes in v3:
> - Rebase on bluetooth-next
> - Patch 1: shorter subject, add Sven's Reviewed-by from v1
> - Patch 3: add Sven's Acked-by
>
> Changes in v2:
> - Add patch 3, keep ASPM off only while the firmware boots
> - Patches 1 and 2 are unchanged
>
> v3: https://lore.kernel.org/all/20261127132501.262651-1-dev@deq.rocks/
> v2: https://lore.kernel.org/all/20261111120248.21062-1-dev@deq.rocks/
> v1: https://lore.kernel.org/all/20261107154839.89941-1-dev@deq.rocks/
>
> Andre Eikmeyer (3):
>   Bluetooth: hci_bcm4377: check hci_register_dev() for a negative return
>   Bluetooth: hci_bcm4377: probe again after a resume through firmware
>   Bluetooth: hci_bcm4377: keep ASPM off only while the firmware boots
>
>  drivers/bluetooth/hci_bcm4377.c | 103 ++++++++++++++++++++++++++++----
>  1 file changed, 92 insertions(+), 11 deletions(-)
>
>
> base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
> --
> 2.56.1

Sashiko flagged several problems with this set:

https://sashiko.dev/#/patchset/20261208114537.148960-1-dev%40deq.rocks

--=20
Luiz Augusto von Dentz
