Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839992;
	b=GJuGHoASJlsP0dEu0iyur0lSnzmCE6PFuOdTgbA80x+jnIR8szSjZYJLTaH6Te9dE3Dj
	 Z3FUcyCzW0Cze2UvNkewZCqiqQvnGyzXGYL0kunzGgITEpghODoCpDKXlpYV3o/+eXsNX
	 zWLSmEZmybIQ2wNMr+IBmr1eNiOMxRnW/S+JrGx2JKGpshGLrM+Q4zaImlfclw1EsNva8
	 5qtISWLz4Vj19fN5P9WDwAxXvoUFpesCXdfR1CNDFFcTw47J860rqcRSsiTYjonr2jA1V
	 d6TodiMTBZMtz96/b95heGLl7qryMXFHkMYDY9fqKOjKSdl0dCwRTJGsNwaW2cFnDnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gYNP0Se8AxK5pgOkisYD1dibRPGqSK6f2C3SSwaDZ5c=;
	b=d5xooRjjZD3BjtaUw6DaWQpLqMTkqB/05gnfMg520/ptcbBu3iRdm5QMen4uEz0dalKc
	 JcC9HDn0Mq1EeGIcq42//qco55u0cUfMGpMqdfcjAbmTo1kJG+LeMj/oxxQZfQnDuGEOB
	 BBV7/NF+5DlHqc+SjH/cuMiwfCzgdBdQv0nr4jRwca8SqLtGXrhKBl8bpj77sABWaB+Cw
	 4aIqhU4nKP4fBbreJ5gLW42GGHg9Veh32NrLJY05QvF+bsmCcPoEi/fKgok/83IaI1LjR
	 HTB+JAMMu0ZHQBvlxx5itpKJ7Ijd1mzyhB5StHy4nz2qofsjLHtm7CSdUD7elcRNjig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYselvmZ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACF0606A31A
	for <asahi@lists.linux.dev>; Mon, 21 Dec 2026 07:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYselvmZ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso476707f8f.3
        for <asahi@lists.linux.dev>; Sun, 20 Dec 2026 23:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839990; x=1798444790; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gYNP0Se8AxK5pgOkisYD1dibRPGqSK6f2C3SSwaDZ5c=;
        b=MYselvmZgM8CzSHCsp6/E66xduM7B/smCbiiCSLr58dPHsHEpI4ryomQ0IEx7RXpq1
         52WbGTpHTx5U3qn7XFro20UxOXX+ZB3SFRVjtgtcoO/ce71+nD7hb9fDjZLuzTTg1mpU
         cYAa22Ev4vDcMAjB523Vygb0lOxb8+oWSaEnVqg4C9wq2XYkn8dYRssblynbOUnJQKxb
         CsEAh7+0orgEXlGXBJOIvRraRX5E4BuXu11ZxGdlE0iBa4Z+kPest8Vp4Cuxq7N6ZH6v
         iWAkvwx+0bGUre9Uz9Hq/+P3WWxIj/aTi70Aso6YuT7ODUxI4EBi6YWIWqevOeRNQT8B
         wXYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839990; x=1798444790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gYNP0Se8AxK5pgOkisYD1dibRPGqSK6f2C3SSwaDZ5c=;
        b=NZ73jbbDmZgBVxPK6NvjYkixhWkk9Aw2vFBh6NqmVRl+wCVtm3pfNd4oG4Yz2sAJrA
         6JNg2SM7mEWNwO2JOMII7mAfBSEl6VJgT0GRG/nyNzYVUYJCVxHvOmoqAf1PhMoWVCWm
         LgFpZUqLgowCDCRcTHLO0pYJJU0ZsBuvFhfD0qaxBRrw/BSiG5fas5eQFn+SGWc/2qeZ
         +pT5jFp4FNz6KKCC9jGrKOUCWyy107XB2ao26w1Lku/1hgPvli/4xgWsJJwQSlT5z120
         dAaKSa4cbx0EBZRcrZCmbepB9TeDAuZTR3U/3e2YQVJOb7RIJ8yOXsE7klN/Lkg0ZHcQ
         yZ4Q==
X-Forwarded-Encrypted: i=1; AL+hErFh1oBphpV2YlXI0EGcmoHSeFBwpBB0Fz08a62OMHESul0i5VedCKghUTTx1ESmsb1WMVBXCg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFlrlXW2+P2I0vTMNVWaVmvxLIiKVri6J0DbGPNaCbMJWfopRW5
	3ZNreJSWgsVG1zZutjJ6r7MmvblywWK8JVISkJSEYtBAFpdPwmAJ2cxE
X-Gm-Gg: AZFdTZcdXa+RtTS8XRLgUsNYreL6nTWR2TFBRGLtclKgHl3LBF/zD6vimXM3zwVmjt7
	tWrw2rYFiCB+GJLi1llZ0l4MNzwr9YVhR6xMNlSzUUsOt6BEKLaxGiqvjrp05/tBF1oWmseNDEB
	EXqG7jKzlE+lW9igRfxaxNHzV5DkfXghwE26qjNzInI5wfkM9Qf9J9ehRxQv1w3G9n/llEGrgqM
	9ilGpvE7Q1rgZO9xsw439aEQUgWamIt4NGW9OFXqg9dCMRGXDX2RaVtmOIV5LPspVIqmQyIMamB
	V4OUsiEORH8Rp/ETCZjShA60J+EtWwDlPwOxOm26EpXGLvdYKw+fzWbOmKB1+jNyufAwQJB+Akb
	ErPxF2r8wMDAeyn5SW+TPAOdWocfgrrzaAMP4mPM1Jw25/OczUQH85qmbgtZVVSNjk6IE3/2Z1v
	HtQZQw3mmBr/9u8DK3Uyekj6jmVe6TTwf2HAeGyrffTeWVsVzNNSnLmVLvZU/KUk9P0uJsa8zHW
	luYmd373tSynZnBI+Bgrto0RcvESmap69KOcoSaJVQzzXX9JlGBf0PStgGbhBzi1lktI8qPlaOH
	kXQt3LKyBvaSU2pJNDNxLv5cH7p0QzGAg5HazD7kxiQ=
X-Received: by 2002:a05:600c:1993:b0:4bd:bb06:c60b with SMTP id 5b1f17b1804b1-4bdbb06cademr53986105e9.8.1797839990269;
        Sun, 20 Dec 2026 23:59:50 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc30a8da2sm60935725e9.0.2026.12.20.23.59.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:59:49 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 2/5] wifi: brcmfmac: pcie: skip the host ready doorbell at init on the BCM4364
Date: Mon, 21 Dec 2026 08:59:00 +0100
Message-ID: <20261221075900.222907-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128191906.37151-1-dev@deq.rocks>
References: <20261128191906.37151-1-dev@deq.rocks>
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andre, Arend,

I can reproduce the FW HALT on my MacBookPro16,1 (BCM4364 B3, firmware
9.30.514.0.32.5.94 FWID 01-68d7ff80), although it doesn't happen on every
load.

I think there's a race between the two doorbells at init. With v3 minus
2/5 I got 6 halts in 9 loads. Moving the host ready doorbell (DB1) before
the first buffer posts (DB0) got me through 12 loads without a single
halt, without any chip-specific checks.

Here are the numbers. This is brcm80211 from wireless-next 18d0bedbb5f0
built out of tree for 7.3.6, testing module load only.

                                                     loads  FW HALT
  base, no series (DB1 in brcmf_pcie_preinit())        3       2
  v3 without 2/5 (same DB1)                            9       6
  v3 as posted (no DB1 at init on the BCM4364)         3       0
  DB1 moved before brcmf_attach(), no chip check      12       0
  no DB1 at init when HOSTRDY is negotiated            1       0

When it fails I get this on the firmware console:

  TRAP 4(29fee8): pc 16e2b8, lr 16e2a5, sp 29ff40, cpsr 60000193, spsr 60000033
  dfsr 80d, dfar 0

D2H_MB_DATA is 0x10000009. I also measured the time between the first
DB0 and DB1 on the host side (56-188 us), but couldn't see any difference
between successful and failed loads.

I had a look at the RAM portion of the firmware image (base 0x160000).
The first doorbell of either kind does the host init (0x167b80), reading
the common rings and host_cap from the shared area.

The interesting bit is that the wlan thread processes a snapshot of the
interrupt status and checks DB1 before DB0. So if both bits are set by
the time it gets around to handling them, DB1 does the host init and DB0
is handled normally.

If the firmware has already processed DB0 by then, DB1 is taken as an
actual host ready. With inband DW negotiated the DB1 handler (0x167f0c)
tail-calls the deep sleep state machine in ROM (0x192a4) with the same
event as DW deassert. That is where the halt comes from: the trap is the
halt routine (0x16e298, a deliberate store to 0), and the return address
on the trap stack is 0x192e9, inside that ROM routine. What I can't see
without the ROM is which check fails there. Without inband DW the handler
checks the in-D3 flag instead.

In brcmfmac we ring DB0 from brcmf_proto_msgbuf_attach() when posting
buffers, so by the time we ring DB1 in brcmf_pcie_preinit() we've
already rung DB0.

bcmdhd does it the other way around. It rings DB1 in dhd_prot_init()
right after setting up the common rings, before posting any buffers.
The macOS driver doesn't seem to ring DB1 at init at all, only when
coming out of D3 after D0_INFORM, going by the HOSTRDY shared flag
alone.

I tried doing what bcmdhd does. This is the fourth row above, on top
of v3 without 2/5:

--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -1888,7 +1888,6 @@ static int brcmf_pcie_preinit(struct device *dev)
 	brcmf_dbg(PCIE, "Enter\n");
 
 	brcmf_pcie_intr_enable(buspub->devinfo);
-	brcmf_pcie_hostready(buspub->devinfo);
 
 	return 0;
 }
@@ -2844,6 +2843,13 @@ static void brcmf_pcie_setup(struct device *dev, int ret,
 			goto fail;
 	}
 
+	/*
+	 * Ring host ready before msgbuf attach posts any buffers.
+	 * Some firmware can halt if it has already processed the
+	 * first H2D doorbell 0 by the time it sees host ready.
+	 */
+	brcmf_pcie_hostready(devinfo);
+
 	/* hook the commonrings in the bus structure. */
 	for (i = 0; i < BRCMF_NROF_COMMON_MSGRINGS; i++)
 		bus->msgbuf->commonrings[i] =

One thing to note is that interrupts are still enabled in preinit,
so we're now ringing DB1 with interrupts disabled.

I also tried one S3 suspend/resume cycle with this change. The dongle
lost its firmware, brcmfmac reloaded it and reassociated in 4 s. That
reload is included in the 12 above. I haven't tried S3 with the other
variants.

I only have the BCM4364 B3 here, so I don't know whether the BCM4355
hits the same race or why the BCM4377 seems to be fine with the late
DB1.

Andre, could you give this a try on the BCM4377 and BCM4355?

Arend, would you be OK with moving the host ready doorbell here instead
of adding a chip check?

Thanks,
Ignacio
