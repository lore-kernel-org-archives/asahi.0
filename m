Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556728;
	b=kC/yyZ37jqidr8Xpy3nAfE+Up81iCfnQHgXzZyV4OCMgxFkVa34ELGzJn/MBpQ9W5Ley
	 RAfzSkQyqmo4xmi8l9N4Toloq6mV8xKMIExDCOyObJia8ldbvSOp8wuI0iWYshignoDgC
	 E9m2rl89QOgUofQtZQjpB9YxVwm6QZjTXl8CM7ehkBbyPGspzhZslG/y7yVbUvrJXqS8e
	 nX7UHNpPguZ5nAyu58oxXmTobQTIaRQbnCgHugzec3JISF1CikiNsKaA1EGjjFMg7/1ne
	 NWz92AEB++hD85+l+DU91jARota7qGvLiEPH+FtFEuSxUCpvgLU2v9lHErhNqp1PP0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
	b=TVpNN4OcIq1WwdkN5A4qxWHGcTz4j29S2p5IbJXNJMep7IBUbzKZOmCBjH3wqY6tTs2x
	 dWLvaDs2jn+ksrfnpk0LrOtDQcorS5N/KoscN7iTe/U+CiFfacsC8Ij5/oKz04SyZkdr5
	 3p1AyZp8jldi9yXmQ44CNUK8tSUGv3FFF9NM2EoREL4hBXo4EdJWnKQqhjaKM1e09SYt/
	 5WpNp8ESBWXm2/OmHgb/bpk6Ln7QGM8DlVpYyHyoVGZSpRtgioHzZ9rV3s7cN1PnKvXRi
	 gMY225lBhmGna2OPu51CQgRtYeLexFQgB6Wn/OWPHNC17QWs1cvfXgEXTX/bn4tF2Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNytc1we;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751C9606A6A0
	for <asahi@lists.linux.dev>; Tue, 29 Dec 2026 15:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 751C9606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNytc1we
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce46f965939so1094436a12.2
        for <asahi@lists.linux.dev>; Tue, 29 Dec 2026 07:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556728; x=1799161528; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=TNytc1weFTei0N7O8OzJhbNZE+qYkc3ug+zdDaMprTndU0aDjHJBi3H3PoVaWcoaXW
         +Xg2zTFKbicf8MudeJMBjpP/CvTItl0ql329yeScIguF2/JAoJ4QkRa6VbyL78Eu9dv4
         4rUSape7SbHSTJZGEYirTWL3tJTVu5zQhIqB9hJ/kIOIjmogCkUy5HpCuxCqk8GDWumK
         KVqHmyYrw442sCQRYgtijnRS9ozjt3dupJHTimGJJ8RqSzL6M+Pv08M3PX400hr2XD5h
         dEeRFr00NdwIR42PkmsvdmWUxPomu3tL17CnX0F1NGUxuqmbapnxA/qTl3lrrUleYvJd
         EAKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556728; x=1799161528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=hGa4xmWHNutY9OM+fD3QL4ol17evjv7hJ15QpygM7h/z+UnJMa2jlnzC6Xu6/Zd98H
         OSNqye9b0Rv+eN7YbdAyV/+E4sRjldKsQy/cjsm1mrJjz2E47q2hsvAUuhIIizcAPain
         2JXaUrgwox3FNxtI2JPmj8+tnzIfjO/VfLLBRtqKyfLg9IjnFHyWBNkLVSWzs7emr4/P
         pXI3xfqqeD0Zdg6dQbZJLmeWVVQnZid6WEcHuY7pS9gFsBWaovtwZwcrmlcew+GYWaS0
         oq9Qg1uaifYq0Kj6zelm1bNOYWO1ti0oce53WMsnma9HCJq5H4SGD0V56XOzqEXMR4nt
         nCQA==
X-Forwarded-Encrypted: i=1; AL+hErHmiTo+GkKUghfaEM8teTdquW33LbB/3kwjq7cJATh4U/5Ausk1HzL+RDzmssSwUYZtFK5Prw==@lists.linux.dev
X-Gm-Message-State: AB4q+uELivLj0XkJ8DIF3mlOjAvRuUCzzgjwvm6BiCkv6L8fTTmvO1SF
	MavKvgClQi87mo/DXHLL+yOUcanFAk0vsb+P/x+BEcG841EXJBn4gKmlyUtgMw==
X-Gm-Gg: AZFdTZee1Ljpe97c8C4hDkw0t2abIMfjQbe3w/l5qnWbs6vcVMmYGGnylIukGJFK6wn
	bwpD4H3D8ldb41XuhymO9d8xsQJPdhaGoXUJ+oSLTfh9EgXTbfHjlRZ4r3kN+SY+Rg65ZiIKJwB
	v8fKBgSWBIpQ6uwlX/GL0OWn9hnxCHyva5ezQC9+6upRVCl1zknwSMSkUdeTfWJPTuRC+94ol1u
	jgaheroZX7jjK689aCgx0UG6Q0uosndzgvycyZ5L/cRoVwrW5NSaLUyd1nqDR7IlmHaaeMdgYI2
	ez47qj7UYlK3czMpNWU/SZhY48JCwjboGWdxpuEEJnsg6lTIjxrw0oUiRpNFof+G32Iq+UnzU5f
	ipnkB411ddCBf37yQlWp8+J1Rcmm0lO/7tJKgYii7hWFXVCpBuYJLLXqr2DIXgiJRdGVjX2xPLW
	jiXG/FhNEVOuei3MHB6lN47hiXBH5p692q//tNtyCW5CFxdZT4i6MKVkZJTBgbSrNAfjaVytg7B
	gM7DtMAvv8bIyxuPWnfA7RU7iqw0+nE0zncMqZDAah69zBSxnSvID/PeRfMis7N7K6bKAPS93UL
	yJHL14Zr7hz4AyslhHY1RPj2WHAi3U5fY9RoK2xZhVP32XBV6Sg=
X-Received: by 2002:a17:90b:3fcc:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3bbbb7c6b85mr17508176a91.63.1798556727839;
        Tue, 29 Dec 2026 07:05:27 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:27 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Frank Li <Frank.Li@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 04/29] dmaengine: apple-admac: use dmaengine BH callback
Date: Tue, 29 Dec 2026 07:03:36 -0800
Message-ID: <8b923b6044e7e870317f324dfa7a01ae0af59ea0.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/apple-admac.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/apple-admac.c b/drivers/dma/apple-admac.c
index 9a1c79c12268c..4a4ba4a3e7fee 100644
--- a/drivers/dma/apple-admac.c
+++ b/drivers/dma/apple-admac.c
@@ -97,7 +97,6 @@ struct admac_chan {
 	unsigned int no;
 	struct admac_data *host;
 	struct dma_chan chan;
-	struct tasklet_struct tasklet;
 
 	u32 carveout;
 
@@ -530,10 +529,7 @@ static int admac_terminate_all(struct dma_chan *chan)
 		list_add_tail(&adchan->current_tx->node, &adchan->to_free);
 		adchan->current_tx = NULL;
 	}
-	/*
-	 * Descriptors can only be freed after the tasklet
-	 * has been killed (in admac_synchronize).
-	 */
+	/* Descriptors are released once the BH is flushed in admac_synchronize */
 	list_splice_tail_init(&adchan->submitted, &adchan->to_free);
 	list_splice_tail_init(&adchan->issued, &adchan->to_free);
 	spin_unlock_irqrestore(&adchan->lock, flags);
@@ -552,7 +548,7 @@ static void admac_synchronize(struct dma_chan *chan)
 	list_splice_tail_init(&adchan->to_free, &head);
 	spin_unlock_irqrestore(&adchan->lock, flags);
 
-	tasklet_kill(&adchan->tasklet);
+	dmaengine_kill_bh(&adchan->chan);
 
 	list_for_each_entry_safe(adtx, _adtx, &head, node) {
 		list_del(&adtx->node);
@@ -671,7 +667,7 @@ static void admac_handle_status_desc_done(struct admac_data *ad, int channo)
 		tx->reclaimed_pos %= 2 * tx->buf_len;
 
 		admac_cyclic_write_desc(ad, channo, tx);
-		tasklet_schedule(&adchan->tasklet);
+		dmaengine_schedule_bh(&adchan->chan);
 	}
 	spin_unlock_irqrestore(&adchan->lock, flags);
 }
@@ -721,9 +717,9 @@ static irqreturn_t admac_interrupt(int irq, void *devid)
 	return IRQ_HANDLED;
 }
 
-static void admac_chan_tasklet(struct tasklet_struct *t)
+static void admac_chan_bh(struct dma_chan *chan)
 {
-	struct admac_chan *adchan = from_tasklet(adchan, t, tasklet);
+	struct admac_chan *adchan = to_admac_chan(chan);
 	struct admac_tx *adtx;
 	struct dmaengine_desc_callback cb;
 	struct dmaengine_result tx_result;
@@ -909,7 +905,7 @@ static int admac_probe(struct platform_device *pdev)
 		INIT_LIST_HEAD(&adchan->issued);
 		INIT_LIST_HEAD(&adchan->to_free);
 		list_add_tail(&adchan->chan.device_node, &dma->channels);
-		tasklet_setup(&adchan->tasklet, admac_chan_tasklet);
+		dmaengine_init_bh(&adchan->chan, admac_chan_bh);
 	}
 
 	err = reset_control_reset(ad->rstc);
-- 
2.43.0

