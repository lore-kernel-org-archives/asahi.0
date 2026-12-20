Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774091;
	b=oiW/EoXdTZyvGoiinCgH9HbT3QdBzrO8NgtNs6jRozciUqIodVjv07Clgld+A5Frj3N3
	 AuyAxg+dco9etu6Q1lbr70KkIrE/+4JBn1GRWlYQ+sPPoQrI9qXzvWV+lI3SB4d9oMRh4
	 1v3MNf5zzuH0sAv4CSf/ab1FqoeG6TnBnTCIc0nBH4D85evZlyP4YDiefwteg1MFdAMFE
	 QHBXzeaE4hBtuDCArlPYmxhMUu2Czx889HQYZYChtMoB7FoEtNlZrEQtQsoolroiGno7Z
	 TGbH1VpMh+AJMvQRTjaR2IqO2tC/6wNvDF0oXqC/gdtsfg+cUfUUFEx76qrGDC3FYgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774091;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=t8YBGmo5PgqFYTxl4CWCJYj2xAyFMlsk2gxRjsqgI/s=;
	b=hVLoxnPqkeXFPUSb9dM3B4LBunHbmR4Cm4SsEtAXM8Mrzgt/b+B/bRPLh3s8rcsoTKqS
	 6U/CPovpmn3pr/H4L0TWrqXLFpzF8l13l6TJFY5G5FYSyVjrp207VAYdXM4c9MMbMEOgq
	 KURxqX0stg3zYY25baB52Jf08/xsQgEkfEwBo9aGWlX06nDU/x6uOi7hcHFDTAYaaHDSk
	 yh8JsH2vvqTT4t8UWVLrPSNuc+sDUKV+NxcA6wO6AtAwioMEn1xSDtR+uuclHNlCA98XN
	 xK7Y5M4vYMaoxr36Kup85rZhKkD6lFxEA4BI90X+P3iySwwMBTbCFXWLV+F6g8TnZdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PzTviIGl;
	arc=none smtp.remote-ip=209.85.160.227
Received: from mail-qt1-f227.google.com (mail-qt1-f227.google.com [209.85.160.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8706606A684
	for <asahi@lists.linux.dev>; Sun, 20 Dec 2026 13:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8706606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PzTviIGl
Received: by mail-qt1-f227.google.com with SMTP id d75a77b69052e-56026665960so49478781cf.2
        for <asahi@lists.linux.dev>; Sun, 20 Dec 2026 05:41:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774090; x=1798378890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t8YBGmo5PgqFYTxl4CWCJYj2xAyFMlsk2gxRjsqgI/s=;
        b=h9UoQFZocY9rRuHAq1spHB/kp8Hj3RmllPWT+hKwiFDmnSAVZQKpKJ0PKTIklOyQXG
         C7xmF725rkDlu/pD7+IzDPWm7TTAaPVXSxEnh4BfIa4rN11oyzAcI4DMGWyY37bqOJJO
         PLWLu19odSSnRuvj+CdhyBD2wrTWLe88G1VpuiPRBeJFGOfeRvPgHCHy6PRYouSCFejo
         zR0YUWBwIe4RrmhIoUUueOPPgfxCYkEx2gK94cFf8YjNFHVUOjUYwdWTVkHgQkhg5hSL
         OfMGOpEfR+GImnoVZGkn3FEJ+Ou0YfafBKGI4H4nzjZ/TICpxmxrUOCzC28UciYb7XuO
         EuLA==
X-Gm-Message-State: AB4q+uHQ/2ccyAc3V5si9kpFjjdG+khlKTlj87WigEjmIY+vg5YCR39u
	z9AIj2fRwLcegsJ134LiQjgyTd9cVtTfhr4d2hsmnACGIVGW6dVRaP8i+CH7GuJdYp4PVxmEfmb
	BMSMgr+E1DuJAGx+3w1Vwv9HgsQK7dFCDit6xdm4ymFTv+RZ920+yjnr+6VVgNPvM3AbQ6jeoRu
	+KX7zl4/dHdisEKh5iTqnn0YWRyuoDJ7WZlcdCEDVrgRboEce6lGBs1rD7aUAuEdRPiFHWfl3/8
	7cLT4Fh1WOY2BrL
X-Gm-Gg: AZFdTZe489VW/vrgw8lqWZQL+GC166mlq2ysn9q4RL/oQ+TBl7EpXf9TTjl15ce8ko3
	g/WuCW8h/6M2iH1PCtMvk0FbCfca2opAPS5F0aBve79ttV1799ZB0aS7UXMUH/5RJ+tSqknR6ew
	LbZ3W/pxHiB/XSBctjyzSyaXLN3ZYwzLFHv5ltlAOdN9mFAlElPsNFis/1dzZWDFbRR1GvPn2V0
	pA18t6mhkWAEbRabk8Tyf6koqv7INl301Io5UQR4NIbjqjMW7/8vNIOu6f10QrlDyoOxe/AffAe
	KVJfHdrsZ5me+wkd9SeJx4LMrlMA/inPCYOeS9fi3xuFQnlFoVmRCJjtJaIGf7fgDHhmjOWn8qf
	rn8sCrsEb4/GXGPlwwV3iP22AZT67C1E81b+0+7UDo9cRBpftghyvXjSUaPJN7SbCYVyhQ//gsL
	2cCodJq0SZ8UpJgxMGQx/ij1T1KbdkWWumodsf2Lynv7KJrAQ=
X-Received: by 2002:ac8:5716:0:b0:560:4613:e4ce with SMTP id d75a77b69052e-5606c3905e2mr68493971cf.10.1797774089642;
        Sun, 20 Dec 2026 05:41:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-5606a4cbb8fsm701071cf.8.2026.12.20.05.41.29
        for <asahi@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so6438675eec.1
        for <asahi@lists.linux.dev>; Sun, 20 Dec 2026 05:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774088; x=1798378888; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8YBGmo5PgqFYTxl4CWCJYj2xAyFMlsk2gxRjsqgI/s=;
        b=PzTviIGlGrqsFZv1ZcGwuEUNOce589JGFXuHo9jnDoPplk7NpSzkx4wwweZVvNowuM
         7406D5t4ciQgjKiCKNEsjszJmMXITkKaVaR1TeHnbpCGRiOgTZ20KuQCwFUoMAaiKhTB
         0jdx3KlRK4OZCdcqtOuPu2jazE8Drzr5Rj9BU=
X-Received: by 2002:a05:7300:6d08:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38ab962e7f3mr1059432eec.3.1797774088323;
        Sun, 20 Dec 2026 05:41:28 -0800 (PST)
X-Received: by 2002:a05:7300:6d08:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38ab962e7f3mr1059390eec.3.1797774087533;
        Sun, 20 Dec 2026 05:41:27 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:27 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Daniel Berlin <dberlin@dberlin.org>,
	Yureka Lilian <yureka@cyberchaos.dev>,
	Neal Gompa <neal@gompa.dev>
Subject: Re: [PATCH wireless-next v2 2/4] wifi: brcmfmac: Advertise HE capabilities
Date: Sun, 20 Dec 2026 14:41:12 +0100
Message-ID: <20261220134112.1913270-4-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-2-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-2-0b38e2811716@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, 08 Dec 2026 11:05:18 +0000, Michael Reeves wrote:
> Advertise HE capabilities for the station interface type when firmware
> indicates HE support, deriving bandwidth and MCS capabilities from the
> firmware limits and spatial chain count.

[...]

> @@ -7508,14 +7508,128 @@ static void brcmf_update_vht_cap(struct ieee80211_supported_band *band,

[...]

> +static void brcmf_update_he_cap(struct ieee80211_supported_band *band,
> +				struct ieee80211_sband_iftype_data *data,
> +				u32 bw_cap[], u32 nchain)
> +{
> +	struct ieee80211_sta_he_cap *he_cap = &data->he_cap;
> +	struct ieee80211_he_cap_elem *elem = &he_cap->he_cap_elem;
> +	struct ieee80211_he_mcs_nss_supp *mcs = &he_cap->he_mcs_nss_supp;
> +	__le16 mcs_map = brcmf_get_mcs_map(nchain,
> +					   IEEE80211_HE_MCS_SUPPORT_0_11);
> +	bool bw160 = bw_cap[band->band] & WLC_BW_160MHZ_BIT;
> +
> +	memset(data, 0, sizeof(*data));
> +	data->types_mask = BIT(NL80211_IFTYPE_STATION);
> +	he_cap->has_he = true;
> +
> +	elem->mac_cap_info[0] = IEEE80211_HE_MAC_CAP0_HTC_HE |
> +				IEEE80211_HE_MAC_CAP0_TWT_REQ |
> +				IEEE80211_HE_MAC_CAP0_TWT_RES;
> +	elem->mac_cap_info[1] = IEEE80211_HE_MAC_CAP1_TF_MAC_PAD_DUR_16US;
> +	elem->mac_cap_info[2] = IEEE80211_HE_MAC_CAP2_BSR |
> +				IEEE80211_HE_MAC_CAP2_BCAST_TWT;
> +	elem->mac_cap_info[3] = IEEE80211_HE_MAC_CAP3_OMI_CONTROL |
> +				IEEE80211_HE_MAC_CAP3_MAX_AMPDU_LEN_EXP_EXT_1 |
> +				IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED;
> +	elem->mac_cap_info[4] = IEEE80211_HE_MAC_CAP4_AMSDU_IN_AMPDU;
> +
> +	elem->phy_cap_info[0] |= brcmf_he_phy_cap0(band, bw_cap);
> +	if (band->band == NL80211_BAND_2GHZ) {
> +		elem->phy_cap_info[8] |=
> +			IEEE80211_HE_PHY_CAP8_20MHZ_IN_40MHZ_HE_PPDU_IN_2G;
> +	} else if (bw160) {
> +		elem->phy_cap_info[8] |=
> +			IEEE80211_HE_PHY_CAP8_20MHZ_IN_160MHZ_HE_PPDU |
> +			IEEE80211_HE_PHY_CAP8_80MHZ_IN_160MHZ_HE_PPDU;
> +	}
> +	elem->phy_cap_info[1] = IEEE80211_HE_PHY_CAP1_LDPC_CODING_IN_PAYLOAD;
> +	elem->phy_cap_info[2] = IEEE80211_HE_PHY_CAP2_NDP_4x_LTF_AND_3_2US |
> +				IEEE80211_HE_PHY_CAP2_UL_MU_FULL_MU_MIMO |
> +				IEEE80211_HE_PHY_CAP2_UL_MU_PARTIAL_MU_MIMO;
> +	elem->phy_cap_info[3] = IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_TX_QPSK |
> +				IEEE80211_HE_PHY_CAP3_DCM_MAX_TX_NSS_2 |
> +				IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_RX_16_QAM |
> +				IEEE80211_HE_PHY_CAP3_SU_BEAMFORMER;
> +	elem->phy_cap_info[4] =
> +		IEEE80211_HE_PHY_CAP4_SU_BEAMFORMEE |
> +		IEEE80211_HE_PHY_CAP4_BEAMFORMEE_MAX_STS_ABOVE_80MHZ_4 |
> +		IEEE80211_HE_PHY_CAP4_BEAMFORMEE_MAX_STS_UNDER_80MHZ_8;
> +	elem->phy_cap_info[5] =
> +		IEEE80211_HE_PHY_CAP5_NG16_SU_FEEDBACK |
> +		IEEE80211_HE_PHY_CAP5_NG16_MU_FEEDBACK |
> +		IEEE80211_HE_PHY_CAP5_BEAMFORMEE_NUM_SND_DIM_UNDER_80MHZ_2;
> +	elem->phy_cap_info[6] =
> +		IEEE80211_HE_PHY_CAP6_CODEBOOK_SIZE_42_SU |
> +		IEEE80211_HE_PHY_CAP6_CODEBOOK_SIZE_75_MU |
> +		IEEE80211_HE_PHY_CAP6_TRIG_SU_BEAMFORMING_FB |
> +		IEEE80211_HE_PHY_CAP6_TRIG_MU_BEAMFORMING_PARTIAL_BW_FB |
> +		IEEE80211_HE_PHY_CAP6_TRIG_CQI_FB |
> +		IEEE80211_HE_PHY_CAP6_PARTIAL_BW_EXT_RANGE;
> +	elem->phy_cap_info[7] =
> +		IEEE80211_HE_PHY_CAP7_HE_SU_MU_PPDU_4XLTF_AND_08_US_GI |
> +		IEEE80211_HE_PHY_CAP7_MAX_NC_1;
> +	elem->phy_cap_info[8] |=
> +		IEEE80211_HE_PHY_CAP8_HE_ER_SU_PPDU_4XLTF_AND_08_US_GI;
> +	elem->phy_cap_info[9] =
> +		IEEE80211_HE_PHY_CAP9_TX_1024_QAM_LESS_THAN_242_TONE_RU |
> +		IEEE80211_HE_PHY_CAP9_RX_1024_QAM_LESS_THAN_242_TONE_RU |
> +		IEEE80211_HE_PHY_CAP9_RX_FULL_BW_SU_USING_MU_WITH_COMP_SIGB |
> +		IEEE80211_HE_PHY_CAP9_RX_FULL_BW_SU_USING_MU_WITH_NON_COMP_SIGB;

Bandwidth and MCS are derived, but most of the advertised HE MAC/PHY feature
bits are hard-coded, including TWT, beamforming, UL MU-MIMO, DCM and feedback
capabilities. The `he` enable result alone does not establish that every
HE-capable brcmfmac firmware implements that feature set. Please derive these
bits from firmware information or restrict the table to hardware/firmware for
which the capabilities are known.

[...]

> @@ -7575,6 +7685,28 @@ static int brcmf_setup_wiphybands(struct brcmf_cfg80211_info *cfg)

[...]

> +		if (he_enable)
> +			brcmf_update_he_cap(band, &cfg->he_iftype_data[i],
> +					    bw_cap, nchain);
> +	}
> +
> +	return 0;
> +}
> +
> +static int brcmf_setup_wiphybands(struct brcmf_cfg80211_info *cfg)
> +{
> +	struct brcmf_pub *drvr = cfg->pub;
> +	u32 bw_cap[2] = { WLC_BW_20MHZ_BIT, WLC_BW_20MHZ_BIT };
> +	int err;
> +
> +	err = brcmf_setup_wiphy_caps(cfg, bw_cap);
> +	if (err)
> +		return err;
> +
> +	err = brcmf_construct_chaninfo(cfg, bw_cap);
> +	if (err) {
> +		bphy_err(drvr, "brcmf_construct_chaninfo failed (%d)\n", err);
> +		return err;
>  	}
>  
>  	return 0;

The regulatory notifier calls brcmf_setup_wiphybands(), so this reruns
brcmf_setup_wiphy_caps() and clears/repopulates the registered iftype data.
Wiphy capabilities should remain stable after registration; only the channel
state should be refreshed there.

Regards,
Arend
