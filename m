Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796727922;
	b=k82+cwS539P7y1Y5spwvjYPLW4iCLW3oavWaEw5sbEGnTtjcIGf1vM97EIFwTlT8axXO
	 mhwi9tqdQ0esZ7bYrs7QRb3WdgA7lTdC0tVL5NWo404YK8twfELM6ZnJMjI0Mt2ny6+dS
	 7NvRTsPZRWVrGZH+ENpEKEv2As5xmzTXz7gIhnrhin8IOBceGyottUNaTMnWAR0JXQjEa
	 8q1eiPs1KU3OtXgQ3zxAMG27EsUYz/jfSRxV6r2A0wd+O5LNRtVoh6jmqBc4WM0HeDwYD
	 triWgSz+0+AfhVcAtMpV862vJtlbpYaENZ4ktkDdyznqmFNu+KZG83EFpvG+FjGAfNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727922;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8mo1VXAnpZBoo0/UJlaxuYeOX4hQnp0ajlgFx8SsB38=;
	b=ruH3CjOe6IRyUN4XLiodbg4ThN0OOriGI32jiFvzwrZ5svXoIlQ0IjAswDm1a8Sy3RJW
	 RQY2DA4STLlAGx3Vkw33l93rYLvUcMxRf1kwNlVImjav6BovPGnVGKomA5uJlLm72t5JC
	 NvG+FnTJLVvBDlrMm9RHCp2uBVJ2463vhXiYmcgHIvfkS/39+AuZCwazWyVEV8pX0LpuH
	 f8WBQzYXQZ07Z41boUaKkhWhCN/cp/2kloYMhOFbsH+3jTnX32PSbu4ko+ZdC0ZOc5U3z
	 7Pu6WX8XVl8i1ETwHIwC/P5d932eekx+UyWY+lcjPXSHnu9/Jj/ayO5iLvnqnurzqoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNP7G36D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C534A606A697;
	Tue,  8 Dec 2026 11:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNP7G36D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796727922;
	b=RLnxQ8B9wCnPn90j+pl49WDH+ZGKusGOXbDsOEgncCpDZmhFQRMciQJ0fduYyHRMh3mW
	 7unEHeyoPYVVAEy7HCYI3rqN9Jfp6oLEXRPAhpCKUtsz7fFbBDGTkd1x//bv386D3cmd8
	 MXm6GeM+B2UY+QpvPtYjGgqqqmnkWaqX+n1XkFBppVyg6XRpzI79jGfDeoGmlPCkpLQZa
	 LNn2UUC6JOK7wwQ3QR/k3SDqCQOslS6YMNpd3OfwN+G64fFtJ7JxJWjoCv2tonWyUV3Qk
	 susiFJjyqx0EeGP0EGn6zkpzM3iXCixm3+1p0FZD7aN2IF3s7ivMtaPxnOL38k/tPHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796727922;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8mo1VXAnpZBoo0/UJlaxuYeOX4hQnp0ajlgFx8SsB38=;
	b=HlVx5f3Q1nSmCiJaNViMgBcPWv5DSvIV/Zp3drL9gn1sISKekjVqUzeI6yUAHhR84lYX
	 SmSNxsyodgJer0dVqDB9tqAgNSqQLebyy8jqiztIeZGTrynLNh9ZGZAPAFVHOMGRvgqvd
	 BOSPui8Zu06y28JK64VKOVqP+dms5z93altDPoP4n2D7+c3YQGh0uS/vTyCKmoWWK6iaT
	 K6GgpesfBwaa3Tb0u5Nbch+dJ9+14pf3jIl1KU2fG/M/XsokZpFnMovAaTzbSrEwkOdm4
	 LRFatqWjQ8V/+9DygxPdo/HDe90k218WxwtxzEqAXPGTOIDjWf1pj3uPpaLbWAvJzxg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A6D41F00A06;
	Tue,  8 Dec 2026 11:05:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727922;
	bh=8mo1VXAnpZBoo0/UJlaxuYeOX4hQnp0ajlgFx8SsB38=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hNP7G36DR/eevNrSpe9macEq+ZT4w4Bc7HIBRYh4tJn5sqZ3GyY9Rrh8JjEAEuFt7
	 /tr+CUcHSsE/1d/BJ78qwwm4M15Wcp1DwSMhIPCG9W93lvKWJ8WOEJByNvbdSTJ4db
	 8uoLFr7FnSIJF0kabSTFi4lPWvwn9Uw1PX3CzNgjkY3VIo7MYLMWPLVeu3pDC6AT6e
	 MWfnL8AK9JTPzD1kjKt5m0/sbqaLjhb9bAnS+H8o79wPSdgIFBbqg9/o+XFrSw0vA4
	 8oKSBt8Ynh9pAI9xyoNaVH4RUGQv7/1EybdaA39jWhY/r2VDpwpektbItP1Pbo56FO
	 oAMslIV+Rcvow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A6A0512D3;
	Tue,  8 Dec 2026 11:05:20 +0000 (UTC)
From: Michael Reeves via B4 Relay <devnull+michael.reeves077.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 11:05:18 +0000
Subject: [PATCH wireless-next v2 2/4] wifi: brcmfmac: Advertise HE
 capabilities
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
Message-Id: <20261208-6ghz-v2-2-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-0-0b38e2811716@gmail.com>
In-Reply-To: <20261208-6ghz-v2-0-0b38e2811716@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: asahi@lists.linux.dev, linux-wireless@vger.kernel.org, 
 brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, 
 linux-kernel@vger.kernel.org, Michael Reeves <michael.reeves077@gmail.com>, 
 Yureka Lilian <yureka@cyberchaos.dev>, Daniel Berlin <dberlin@dberlin.org>, 
 Neal Gompa <neal@gompa.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727918; l=11168;
 i=michael.reeves077@gmail.com; s=20261107; h=from:subject:message-id;
 bh=pqoseRxvmlxxWzdzXqMCN2ATrc8lsRvLM3PxEcOPQP0=;
 b=88UOzaWL3fxqJokUOHQuiyLpV9OHvpjS9gb2twy0HVxWI5HDZTYY6EjQZy1OszfGNgnTQgdpg
 LC5Ig3kOwhLDQRxYwzsr5c6rKExm4d1DtMyJsP+NV6JnI4d2d3G/wVy
X-Developer-Key: i=michael.reeves077@gmail.com; a=ed25519;
 pk=ykwkLcuByJYb/cdLc2UuoYP03pIzwrscEZg30+4tJL8=
X-Endpoint-Received: by B4 Relay for michael.reeves077@gmail.com/20261107
 with auth_id=1442
X-Original-From: Michael Reeves <michael.reeves077@gmail.com>
Reply-To: michael.reeves077@gmail.com
Content-Transfer-Encoding: 7bit

From: Michael Reeves <michael.reeves077@gmail.com>

The driver currently does not report HE (802.11ax) capabilities, which
are mandatory in cfg80211 for 6 GHz band operation.

Advertise HE capabilities for the station interface type when firmware
indicates HE support, deriving bandwidth and MCS capabilities from the
firmware limits and spatial chain count.

Split band capability setup from channel construction so capabilities
are populated before wiphy_register() for cfg80211 validation, while
keeping channel setup afterward so channel orig_flags remain intact.

Tested-by: Yureka Lilian <yureka@cyberchaos.dev>
Co-developed-by: Daniel Berlin <dberlin@dberlin.org>
Signed-off-by: Daniel Berlin <dberlin@dberlin.org>
Reviewed-by: Neal Gompa <neal@gompa.dev>
Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/cfg80211.c         | 170 +++++++++++++++++++--
 .../broadcom/brcm80211/brcmfmac/cfg80211.h         |   2 +
 .../broadcom/brcm80211/brcmfmac/fwil_types.h       |   3 +
 3 files changed, 164 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 6368a73adbbc..6c78d190d8ba 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -7455,7 +7455,7 @@ static void brcmf_update_ht_cap(struct ieee80211_supported_band *band,
 	band->ht_cap.mcs.tx_params = IEEE80211_HT_MCS_TX_DEFINED;
 }
 
-static __le16 brcmf_get_mcs_map(u32 nchain, enum ieee80211_vht_mcs_support supp)
+static __le16 brcmf_get_mcs_map(u32 nchain, int supp)
 {
 	u16 mcs_map;
 	int i;
@@ -7508,14 +7508,128 @@ static void brcmf_update_vht_cap(struct ieee80211_supported_band *band,
 	}
 }
 
-static int brcmf_setup_wiphybands(struct brcmf_cfg80211_info *cfg)
+static u8 brcmf_he_phy_cap0(struct ieee80211_supported_band *band, u32 bw_cap[])
+{
+	u8 cap = 0;
+
+	if (band->band == NL80211_BAND_2GHZ) {
+		if (!(band->ht_cap.cap & IEEE80211_HT_CAP_SUP_WIDTH_20_40))
+			return 0;
+		return IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_40MHZ_IN_2G;
+	}
+
+	if (bw_cap[band->band] & WLC_BW_80MHZ_BIT)
+		cap |=
+		   IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_40MHZ_80MHZ_IN_5G;
+	if (bw_cap[band->band] & WLC_BW_160MHZ_BIT)
+		cap |= IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_160MHZ_IN_5G;
+
+	return cap;
+}
+
+static void brcmf_update_he_cap(struct ieee80211_supported_band *band,
+				struct ieee80211_sband_iftype_data *data,
+				u32 bw_cap[], u32 nchain)
+{
+	struct ieee80211_sta_he_cap *he_cap = &data->he_cap;
+	struct ieee80211_he_cap_elem *elem = &he_cap->he_cap_elem;
+	struct ieee80211_he_mcs_nss_supp *mcs = &he_cap->he_mcs_nss_supp;
+	__le16 mcs_map = brcmf_get_mcs_map(nchain,
+					   IEEE80211_HE_MCS_SUPPORT_0_11);
+	bool bw160 = bw_cap[band->band] & WLC_BW_160MHZ_BIT;
+
+	memset(data, 0, sizeof(*data));
+	data->types_mask = BIT(NL80211_IFTYPE_STATION);
+	he_cap->has_he = true;
+
+	elem->mac_cap_info[0] = IEEE80211_HE_MAC_CAP0_HTC_HE |
+				IEEE80211_HE_MAC_CAP0_TWT_REQ |
+				IEEE80211_HE_MAC_CAP0_TWT_RES;
+	elem->mac_cap_info[1] = IEEE80211_HE_MAC_CAP1_TF_MAC_PAD_DUR_16US;
+	elem->mac_cap_info[2] = IEEE80211_HE_MAC_CAP2_BSR |
+				IEEE80211_HE_MAC_CAP2_BCAST_TWT;
+	elem->mac_cap_info[3] = IEEE80211_HE_MAC_CAP3_OMI_CONTROL |
+				IEEE80211_HE_MAC_CAP3_MAX_AMPDU_LEN_EXP_EXT_1 |
+				IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED;
+	elem->mac_cap_info[4] = IEEE80211_HE_MAC_CAP4_AMSDU_IN_AMPDU;
+
+	elem->phy_cap_info[0] |= brcmf_he_phy_cap0(band, bw_cap);
+	if (band->band == NL80211_BAND_2GHZ) {
+		elem->phy_cap_info[8] |=
+			IEEE80211_HE_PHY_CAP8_20MHZ_IN_40MHZ_HE_PPDU_IN_2G;
+	} else if (bw160) {
+		elem->phy_cap_info[8] |=
+			IEEE80211_HE_PHY_CAP8_20MHZ_IN_160MHZ_HE_PPDU |
+			IEEE80211_HE_PHY_CAP8_80MHZ_IN_160MHZ_HE_PPDU;
+	}
+	elem->phy_cap_info[1] = IEEE80211_HE_PHY_CAP1_LDPC_CODING_IN_PAYLOAD;
+	elem->phy_cap_info[2] = IEEE80211_HE_PHY_CAP2_NDP_4x_LTF_AND_3_2US |
+				IEEE80211_HE_PHY_CAP2_UL_MU_FULL_MU_MIMO |
+				IEEE80211_HE_PHY_CAP2_UL_MU_PARTIAL_MU_MIMO;
+	elem->phy_cap_info[3] = IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_TX_QPSK |
+				IEEE80211_HE_PHY_CAP3_DCM_MAX_TX_NSS_2 |
+				IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_RX_16_QAM |
+				IEEE80211_HE_PHY_CAP3_SU_BEAMFORMER;
+	elem->phy_cap_info[4] =
+		IEEE80211_HE_PHY_CAP4_SU_BEAMFORMEE |
+		IEEE80211_HE_PHY_CAP4_BEAMFORMEE_MAX_STS_ABOVE_80MHZ_4 |
+		IEEE80211_HE_PHY_CAP4_BEAMFORMEE_MAX_STS_UNDER_80MHZ_8;
+	elem->phy_cap_info[5] =
+		IEEE80211_HE_PHY_CAP5_NG16_SU_FEEDBACK |
+		IEEE80211_HE_PHY_CAP5_NG16_MU_FEEDBACK |
+		IEEE80211_HE_PHY_CAP5_BEAMFORMEE_NUM_SND_DIM_UNDER_80MHZ_2;
+	elem->phy_cap_info[6] =
+		IEEE80211_HE_PHY_CAP6_CODEBOOK_SIZE_42_SU |
+		IEEE80211_HE_PHY_CAP6_CODEBOOK_SIZE_75_MU |
+		IEEE80211_HE_PHY_CAP6_TRIG_SU_BEAMFORMING_FB |
+		IEEE80211_HE_PHY_CAP6_TRIG_MU_BEAMFORMING_PARTIAL_BW_FB |
+		IEEE80211_HE_PHY_CAP6_TRIG_CQI_FB |
+		IEEE80211_HE_PHY_CAP6_PARTIAL_BW_EXT_RANGE;
+	elem->phy_cap_info[7] =
+		IEEE80211_HE_PHY_CAP7_HE_SU_MU_PPDU_4XLTF_AND_08_US_GI |
+		IEEE80211_HE_PHY_CAP7_MAX_NC_1;
+	elem->phy_cap_info[8] |=
+		IEEE80211_HE_PHY_CAP8_HE_ER_SU_PPDU_4XLTF_AND_08_US_GI;
+	elem->phy_cap_info[9] =
+		IEEE80211_HE_PHY_CAP9_TX_1024_QAM_LESS_THAN_242_TONE_RU |
+		IEEE80211_HE_PHY_CAP9_RX_1024_QAM_LESS_THAN_242_TONE_RU |
+		IEEE80211_HE_PHY_CAP9_RX_FULL_BW_SU_USING_MU_WITH_COMP_SIGB |
+		IEEE80211_HE_PHY_CAP9_RX_FULL_BW_SU_USING_MU_WITH_NON_COMP_SIGB;
+
+	mcs->rx_mcs_80 = mcs_map;
+	mcs->tx_mcs_80 = mcs_map;
+	mcs->rx_mcs_80p80 = cpu_to_le16(0xffff);
+	mcs->tx_mcs_80p80 = cpu_to_le16(0xffff);
+	if (bw160) {
+		mcs->rx_mcs_160 = mcs_map;
+		mcs->tx_mcs_160 = mcs_map;
+	} else {
+		mcs->rx_mcs_160 = cpu_to_le16(0xffff);
+		mcs->tx_mcs_160 = cpu_to_le16(0xffff);
+	}
+
+	_ieee80211_set_sband_iftype_data(band, data, 1);
+}
+
+static bool brcmf_he_enabled(struct brcmf_if *ifp)
+{
+	u8 enable = 0;
+
+	if (brcmf_fil_xtlv_data_get(ifp, "he", BRCMF_HE_CMD_ENABLE,
+				    &enable, sizeof(enable)))
+		return false;
+
+	return enable;
+}
+
+static int brcmf_setup_wiphy_caps(struct brcmf_cfg80211_info *cfg,
+				  u32 bw_cap[])
 {
 	struct brcmf_pub *drvr = cfg->pub;
 	struct brcmf_if *ifp = brcmf_get_ifp(drvr, 0);
 	struct wiphy *wiphy = cfg_to_wiphy(cfg);
 	u32 nmode;
 	u32 vhtmode = 0;
-	u32 bw_cap[2] = { WLC_BW_20MHZ_BIT, WLC_BW_20MHZ_BIT };
 	u32 rxchain;
 	u32 nchain;
 	int err;
@@ -7524,8 +7638,10 @@ static int brcmf_setup_wiphybands(struct brcmf_cfg80211_info *cfg)
 	u32 txstreams = 0;
 	u32 txbf_bfe_cap = 0;
 	u32 txbf_bfr_cap = 0;
+	bool he_enable;
 
 	(void)brcmf_fil_iovar_int_get(ifp, "vhtmode", &vhtmode);
+	he_enable = brcmf_he_enabled(ifp);
 	err = brcmf_fil_iovar_int_get(ifp, "nmode", &nmode);
 	if (err) {
 		bphy_err(drvr, "nmode error (%d)\n", err);
@@ -7551,12 +7667,6 @@ static int brcmf_setup_wiphybands(struct brcmf_cfg80211_info *cfg)
 	}
 	brcmf_dbg(INFO, "nchain=%d\n", nchain);
 
-	err = brcmf_construct_chaninfo(cfg, bw_cap);
-	if (err) {
-		bphy_err(drvr, "brcmf_construct_chaninfo failed (%d)\n", err);
-		return err;
-	}
-
 	if (vhtmode) {
 		(void)brcmf_fil_iovar_int_get(ifp, "txstreams", &txstreams);
 		(void)brcmf_fil_iovar_int_get(ifp, "txbf_bfe_cap",
@@ -7575,6 +7685,28 @@ static int brcmf_setup_wiphybands(struct brcmf_cfg80211_info *cfg)
 		if (vhtmode)
 			brcmf_update_vht_cap(band, bw_cap, nchain, txstreams,
 					     txbf_bfe_cap, txbf_bfr_cap);
+		if (he_enable)
+			brcmf_update_he_cap(band, &cfg->he_iftype_data[i],
+					    bw_cap, nchain);
+	}
+
+	return 0;
+}
+
+static int brcmf_setup_wiphybands(struct brcmf_cfg80211_info *cfg)
+{
+	struct brcmf_pub *drvr = cfg->pub;
+	u32 bw_cap[2] = { WLC_BW_20MHZ_BIT, WLC_BW_20MHZ_BIT };
+	int err;
+
+	err = brcmf_setup_wiphy_caps(cfg, bw_cap);
+	if (err)
+		return err;
+
+	err = brcmf_construct_chaninfo(cfg, bw_cap);
+	if (err) {
+		bphy_err(drvr, "brcmf_construct_chaninfo failed (%d)\n", err);
+		return err;
 	}
 
 	return 0;
@@ -8529,6 +8661,7 @@ struct brcmf_cfg80211_info *brcmf_cfg80211_attach(struct brcmf_pub *drvr,
 	s32 err = 0;
 	s32 io_type;
 	u16 *cap = NULL;
+	u32 bw_cap[2] = { WLC_BW_20MHZ_BIT, WLC_BW_20MHZ_BIT };
 
 	if (!ndev) {
 		bphy_err(drvr, "ndev is invalid\n");
@@ -8602,15 +8735,22 @@ struct brcmf_cfg80211_info *brcmf_cfg80211_attach(struct brcmf_pub *drvr,
 	if (brcmf_feat_is_enabled(ifp, BRCMF_FEAT_DUMP_OBSS))
 		ops->dump_survey = brcmf_cfg80211_dump_survey;
 
+	/* cfg80211 validates the band capabilities when registering */
+	err = brcmf_setup_wiphy_caps(cfg, bw_cap);
+	if (err) {
+		bphy_err(drvr, "Setting wiphy caps failed (%d)\n", err);
+		goto priv_out;
+	}
+
 	err = wiphy_register(wiphy);
 	if (err < 0) {
 		bphy_err(drvr, "Could not register wiphy device (%d)\n", err);
 		goto priv_out;
 	}
 
-	err = brcmf_setup_wiphybands(cfg);
+	err = brcmf_construct_chaninfo(cfg, bw_cap);
 	if (err) {
-		bphy_err(drvr, "Setting wiphy bands failed (%d)\n", err);
+		bphy_err(drvr, "brcmf_construct_chaninfo failed (%d)\n", err);
 		goto wiphy_unreg_out;
 	}
 
@@ -8626,6 +8766,14 @@ struct brcmf_cfg80211_info *brcmf_cfg80211_attach(struct brcmf_pub *drvr,
 			*cap &= ~IEEE80211_HT_CAP_SUP_WIDTH_20_40;
 	}
 
+	if (cap && !(*cap & IEEE80211_HT_CAP_SUP_WIDTH_20_40)) {
+		struct ieee80211_sband_iftype_data *data;
+
+		data = &cfg->he_iftype_data[NL80211_BAND_2GHZ];
+		data->he_cap.he_cap_elem.phy_cap_info[0] &=
+			~IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_40MHZ_IN_2G;
+	}
+
 	err = brcmf_fweh_activate_events(ifp);
 	if (err) {
 		bphy_err(drvr, "FWEH activation failed (%d)\n", err);
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.h
index 1aa99390a951..3168a262109e 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.h
@@ -368,6 +368,7 @@ struct brcmf_cfg80211_wowl {
  * @vif_event: vif event signalling.
  * @wowl: wowl related information.
  * @pno: information of pno module.
+ * @he_iftype_data: per band HE capabilities registered with the wiphy.
  */
 struct brcmf_cfg80211_info {
 	struct wiphy *wiphy;
@@ -401,6 +402,7 @@ struct brcmf_cfg80211_info {
 	struct brcmf_cfg80211_wowl wowl;
 	struct brcmf_pno_info *pno;
 	u8 ac_priority[MAX_8021D_PRIO];
+	struct ieee80211_sband_iftype_data he_iftype_data[NUM_NL80211_BANDS];
 };
 
 /**
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
index 37d9414546d5..f4e8eeeffa08 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
@@ -1375,4 +1375,7 @@ struct brcmf_eventmsgs_ext_le {
 	u8 mask[] __counted_by(len);
 };
 
+/* "he" iovar sub-command ids */
+#define BRCMF_HE_CMD_ENABLE	0
+
 #endif /* FWIL_TYPES_H_ */

-- 
2.56.0


