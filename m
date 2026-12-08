Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796727921;
	b=21wsMe01JuGci9RkCUuvbC5nlXLCORpLIXzBJblI8csInz4BuAsheogXSSBHjAInB+wg
	 M2bLEifinRGp78yrv/FHvz+CXhc0TGYUWoP2hOjh6JSi82hK5XMBrUPXHUzmb5WX+dt6N
	 rcQBcI1DLnpTnOI1i4Wo3yYa5XYs3IQ14TCWKrc7q4IGJyAYlmdbh8YqmD/i4FEYeCAeX
	 WqYbrSnhhvSgr7NuBtDn4knm6Cw/zREAH9ExmSYhrccayvGfmRbFLk2EOSCGzz2WeVTK1
	 Y16uTVQ4Ik9PkQ4GRGswMmgd7f/ZBDqCcrjyqUEKArJTQ+Gi6pViC3WBER3tnZlzvjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727921;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=saxMkI6ZgwpA9E2izqnPhDbxIi811WhbJtCYFH5A8wU=;
	b=3ZWuTGsUHwUWuVeJyKiW8Ci4HjAfJVKyXc2Hp1/48gmV+bjoK49XyIG3Zr2Qe5hXnc4q
	 1tzTx22LhUv9dviw5PJJwWm+ov8KAEmZMxwwWAcCnlIl8RYFcqmpXtZAowFv1u4lXxWKi
	 SXn0Jm6tKCRvdcmoNvRSA/mrUBucwd6dew3PYuBLTv+w3RSkJpYELrgBU97k0IjgXxPo6
	 NL77T2ZwgbzZcLm/95y2tltHY2Ebz3Gg9VDzPSKVInww2/2mrkMu4zErfCkGaT3jpOOK2
	 meakp+gKOK0OjOLzYnxqKFSS3N1w6SubSRGeixn6cclL0dhCUbBxzNllOVqU7pX8jcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ki1QwJ7H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC30606A336;
	Tue,  8 Dec 2026 11:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ki1QwJ7H
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796727921;
	b=chcxJQazKJOxBqW+hje2/SCpo3EZSMqG2eG1rrjJdEcXDXZWnln8V2nEZUX/8ZqR/W5f
	 PODwISOAiku9g0KPBNnrOjuavGHR7Uquwj5soU53pRjumvk5QX3Ris5iWf/IUvcdnB6Kk
	 HB+YdvGYsXyqAf+8TIJjb7jDwed4YnzfvLPSPzrxqYKgFDG5qNCV2/cAJ7pM/NqlTILJl
	 0ZC5Ii/0R45ScqPkwYFjYTOkYsY6v3mh2c/JnfnTg988VpNRkFL1aZk8FWf084FIMS+1D
	 T3vZIY5YKgSVnTlO3MO7pD+ta1P+peclQ+aQd3+9IuGgElovw55UQGJsmqwQ7bsLAmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796727921;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=saxMkI6ZgwpA9E2izqnPhDbxIi811WhbJtCYFH5A8wU=;
	b=V2wSPAAgwW5d1bbGuIQ7sOx2Vz5I6nAocQbwp8R/YZFVKJX+v26PGoB3ZbY7F1q4NUwl
	 p3AbxHtH3HNcjeqGKZAtBnbdKZS+CSCdtcn/1jEOLz1CF5jT+BzuKPTdR5SDb6Lp+LerY
	 543rb/dj6m0EFyRyp9RnzRoLopoZemaTRye4j7Fj+l8ZyvvPzVC5eqYp23UN3eco40kpV
	 tv/iu9hVDP4S2pqnQyigNx1iythWqbDf3KhcHw8L3zr8zDN+pDlsVBQxGOmYvuoKRmh13
	 YyuPHzvtyeZ0xqGgAEMgDRQYO7AHBWqMbWsbJteI0stdU7SPxuUKNxTTk6kJ/VIUpLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D3DF91F00A04;
	Tue,  8 Dec 2026 11:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727921;
	bh=saxMkI6ZgwpA9E2izqnPhDbxIi811WhbJtCYFH5A8wU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ki1QwJ7HQneYaxmHeMxhRxRNuMSSk7IZ/DkvgVsuyj+Wn1jgjKGTXjtPe3U1qlt5s
	 vj/CZDd/RbWbIzQZdMSRRB+pxA+kWB+DtVCKXpnf6FjmsXtWYzqBvsvCI6VPd5pEcZ
	 VbXVGLSTmNBt4hHUmOYYgDN5tTBTbl2D8UF7Tqdehiuww3spd2SP/uFeETlb9ckG0L
	 mT3z5DWq3jgexQOW1MojAlDTdSjX0k/Df1zC2/JJm0auVZ/sNsbiuWH6WOvmCzFv5C
	 9UsAq+/vhe2awCDBz5oUoiUL2biPw6iUUVlKa5VfCazRS+PegtWOkq31BUlDIZPESR
	 7olwKW4Hnh9lQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 60759512CB;
	Tue,  8 Dec 2026 11:05:20 +0000 (UTC)
From: Michael Reeves via B4 Relay <devnull+michael.reeves077.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 11:05:17 +0000
Subject: [PATCH wireless-next v2 1/4] wifi: brcmfmac: Add support for 6 GHz
 chanspecs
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
Message-Id: <20261208-6ghz-v2-1-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-0-0b38e2811716@gmail.com>
In-Reply-To: <20261208-6ghz-v2-0-0b38e2811716@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: asahi@lists.linux.dev, linux-wireless@vger.kernel.org, 
 brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, 
 linux-kernel@vger.kernel.org, Michael Reeves <michael.reeves077@gmail.com>, 
 Daniel Berlin <dberlin@dberlin.org>, Yureka Lilian <yureka@cyberchaos.dev>, 
 Neal Gompa <neal@gompa.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727918; l=5624;
 i=michael.reeves077@gmail.com; s=20261107; h=from:subject:message-id;
 bh=Khp/bETI0w6w7W2yZIfX5iy1GzFHLHMEZ+fiXTjMzuw=;
 b=hXncc3hX61VzNKabrrVHxRIJOZGQCuPg8ir92tXhp1+7G2hc0CDI5BydqIUKW56wYxwRt8dZP
 S4GQskbdnG4DThytsVbxECfZ5VnSD996Gq88pLqjvnfvhiiMWF3u6xv
X-Developer-Key: i=michael.reeves077@gmail.com; a=ed25519;
 pk=ykwkLcuByJYb/cdLc2UuoYP03pIzwrscEZg30+4tJL8=
X-Endpoint-Received: by B4 Relay for michael.reeves077@gmail.com/20261107
 with auth_id=1442
X-Original-From: Michael Reeves <michael.reeves077@gmail.com>
Reply-To: michael.reeves077@gmail.com

From: Daniel Berlin <dberlin@dberlin.org>

Although the AC chanspec format defines a band value for 6 GHz, the
driver currently neither encodes nor decodes it.

Extend the chanspec encoder and decoder to support the 6 GHz band,
replacing the obsolete and unused 3 GHz definition. Populate the band
when converting cfg80211 channels to chanspecs.

Additionally, initialise channel structures prior to encoding in the P2P
path, as the encoder now requires a valid band field.

Tested-by: Yureka Lilian <yureka@cyberchaos.dev>
Reviewed-by: Neal Gompa <neal@gompa.dev>
Signed-off-by: Daniel Berlin <dberlin@dberlin.org>
Co-developed-by: Michael Reeves <michael.reeves077@gmail.com>
Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/cfg80211.c         | 28 +++++++++++++---------
 .../net/wireless/broadcom/brcm80211/brcmfmac/p2p.c |  6 ++---
 .../net/wireless/broadcom/brcm80211/brcmutil/d11.c |  7 +++++-
 .../broadcom/brcm80211/include/brcmu_d11.h         |  3 ++-
 4 files changed, 28 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 57689026525e..6368a73adbbc 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -327,6 +327,21 @@ static u8 nl80211_band_to_fwil(enum nl80211_band band)
 	return 0;
 }
 
+static u8 nl80211_band_to_chanspec_band(enum nl80211_band band)
+{
+	switch (band) {
+	case NL80211_BAND_2GHZ:
+		return BRCMU_CHAN_BAND_2G;
+	case NL80211_BAND_5GHZ:
+		return BRCMU_CHAN_BAND_5G;
+	case NL80211_BAND_6GHZ:
+		return BRCMU_CHAN_BAND_6G;
+	default:
+		WARN_ON_ONCE(1);
+		return BRCMU_CHAN_BAND_2G;
+	}
+}
+
 static u16 chandef_to_chanspec(struct brcmu_d11inf *d11inf,
 			       struct cfg80211_chan_def *ch)
 {
@@ -386,17 +401,7 @@ static u16 chandef_to_chanspec(struct brcmu_d11inf *d11inf,
 	default:
 		WARN_ON_ONCE(1);
 	}
-	switch (ch->chan->band) {
-	case NL80211_BAND_2GHZ:
-		ch_inf.band = BRCMU_CHAN_BAND_2G;
-		break;
-	case NL80211_BAND_5GHZ:
-		ch_inf.band = BRCMU_CHAN_BAND_5G;
-		break;
-	case NL80211_BAND_60GHZ:
-	default:
-		WARN_ON_ONCE(1);
-	}
+	ch_inf.band = nl80211_band_to_chanspec_band(ch->chan->band);
 	d11inf->encchspec(&ch_inf);
 
 	brcmf_dbg(TRACE, "chanspec: 0x%x\n", ch_inf.chspec);
@@ -410,6 +415,7 @@ u16 channel_to_chanspec(struct brcmu_d11inf *d11inf,
 
 	ch_inf.chnum = ieee80211_frequency_to_channel(ch->center_freq);
 	ch_inf.bw = BRCMU_CHAN_BW_20;
+	ch_inf.band = nl80211_band_to_chanspec_band(ch->band);
 	d11inf->encchspec(&ch_inf);
 
 	return ch_inf.chspec;
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
index e6f73188d42d..2dfa7b32bdce 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
@@ -957,7 +957,7 @@ brcmf_p2p_discover_listen(struct brcmf_p2p_info *p2p, u16 channel, u32 duration)
 {
 	struct brcmf_pub *drvr = p2p->cfg->pub;
 	struct brcmf_cfg80211_vif *vif;
-	struct brcmu_chan ch;
+	struct brcmu_chan ch = {};
 	s32 err = 0;
 
 	vif = p2p->bss_idx[P2PAPI_BSSCFG_DEVICE].vif;
@@ -1091,7 +1091,7 @@ static s32 brcmf_p2p_act_frm_search(struct brcmf_p2p_info *p2p, u16 channel)
 	u32 channel_cnt;
 	u16 *default_chan_list;
 	u32 i;
-	struct brcmu_chan ch;
+	struct brcmu_chan ch = {};
 
 	brcmf_dbg(TRACE, "Enter\n");
 
@@ -2029,7 +2029,7 @@ static void brcmf_p2p_get_current_chanspec(struct brcmf_p2p_info *p2p,
 {
 	struct brcmf_if *ifp;
 	u8 mac_addr[ETH_ALEN];
-	struct brcmu_chan ch;
+	struct brcmu_chan ch = {};
 	struct brcmf_bss_info_le *bi;
 	u8 *buf;
 
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmutil/d11.c b/drivers/net/wireless/broadcom/brcm80211/brcmutil/d11.c
index 1e2b1e487eb7..6cd43920fe67 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmutil/d11.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmutil/d11.c
@@ -87,7 +87,9 @@ static void brcmu_d11ac_encchspec(struct brcmu_chan *ch)
 			0, d11ac_bw(ch->bw));
 
 	ch->chspec &= ~BRCMU_CHSPEC_D11AC_BND_MASK;
-	if (ch->chnum <= CH_MAX_2G_CHANNEL)
+	if (ch->band == BRCMU_CHAN_BAND_6G)
+		ch->chspec |= BRCMU_CHSPEC_D11AC_BND_6G;
+	else if (ch->chnum <= CH_MAX_2G_CHANNEL)
 		ch->chspec |= BRCMU_CHSPEC_D11AC_BND_2G;
 	else
 		ch->chspec |= BRCMU_CHSPEC_D11AC_BND_5G;
@@ -222,6 +224,9 @@ static void brcmu_d11ac_decchspec(struct brcmu_chan *ch)
 	}
 
 	switch (ch->chspec & BRCMU_CHSPEC_D11AC_BND_MASK) {
+	case BRCMU_CHSPEC_D11AC_BND_6G:
+		ch->band = BRCMU_CHAN_BAND_6G;
+		break;
 	case BRCMU_CHSPEC_D11AC_BND_5G:
 		ch->band = BRCMU_CHAN_BAND_5G;
 		break;
diff --git a/drivers/net/wireless/broadcom/brcm80211/include/brcmu_d11.h b/drivers/net/wireless/broadcom/brcm80211/include/brcmu_d11.h
index f6344023855c..aae75329e266 100644
--- a/drivers/net/wireless/broadcom/brcm80211/include/brcmu_d11.h
+++ b/drivers/net/wireless/broadcom/brcm80211/include/brcmu_d11.h
@@ -81,12 +81,13 @@
 #define BRCMU_CHSPEC_D11AC_BND_MASK	0xc000
 #define BRCMU_CHSPEC_D11AC_BND_SHIFT	14
 #define  BRCMU_CHSPEC_D11AC_BND_2G	0x0000
-#define  BRCMU_CHSPEC_D11AC_BND_3G	0x4000
+#define  BRCMU_CHSPEC_D11AC_BND_6G	0x4000
 #define  BRCMU_CHSPEC_D11AC_BND_4G	0x8000
 #define  BRCMU_CHSPEC_D11AC_BND_5G	0xc000
 
 #define BRCMU_CHAN_BAND_2G		0
 #define BRCMU_CHAN_BAND_5G		1
+#define BRCMU_CHAN_BAND_6G		2
 
 enum brcmu_chan_bw {
 	BRCMU_CHAN_BW_20,

-- 
2.56.0


