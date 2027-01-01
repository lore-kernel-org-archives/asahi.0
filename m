Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820829;
	b=Cyl0hlrsCdrWIC3uSXNdhaj2fr4nv+49706LT///jmG5Sq4O+GA/klbxxyY3IKGJKg4F
	 M1d5Y+4aJKAo8ky92hFAXpnccfQrR9rK1WJCXD8K3WS5XLmdL7jpIFMsmB7l5ftL32V7e
	 Olz/qzqc5YjoILegvXclzTMAdrCcLPMePxiSWl2LiTqchqFW2/YoSI0xf687Lok4/ue2/
	 IaOfrZ5fvWb6ib8iN3pGn0PfPEOPA7QO9Cu1Ahon4d0hh7Tzgnw2wrcvRXlphfzfqwDhN
	 X1yN8+GtiqJ/GGPlcSLI1g2Dsn9ceoVCaUC5Oswr0CFR8uEqoG9Ty7U8qM9kkaQzyVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820829;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+GpNdxekKBG/x5isDhdB0MgfWLBRdfgtDXubMFMa9nI=;
	b=wwd/WSeEZylikfMjylE+WH5LNZU1o0PbFD6GeXevwcrH3Gz+XfRS+2wHVmTKjsF1ruTs
	 Y2HPG+vjMNK4PFoEfsx0bZmY6YzOhaVq50x3PSBoFjanxa2LnXxgMID4viDGhGaLrVGOO
	 LDvWWmcmzPXP7xtGsBz1XkR3SkGTGikG2d0VUBsDXvclVtFPdx+WVLVycLAH8fuyEDn3W
	 PJPhk5uEubgRYLakrzyGm7sh/4x77FlXbTiBch5vWZkRrtKErCBIBpbqe+D/RBvkygbeI
	 B2Qvxem27yCeU8cPBZA87bTbuCnhIi/OecMIMZosvQ+WJgecuVF2Pjoza5+bqcZX5PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=astier.eu;
	spf=pass smtp.mailfrom=astier.eu;
	dkim=pass header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=bX7T1gF5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l2ufK2+x;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEA9606A31F
	for <asahi@lists.linux.dev>; Fri,  1 Jan 2027 16:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DEA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=astier.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astier.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=bX7T1gF5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l2ufK2+x
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 5D6F1140010D
	for <asahi@lists.linux.dev>; Fri,  1 Jan 2027 11:27:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Fri, 01 Jan 2027 11:27:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798820827; x=1798907227; bh=+GpNdxekKBG/x5isDhdB0
	MgfWLBRdfgtDXubMFMa9nI=; b=bX7T1gF5HfuOu4Lcki2XJeqYwc0NLq2+mK/oF
	Z4OEOLoHIsrj6kjdU/l4DSzhFMpFjcCrUGhVMJp0iuVM0tsOyaV2F0/2Xj3Axx5+
	gDPAvUGzDJKZqXb8ySeVRnWpZxVrLMRQfT3tojOIp1CmDiAaqZt+L1V7Venbxu+0
	Sqr4Na/czT+mTt4Iy+MWj+pMmzcDakyxxi+vwUsP/fZ/XpXd+hxnFU9E7+s1jEOp
	6MbvGJ7zjCMdqE9fs3MOrMwQA51OtLoOMVbrv5OSwdBmholFPSfxj/mnADI/uBpo
	vegfpv7qH8nXlHLo/pRstFaTSfCZv2ldOjbhv3XNi9fkkbPsg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798820827; x=1798907227; bh=+GpNdxekKBG/x5isDhdB0MgfWLBRdfgtDXu
	bMFMa9nI=; b=l2ufK2+xhyZ25Zr4hcHO/vc546OsM2Ogq8U9nK8g/1wxuTePlBC
	Nb7USX9ZQit94Q8qEG1+xQNvdtIhmoXVEAsdI8JsBq35aYcJbfFlXnPtoQ01hh0z
	ZJKBr7wq+MwhBHYi/v4q0GXn0Og2h64ZbcsSxK1MlF9kujf7uibiPrt6IqllCb/n
	xGMRI7rUjLVYa2vpzjPK52D8eijmy5Yc+JuOXbCbgNS3j/08nenHs9L7nTe5LXi7
	e7oPi1OpELxo0PJoBlYe6Bc0KY1D32I0b22OPTzWypd7jFh33XQREJoanJJbqnW7
	lc/amI8NaO5+Dq+UlKocrweJS9/ZPX4G9Cw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798820827; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGFzYWhpQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:xOu5SPrhdA/4LPzEPHWsZ3tTCHc57IcAETZzyZ7bpoAwhtO
	5pdC7GQqUx5KuOrgPAUXILsHs4Fm/tx5SYo9Qga65FHeXV2Oy9jqA4P8h9xBIkQK
	SL4rjadweuAj4SOfnYpZk9oeG/0CGhcLvaHdnZ1mGUS95N+zGvW+CfNf4iIX17t4
	050WPyxCWBi2KTUjAbFBVQYHVmQbTQBZMQ+HnpiyjoVVsLXu3/yUF7xSMxJxbmKh
	LaPywUQB8VNA/23tyFd/HuHJ+RMq2C8Wh5uc6rCK1DtJhoG2atMiZx/283hp89/u
	hn/dkF6SRRqVSAGYEh0MhMgCOeJWmPUyqKbPFKQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:NVEKMD2FNnFM/Tj1lwryP24CnOx4XYDfvaCb5CSz51c=:L9TEcFXguRNToqk6XoK82aQbZtC7Lp8Aa6c00OY8Hbg=;
X-ME-Sender: <xms:2tM3a3aZZ8uYFwnFOq-1ZKsfdjCi30ArunmHlqck-IsUYVCjf1fWwA>
    <xme:2tM3a8bSxlSA0zDYkxiNMH4ba7Kk-42fEcBg1TadRMYj1MO_8QPsj9VraOf1Dk7uo
    Lw45xqd6kSfZGShuMCBCq199GswChHaa6-fbc17ZwU72o19lTZh-xQ>
X-ME-Received: <xmr:2tM3a0wLTlASI2vjd4YFUe_Slp7TELoMALjPvU1u4vbcZ5XVtxPtiPxcsPPHzpOKG0pG8g2g6qgdWQ8vsnli7A>
X-ME-Proxy-Cause: dmFkZTGU6szugCqm+KbuzaX42Ew2nEEU6c1cAUaX4llmhCuG/xeCFAMnR7bNQ3Aqp8TQe4
    UO0SKNVEpnVjQjoQrIDKDZ7KabbZqlixZD4AOMdcS2TwcJsm9kvYmHIXkyTpyadHNHW1Fc
    rMHYAX2VEUL4kIUtmHdGRBPtQYPWkOV7JevkJAmZJP/2FHkeds6FW18pSEXhO9KnQSB3Rs
    TxgSyYtdFLkobgK6uWhf1SMQZpDVwnI8x1i21B8m/WpsAN3g5Tz8Cizrrgm/k+MTtZNycg
    GIjnf2bjthRjOzEOGoP3/dGKl0p6yuC2bQhq58t8CpiU4QsyfKBnwp/X9173IhJHEA48IE
    Mur7PC8cRNY/HYBfXAH/Q/OAZ5ScosKyY/Ycg6pu/HtG5JZRm9/vWkyWtxk8nTnI58u5Wq
    eEkGz2HCv2mTxpM0rgfn105jy58y29gVtV6khOqwr9rrbucCTBQO8zUwyo5JRCQxf12c/9
    cSNARv3A/vMpXlx7n4pJb3a+VjF2lJswgC2tscUXA/u1RlKYbOjSf8tOK5wkFTibQ7vfTL
    I3L613wUsM3xIp6XbI1swefbnGOvbOIXHVAp7b8KLaSPjHd/JxbRs1algal9tsd3jpIGX+
    oRlLlG21ycYVslQha1xdWlxsWW7ZlKkTinHeMCGxQOcOQZVcdTptBCHuK6qg
X-ME-Proxy: <xmx:2tM3awco42MDPvHaDqBQ74RRLam7_Lj3sZkxqdkagCxQ-utHdQ1PQQ>
    <xmx:2tM3ax4XnR9KS2u9sLMVVtR3huLIK4zBt0i8De5sG-Qsp7mqU4Aaww>
    <xmx:2tM3a9JRyE6tvPxj7TcKJZ6n4Q0wYxbPBfKSGlDjfFUepJA_jCHSbw>
    <xmx:2tM3axzGswVzHBQqG-a0LHKPTVpZKJOqQY-CBfq7vOkuVu5hKuVoRA>
    <xmx:29M3a_5LBcUPuoFu6OJefjd_x2DfbvraOMjv2MDF0SbgI8HgDVhNOAFy>
Feedback-ID: iccec46d4:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 11:27:05 -0500 (EST)
From: Anisse Astier <anisse@astier.eu>
To: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Anisse Astier <anisse@astier.eu>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org
Subject: [PATCH] Bluetooth: hci_bcm4377: fix completion ordering issue
Date: Fri,  1 Jan 2027 17:27:01 +0100
Message-ID: <20270101162702.167482-1-anisse@astier.eu>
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

Update fields before waking any potential thread that will read them,
and could (very unlikely) read a stale value.

This ordering issue was found through review of the surrounding code; I
did not trigger it in practice.

Looking a bit more at the history of the code, it evolved before
submission, and initially the cached values were only for the interrupt
handler, so ordering had no impact. Then they were also used elsewhere
in the code to prevent costly MMIO reads, and that introduced a
potential race.

Fixes: 8a06127602de ("Bluetooth: hci_bcm4377: Add new driver for BCM4377 PCIe boards")
Signed-off-by: Anisse Astier <anisse@astier.eu>
---
 drivers/bluetooth/hci_bcm4377.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/bluetooth/hci_bcm4377.c b/drivers/bluetooth/hci_bcm4377.c
index ab5a593ec0ad..6a7d117cf23e 100644
--- a/drivers/bluetooth/hci_bcm4377.c
+++ b/drivers/bluetooth/hci_bcm4377.c
@@ -849,9 +849,9 @@ static irqreturn_t bcm4377_irq(int irq, void *data)
 			"bootstage = %d -> %d, rti state = %d -> %d\n",
 			bcm4377->bootstage, bootstage, bcm4377->rti_status,
 			rti_status);
-		complete(&bcm4377->event);
 		bcm4377->bootstage = bootstage;
 		bcm4377->rti_status = rti_status;
+		complete(&bcm4377->event);
 	}
 
 	if (rti_status > 2)
-- 
2.98.0

