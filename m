Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796727921;
	b=caPZFAAKyj8D3IR6dxUbje/CMLuet4y0lNXdgxlQTFnNNG1HskSOQPhsnZCFz6bLgEkS
	 d10lFs8fpQA848EXXYsuz4vPKVffVwJqURCQkms8lTkN/OSKmd9b5cpOCV42mKeT7aHa0
	 D3KDAQY1jfFJMGu7x/pmhv3wwhMaveLNDk61jXGobs80KNc0tnppc7VJdLN48CPWxMwr6
	 nRoygKKXkn3cKQQhapDpQk2by57k97FM+ft22QkEWFSQ97qSOGLlY/ZRpZNdh5mFQp8uK
	 yiuM+y/+eTMBrX8YB0m5OXOhVrUIywqb2gXBTPVMgkmQBsSbuSvhLYFTvAobL+FLr0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727921;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/nc/fC0P8JJt2dulq6zGDWsKCGU7c7GXAYRl/gpsArw=;
	b=owitwutDN3uOz7b4p+LIFdvdJOkMvNiNDg6r+mF4mNCeSheJuirWvDSesMWpdOvrz0LQ
	 6NUUJOSMP/acBpKRSl5SKvtj9Gop/8VaRsirVAbmVe1fhs6T9ipwWSLwFbZA0JxBeaJ/y
	 YZPkVLDgHpJOp+kSR1ylz+WbrCLYDI4RXKBCGEMXNu5cURTXZrhr2Hk/pY98mfPL7gIWx
	 23uJWcX1bAH4fC8id9IXrmLgiBfSiEjKzuIY411nll+nffchEjuA5OoGaK6Yl5oHmjkkA
	 6rAAF3m1zpZwHfjfv/4JNqulPkd+cFJVHdKG+g/E8ii+4zEmq8KNHMcufoZFB+YmwuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fu8opsL9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78065606A32D;
	Tue,  8 Dec 2026 11:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fu8opsL9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796727921;
	b=mqSQsuTPA39Gaxe+1nPDcK6O+kH7WdTa9LIGDCV5k8mJ5o25owRkiQLkunDbZSKmim3K
	 7VIHIIbhv/UBdraRElJYhzKgyAMXhz5CxG940xiY/VCxotFCPKyCo/THh/Z1wLLJu1OCJ
	 LlhPYqNdmOp4RKS5AdR6+2C9w4/wcXCWbc68oaVQH+z8/2SxFQJ8HYfQRFkss6DP4ATno
	 31DEqcxXlxDD9qprBoW1dECEID453W6QDRCHihERWpSvchxWGq3mn1pvVagAtsAnAlLEX
	 B3A4RmSRNz6kHQN0TPQpV7cD9VRKsC3e7wjf0Prs/lgBSVhXUWsh2GSruKZM0d7+5YQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796727921;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/nc/fC0P8JJt2dulq6zGDWsKCGU7c7GXAYRl/gpsArw=;
	b=gDcageoImJMCZh1g8PATSdQQrBofO2xldf+F0PPjW5zh+B7O0n03yiyiwYp5rphI+/ij
	 zGfMuKS7OTS7qEA9xorLnlO6b034jxQi16gRImlNbKb2EE9cZ3jy+Usg/ZiBTPWaRBXr7
	 WVqZJ/lCxy1B6x0di2rrqL6cnmEYQGs5VP03Pv1p+VDdioWVRlR1Q/WvMPoSztG+xtY8U
	 ILoh8d18nOKmtCXiBuZ0HHh2fBBQmxQhKTY7zP93QhMf8lhOeYDydjs4W8PjdUH4dtVca
	 B1l2UyMy5aOePjHtpD4e8xmEpfIifOGdKPz5RM+xv2/LM39QOJ/ueFb9OM5b2b4aXFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 98F7B1F0092B;
	Tue,  8 Dec 2026 11:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727921;
	bh=/nc/fC0P8JJt2dulq6zGDWsKCGU7c7GXAYRl/gpsArw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Fu8opsL93UF6Z5Tk2kuryOKP5mxHYj82eec564uFqi4/4Ov/5IrrUyTcN/GL5TOPs
	 bCSCmuy8KoT+d2xbF6bToZXvMOoqvyTX7VirlpOt7hBsDXObsWYpV2cXp59komR7Vu
	 5RXJis3ukKLPgOwmotGKwo80FO3CYyKIQff12KUZ1Vn16v2dbVRatiN6tP67ZxNJ1w
	 jNVpiYosQ8/j0g8ZDOqK0nfXNQ8iIKUcRusUvFa84iqlxr65zM4O73HUnxGBRmV6zW
	 uJub83mq0Y6Mc60/jjUXQ/NA7eJB5+2YSczE8su9MDe2CzzoTJYO7/PcXzS84WvZsk
	 Objx9BbZRhE6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0BA48512CF;
	Tue,  8 Dec 2026 11:05:20 +0000 (UTC)
From: Michael Reeves via B4 Relay <devnull+michael.reeves077.gmail.com@kernel.org>
Subject: [PATCH wireless-next v2 0/4] wifi: brcmfmac: Add support for 6 GHz
 operation
Date: Tue, 08 Dec 2026 11:05:16 +0000
Message-Id: <20261208-6ghz-v2-0-0b38e2811716@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WNzQ6CMBCEX4Xs2ZoWtPycfA/DoZQV1kAxXUSU8
 O4WPHn8MjPfLMDoCRmKaAGPEzENLkB8iMC2xjUoqA4MsYy1UioRumk/wmT1OUtNlViLEKoPjze
 ad80VXuSxQ2bhcB6h/MX8rO5ox021DVricfDv/XZS++z/YVJCClnlRqd4UonJL01vqDvaoYdyX
 dcvGvC27rkAAAA=
X-Change-ID: 20261113-6ghz-a8d587ab3cce
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: asahi@lists.linux.dev, linux-wireless@vger.kernel.org, 
 brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, 
 linux-kernel@vger.kernel.org, Michael Reeves <michael.reeves077@gmail.com>, 
 Daniel Berlin <dberlin@dberlin.org>, Yureka Lilian <yureka@cyberchaos.dev>, 
 Neal Gompa <neal@gompa.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727918; l=2223;
 i=michael.reeves077@gmail.com; s=20261107; h=from:subject:message-id;
 bh=9kAwzZaNAZqVanPiPf4iEHrvmJJ3BtJwyQm3A7l57yo=;
 b=CyP99OhNVw1U7XMa7zTxTh1Tk3njLxQbp4isxwXINfm99hhKu9pSHe3FzmJU0cFWHUmDFRBIQ
 vRfmtOQ5AzuAbna0ixV+EJJFxvf+Bh8KhDlBfbHmqjkhZyIoT/29IGz
X-Developer-Key: i=michael.reeves077@gmail.com; a=ed25519;
 pk=ykwkLcuByJYb/cdLc2UuoYP03pIzwrscEZg30+4tJL8=
X-Endpoint-Received: by B4 Relay for michael.reeves077@gmail.com/20261107
 with auth_id=1442
X-Original-From: Michael Reeves <michael.reeves077@gmail.com>
Reply-To: michael.reeves077@gmail.com

Hi Arend, all,

This series adds support for 6 GHz (Wi-Fi 6E) operation to brcmfmac.

It includes HE capability advertisement, 6 GHz chanspec and band
handling and PNO version 3 support. The PNO support is required to avoid
channel-number collisions with 2.4/5 GHz during scheduled scans.

It is adapted from our downstream work in the Asahi kernel by Daniel
Berlin, but reworked to make the code cleaner and more maintainable.

As I don't have a 6 GHz AP to test with, Yureka Lilian tested this
series on my behalf, on her Apple Silicon M3 Mac (BCM4388). Connection
and use of a 6 GHz network was successful, without regressions on 2.4 
GHz or 5 GHz operation.

Thank you for your time,
Michael

Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
---
Changes in v2:
- Rebased onto latest wireless-next.
- Picked up Reviewed-by tag from Neal Gompa.
- Fixed sparse & kdoc warnings.
- Fixed various minor issues raised by Sashiko review.
- Wrap lines to stay within 80 columns.
- Link to v1: https://patch.msgid.link/20261113-6ghz-v1-0-0b9a67e413a9@gmail.com

---
Daniel Berlin (2):
      wifi: brcmfmac: Add support for 6 GHz chanspecs
      wifi: brcmfmac: Add support for the 6 GHz band

Michael Reeves (2):
      wifi: brcmfmac: Advertise HE capabilities
      wifi: brcmfmac: Add support for PNO version 3

 .../broadcom/brcm80211/brcmfmac/cfg80211.c         | 513 +++++++++++++++------
 .../broadcom/brcm80211/brcmfmac/cfg80211.h         |  14 +
 .../broadcom/brcm80211/brcmfmac/cyw/core.c         |   4 +-
 .../broadcom/brcm80211/brcmfmac/fwil_types.h       |  68 +++
 .../net/wireless/broadcom/brcm80211/brcmfmac/p2p.c |  14 +-
 .../net/wireless/broadcom/brcm80211/brcmfmac/pno.c | 153 +++++-
 .../net/wireless/broadcom/brcm80211/brcmfmac/pno.h |  45 +-
 .../net/wireless/broadcom/brcm80211/brcmutil/d11.c |   7 +-
 .../broadcom/brcm80211/include/brcmu_d11.h         |   3 +-
 .../broadcom/brcm80211/include/brcmu_wifi.h        |   1 +
 10 files changed, 643 insertions(+), 179 deletions(-)
---
base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
change-id: 20261113-6ghz-a8d587ab3cce

Best regards,
--  
Michael Reeves <michael.reeves077@gmail.com>


