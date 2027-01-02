Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886213;
	b=YXlXL2OMLPlU4BETD6ipTe8BSsSUQJEdkeVbuxioZjPs45YkZToJeBTLGXrHCE9hZNHf
	 gqL2scEte2p6hmY7N2whcS5ssaU2tYZGmtgnSRJs09mhbao7UEomQ5WAYWEw6WJ4vmo1P
	 3k3PC0dH9+6GQVFm3TpQMVCjk/wMdrc2dXFTuXTm4nMdbXauS9StUOMgHrGq+L57C+f+d
	 K6b/zpSEy0hjG/21gjYzhQ+oPAUFSj1w4wSTV8PQ4ZvQ+zzB8STm+2niUPUipJP5D/rQ7
	 gz5NEcyyRXGMkIvOIX8aQpp4a54RUWnsHr7gj1mXLXZYtA1TC7cCqETvWC7KRGHSeyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886213;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l5PiqIYp0VFzjjwJCoWJqz4viCXSYyuH8/vfvDtsqU4=;
	b=0klAuGErF9TlEqCuzBZEfrtiEL24Czt7Kkma1pq2OADjFup8sz2YfJX5dJbATaJs2VWq
	 TEuSpdUVgNtnhwd7uVDfEHcb5NukvCy73WYNlmt4MxngDYJCcJzMvBW4h35kUS8UUijg2
	 5Qa2tFqzlaESw/Q/wxq1Y84F3+FaTQYUEhZWA5LSe9WYOQLEuuuQUSTU5rXi/lnUxBEtJ
	 BrR1tESpZCnHVpeiqCI2qCRvDM97WWuRpOmCV898epM0hsJpv/3Y7MxmIglmEB7u1cx7A
	 i0Tt2i3vDwiJ0Ag+ZARftJuKlKtncHFXH+9LrMgN7DvXbzybYyOmsnk0oA2iTSiBIiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=astier.eu;
	spf=pass smtp.mailfrom=astier.eu;
	dkim=pass header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=C5947nPV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yxMDv18O;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612BB606A31F
	for <asahi@lists.linux.dev>; Sat,  2 Jan 2027 10:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=astier.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astier.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=C5947nPV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yxMDv18O
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7284E140028D
	for <asahi@lists.linux.dev>; Sat,  2 Jan 2027 05:36:51 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Sat, 02 Jan 2027 05:36:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798886211; x=1798972611; bh=l5PiqIYp0VFzjjwJCoWJq
	z4viCXSYyuH8/vfvDtsqU4=; b=C5947nPVh/AOXXKnFyDr5sTlUj4tb/fQrGsCx
	9GO2SxPcv1uYaT0MIXjRM5Wr+oaSjxn0Jwxw/XoP1FktTn+4tTEjIs2JpXq9GMWt
	jVCjkxbjkzUfJctksgH8LbKQLxrxaSzobY3NVSe6UUgXcFjKpHu5t7EsJMVozjr1
	S+ofMVZo9tMTlo2Xlp+BbEo3oLSvetPVkda0IK0XiK9IzKRPHikoyvksSr9N7wJF
	S6OYl1R3XJ5OVDlswEq7OAaRrwx33OTNW5fLq2qiBwM92dAqKsfXbR5pqoq5mAzn
	HMIa2APC4lFayQ+GyUzPWD7JSMYYIXX2C3yBrMYSb6edXHXxg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798886211; x=1798972611; bh=l5PiqIYp0VFzjjwJCoWJqz4viCXSYyuH8/v
	fvDtsqU4=; b=yxMDv18O7ZF7+ajFiSpE9Q7V3BQV4bW78Ad4ZKL8V5BP1uep6zb
	sw3VzeNJIabcYBIbS/Oj/l2bqdXGODskY2wAWmdPWuEnCjTiQEptCf2j1v+7CxlM
	Gp12zf5y79PR2H8ffszofT6KNHCX5xZYRHylQLjxZwKbk27zFpxh5SjnF1lEJ5Va
	tqNQypijQ6ok+uaU2FrQzjlMWbtniqmYPdomrqwZ7eFBjfywUiYkIaLLjy8GBa6B
	xxQ1i51OulgjEPQypR3wGG4iQLolqPixaF9xWEHr2OlQ+9PvbJkGol2JAxB8AAjd
	uGh7fWCnQxDMjbG4NP9H+lzq+MTI2bW3uvw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798886211; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGFzYWhpQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:tr5eVPY7znCCZPF3pZvXYg5rvu5jXHyGBBtv0yLcYcUmd/p
	1PT6f6GTXpbCYCm5Wa+vDTUPCBAtIz/6OBnhbz2iQxmAk9GZOU967oJk23MRJkwN
	fgpUUXv+nbCDKWJW8HdJfW3cosFpCOvNUQ63ckyBeqckhQyKkvwGNcJI2FinXHbM
	W3Fb+r2/2jJ8Mz9BjtFQ1VNHkCexDIp/saaJRMzGX6imOmz+Ynk7ZX30nPS68OWx
	USUKl+cQEMqr7uohp2m9aA+QqCrf4PaQNwcgsgVcdqaE05fBnoX7tqRg/gz0w0rf
	cQdDU3vZtK78HhPx44oRZnK2vtZBb1Ti0KZ8gzQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:jiNOkAQH5D07kpC+nDrxFbQCkUIdCCAmpyluTWnRpE4=:xvU/sLhI2vwvjzIt9TCxBQGAzq1axRXiAF/mKVi36Yc=;
X-ME-Sender: <xms:QtM4a8d7ewFou0RVl31TMYObFaq-RaK_AvHMHGSSBAnbkMRQy-GlcQ>
    <xme:QtM4a-oz3lHrTbpR6BfPLQ7YZ_PKiJZVnaK3qBe05o3rMWewGwn5HYXJQC4P3YBVX
    rlOL0LellpJXbpB4ua1Zxl9Yq3Mk12yWv4WJCxPm1EdENTJgF15eK8>
X-ME-Received: <xmr:QtM4a-NS_w5H7o6JaH3rb6-zQ7BtLaZP6olN_eijQnDyCDjghH5wyc0hGP4TmkN7m01r5439Ix-Btlmm5CXYPA>
X-ME-Proxy-Cause: dmFkZTE5+dmw5Us461SWCm3hiSai4x+KBCD1GLSCIk3nwDXLuUtzI0yFAmc0T1mZ8BhEPe
    jWkRjayFm1p8LF8n8E4X3LF3AIQ1MVj+Md96On1rRWQicQ28e2m7ydisgpUxkJ2lzN9/Hs
    HkuIwwSDAm0steB1kOzvkKowQ2iMhU4hYjhkN0yz+3x3Ybf8Dt+6oFDeabWd/gXGASMbcm
    wZJ2oW+BDqBpVi+YBU37yCky8E+LKkLnD7DaThwR9IQ3lMYEQ7u9YjxDCr5ZalAnVoZf+Y
    zGwUFigZGrdRsDTIhzrEUnY4TDh6M71mOxAMddBadKiWoDwk1nAuj1GL4+pVl7WY5ZjySi
    1Jjk7adVgwvBrX6BtYQTL4lke7VrTSIkVCLk4LDD/7wlXmBkhmJLo4HxndoFK7LIvN0U5+
    bKH0PHWsxs7Q2vhFP9zN/3SWVCic88F6gMRX1Y9SyVKn7RY4+ca+AeysInjHW8WTpBbUQv
    FMpQLQOg59/wrQRJQRSorxZgC8nnwxN5AW5Ac8jD9C7bRV7RddB0wSPWTZ1acORyBEu0xm
    ZWzEkXWedHT060WIk9tZn28wd03P7kr10k/7J8WNaCyxewfPOOIZATvAeQy042VMhwRjaH
    zmUYNWHFnwCyCJCAiPjGjkfmf3HLGPPW1S1r+ZmxVPX5a+Rx1Wo5m4cdxl1w
X-ME-Proxy: <xmx:QtM4a5gjPoJdHBy2QQgKaNDV3A9J7_HEZd5reSdTKlvv-ims5H1Q1g>
    <xmx:QtM4a5vwNVx0QRkCsrb92q6_Sn1PhrpzkGRxiP-pJrf1GvxjJeTKlA>
    <xmx:QtM4a1i1eyLKcurVzWq2sLnQQunDpeHsHE48TfGKeMl0Li-5ntMDPw>
    <xmx:QtM4a3Ye16wTGLztSa-Vnb9zTBTrYjD-cJON57jLTHVexYbdp-RTQQ>
    <xmx:Q9M4awkpKoQPYzIwG7WMiXKSqaYH5vzfebsJu8dz2n_jBfC6_j_YgJPH>
Feedback-ID: iccec46d4:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 2 Jan 2027 05:36:49 -0500 (EST)
From: Anisse Astier <anisse@astier.eu>
To: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	Anisse Astier <anisse@astier.eu>
Subject: [PATCH 0/2] Bluetooth: hci_bcm4377: suspend and resume fixes
Date: Sat,  2 Jan 2027 11:36:41 +0100
Message-ID: <20270102103644.350119-1-anisse@astier.eu>
X-Mailer: git-send-email 2.98.0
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

The series fixes an issue with resume for my bcm4378; the bug is easier
to reproduce with powersave or powersupersave ASPM policy, but should be
reachable in default policy too.

I'm hesitant to add Fixes: because this substantially changes the
suspend/resume implementation and I'm not sure I'd want it to be picked
in stable release too soon.

I don't have all the hardware this driver supports, so collecting
tested-by here is particularly valuable.

First patch in the series was sent earlier, and a reviewed-by has since
been picked-up.

Regards,

Anisse

Anisse Astier (2):
  Bluetooth: hci_bcm4377: fix completion ordering issue
  Bluetooth: hci_bcm4377: add ack mechanism for sleeping

 drivers/bluetooth/hci_bcm4377.c | 70 ++++++++++++++++++++++++++-------
 1 file changed, 56 insertions(+), 14 deletions(-)

-- 
2.98.0

