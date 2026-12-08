Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743297;
	b=Cuvi88edE3TpkTES+G9Ai7GE5T5+Dct8zytHQhkhynXqHTL5j2YAI9eeaAK8JdBi2pRq
	 sLRq1YILFbMPTxe1cvaOlBhr8mz7n6pir6Cq/nYM5gsClB/cTlYkFqkLqTctzIT4WeZ4N
	 kD4Pax1csrRApd170ctZFxTwORGmPXdaP0bnzJEJrsiAQeATs3NWUjK1CKhjr9krPVQDM
	 ShsHO8NBkmhT/JELfHxO2jRG9vIFHpEaVXfN3aKYPMe5wPfZ3PReNiYScpuhf5wxZl5Hi
	 fSKDwGy53uoOCPzbRGtJBSDwrbnxQ2vTaWa2hutuR5gxyR9NIzw5ZJmaBjIBTtmcqDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
	b=WIpMkf7lt1y99oU/ta7bsCNekhplzOxtgjZMkkau+QqNx5qVSTxE+eu8U1ZYjLueMRD0
	 7mlteUD9a8quVDlJ/R/r76wSMqg6IGsDryK8nj/cPiY5Y/VpEiM1bQVzfsEzW9IusGgb2
	 B9HB9vSIIQrxjzmOAdvleoKb2KJf0JIigEO5ZqyTD7eppo2qbL6vowXF1qeZ+SpZDnrxD
	 Ltu/e0+SgCiQsXa6Kxw+QvwQzEK7V/IpfgCFIrJMlbAvE1UIW4hprxcmM3IYcDDVgz0h4
	 AdltPryAyIpXD8/ZrhHLQi/7A22X5mpoiyvmbzgt6sjQFn43JSrLLJXOOYUw3zDPm+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=In3nircg;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139A9606A333
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 15:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139A9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=In3nircg
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so2367198a91.2
        for <asahi@lists.linux.dev>; Tue, 08 Dec 2026 07:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743295; x=1797348095; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=In3nircggA82GAExw1bp2l8yBJhztoGn/7qBYYn4Qc1KQObIIQKtSAWHrbh0ub9BRr
         630j0FAJyMEuUTQoXJhzppg6MlMJ/YlUVNUSxi5fG0BwoO4MIY5zeWwFfDwVtj+DuUUA
         uP4/S0/K5sDYO1McJlmcAT9tpgiOzwtB0cDKv4yxZZw5qQrjAGLJa0oJa5prww+k4sUp
         tH3gzB3KBuMigATUvdkrlngbnGJF0ggUddECZBNH5hfs8nlDvTsBJj/k5TR179qBDjgW
         8foN7cdgf5paeSOk4m37EnX+tNPe6yOhmXt6FM2Tx+OREIftx7J4Pa/TPozn3PzZ45WF
         /b0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743295; x=1797348095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=voVqA94qZRezKHdsFOZYPB//9ewnAmf1zgP/rGnd7PwvtjgDAAmt4MNTSYf5i6oENr
         moj+tLFX42yEj18FS7kTT2O1Z6A6hhhqV2AtTaFu4psyP5Z6olVW2XkXh/g+rkN+DJnj
         LCof+iP+zkZIx76TKmqZBotFr/L/bZ4ssFrCY+GRy5ZmZ0oDzMGsfrjUfcacwA7k7fuz
         O/YjTBIk53Y049gKpCCBNa8Bk0/kF9KsULcrrOYYfSsX9sr+m8efwmmOpgEZtUAxhNFb
         ID1F3m3ldGMDBf1zHxYWD5fIlZXQDbFx5Qwc14hkPhy204LlErBSBk8CHxr8Kf0K8dmm
         44Kw==
X-Forwarded-Encrypted: i=1; AL+hErGhdoR5ii/e9lwaKgPLkIwiRA51WOvILDVXlyBsKqVw/CYrOZ8xmI+JmVDgK0S93Q94Wb5RAw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHhEWc0TE/nokpV2Jks/8ZYbRm239m/LFCuJxPZ7Zh5B0heJY3S
	i1na5/Y6/cDU0OWQGFtSPJHIbHpE+oR8nxVIuhWt5cVlfjGbHxlBN5U4
X-Gm-Gg: AZFdTZdkut3nM7Mtt8B/AzbNYnThL6/wEDso80UYaWfYRg76tkfbfqRy0NcU1oykYSI
	EMIcLejeLLQGeaa52gdBGXj9+lRzeHN0nntSTxr7Dql20CgqttwZobC0Y3keJAnCgrBp9F+d8/K
	J9JAJGxEj5EF8VE63Xg3NI74JUZk1h/Zy8SFOAoSerFXsEFox0zZvnCx9eO7UJ0OMaUpnnQXgKu
	LCmIQnOtwSzOzSB7zI2SmKQkts6n1G7+69Usuvbh2YORZVFR3q9B7s4K3k9kdBwe3JhbluE8UFk
	8qKMe2gxdV/+jWhMCrC0Nj3QH1sUep1I1oF77FdmT+zL3TcBd6ctdNn5NMjZdIgEMaFGKlsxi+p
	GFlVNJ/geCE2HAroPbEf6jVU7iWG0iKdNrym7XRT4QIQ28u3IQV/yF0XXbrdv08vkWcaKbpk4Jx
	YAFvNZ1qFIaHy0YMKkWJheMurPZMOVbaktgtp0qjOMv2EciIjGEtScuaPvhNl4eJ70vvGSTBTYg
	z8HvVIJMXr+q5XEterl5A9jRJnOkF+djpuSM6SzELcGP3rPcb4tXGfgLF04Vne9JG5zt2mbiEEc
	nxm6WcK7hUXCY9FAeb3tWRn7sYU6AtE=
X-Received: by 2002:a17:90b:2ec8:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b5e063977fmr10859053a91.40.1796743295246;
        Tue, 08 Dec 2026 07:21:35 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:34 -0800 (PST)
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
Subject: [PATCH v5 04/30] dmaengine: apple-admac: use dmaengine BH callback
Date: Tue,  8 Dec 2026 07:19:21 -0800
Message-ID: <757440f127678a0434fcacc3fa35c590a34b3186.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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

