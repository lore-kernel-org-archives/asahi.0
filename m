Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774089;
	b=On9YVR3Nz/BuLmUywTirstZ++jcaBmajVxI/RhPQvYD1W4N+0j3loG1VMi9woBR7OsR2
	 tVyKiycEIgm9miwr9a2iWPwdzKfRu2oL9CuE/gqhJlSSSOs8lsG9R/oVbk2X66/nK8x8H
	 Yj5/vtYuEs5hkVCHCM+EiseZ9WU/ab5XlDURlxSf2oPtRV3vrbIXKLyVs4jqzqfYEwhOV
	 5R50xbGIVoF0Oh4febbIMoNlIZlWlOnKlVrn5Ztxu2OkaK9Lfr+Jd9oNASvqkd000OGZQ
	 /pF33jPpJx2QFxDtLJs+7pyoh09bE6s13yW5TrKPf5iy5aGb/gIz1z1wWJALlB66dzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774089;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=fMz7n2aaIQihBrkxxXofrSwpWz04B15/5+2AFoHZ07s=;
	b=gHh46urqVbRvMvZXJHikHIJ6Y64shnGZ6uj6bylJtX3Uf5LhVyP/aG6KwOqG87uigJjg
	 fZlnNffhOCpA0tcF7FQw9hkdadTXR92IYbAoDVAsdfgVRXYIPfNTqXJKHnJsp5/bMXPHU
	 duGbMW6jEVdXFlp1gIzKDfyzRsIsU+2ZrTwHACtMzV8sxOgPcN7i99gZbun9LEuczzYX7
	 5fhrt6q58vh9QvKH9cko0HAgeqT9iusJvCx/C89C3u2pyStFS5dcp2rOh0/XTrfF6HQmZ
	 hgHV5J4+c089Uua976nPuAF8lrKGFVki0DQw5k3NLPxIKg3I+36B47ZijE9N1Soh6xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A8dNm8ee;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFDC606A684
	for <asahi@lists.linux.dev>; Sun, 20 Dec 2026 13:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEFDC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A8dNm8ee
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so324224a91.0
        for <asahi@lists.linux.dev>; Sun, 20 Dec 2026 05:41:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774088; x=1798378888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fMz7n2aaIQihBrkxxXofrSwpWz04B15/5+2AFoHZ07s=;
        b=Cbf2fIDTDKe/lgO722Jn92gM2lGAjuqqoTNvdftceudtXExOa03UqvCVXfDENUVGht
         3O7px0EEQWg145bhUVVEeLvRJIjZASEfnBj9yp94Y+45H0Eu3VRuCXfcqc5FdCC97YL7
         Rp4NVcvzYl5xPcgoX+O2ytntKtwjfjCkdxqCB6nYHYDitUHiNr1LCOEsWAEVSUpTPAfr
         +rljUzvjS0RJ1nsGh7++Cz0HgSdYx35RFbKgg6IISpF8rGm/hDd7pwxKo75u0Y71dmod
         3oAsFHrFYT0BJHdLNLG3utt2c7vUomW4+PUq/v2EiyCcQhUVXG48L5suAJRwldBg/F33
         JhNQ==
X-Gm-Message-State: AB4q+uGjbbnc/Pe3KAK7twaPe+3pFrfFBlb0STNas9GMReHvz0ArMWpj
	Nzp+EweEAFDMO3X7wkVuYvlxxgambDqU7ymwaAQ3jZ0JFORf436shYHwVRkb9IFip+PhrqFGUun
	uuk5XMopjIchYez7wspneTTA+ZJV6rfzVxviXKIt9QEq0sg6cLU/WDZ5IZBxZpHjLw88ivya/Ox
	kMVCfdKbLRN+1+9Js6vhsw2mbxk8eAuZMDw0HiD5Ev9tbdG8KVX0wMkz5samTk7wrH4CuP06uu+
	PPwDQ2lNbnE4Zk5
X-Gm-Gg: AZFdTZcpS7PJUMFsSiVdgnd3jklFHihxMm+hv7z01ORCeudOykfLjmhueOhQoGs7glw
	5AucTz9FMv9iqvYhPUvG6RcexeQa+u6KOaCo0XoJsikOWz1rg57mQNK7wEWWKWLhOxDRewbn8IY
	DQMJqZ70jc2SLYPK/kryTkboWRHrju9Xou9lQ+Dcdf05ppORdXXSufl1587PnlepRH9UfUqJqca
	91YiXfrbyhOJVLJkhXpP+AfRvbWZchSVBk9a9q0n/Td1yuVcfOk21pXsej6ADQjCffy6vTXCYja
	qtMmLXRKPhwIp/mNL2Ii5doVWk1N+K3hmCI3/8NhKiqbI2dqN9ifxWTbx5BCZuPKHrL4DoEsixE
	d/YFVAMC/LwQj7YtLnC6HAu2qFLefR4zzy8vLMTJCHouTCbCa42zTm3uMFDenXmXE9wV7CdI7OV
	fTrDHtuo755KXSRl8Z6KzcLhzzFkNYsjtGMtMIP41c/gendXkW++PX
X-Received: by 2002:a17:90b:3882:b0:3bb:7615:16ad with SMTP id 98e67ed59e1d1-3bb7615171emr1035778a91.38.1797774088021;
        Sun, 20 Dec 2026 05:41:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9afd95b1fsm3167233a91.0.2026.12.20.05.41.26
        for <asahi@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa164ef9bso3639724eec.1
        for <asahi@lists.linux.dev>; Sun, 20 Dec 2026 05:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774085; x=1798378885; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fMz7n2aaIQihBrkxxXofrSwpWz04B15/5+2AFoHZ07s=;
        b=A8dNm8eeYGMxXRjTDUjDkVzaqYykCSi/YT/FFTLgMeyyxTM1Wl/GIi8cxnik2zHFkb
         SZ+Uf6Mky3zDLUivNZitLbjDRY62XX1EjlBfoH0qXmR4PbNYIdNk9XAos6QXTF04kE4e
         Gx3YL5PxPPGMJEsKWC51cZ6pSmn0GOuBtMI4o=
X-Received: by 2002:a05:7300:6da0:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38a9cfa3699mr5858081eec.19.1797774085187;
        Sun, 20 Dec 2026 05:41:25 -0800 (PST)
X-Received: by 2002:a05:7300:6da0:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38a9cfa3699mr5858049eec.19.1797774084581;
        Sun, 20 Dec 2026 05:41:24 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:24 -0800 (PST)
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
Subject: Re: [PATCH wireless-next v2 3/4] wifi: brcmfmac: Add support for the 6 GHz band
Date: Sun, 20 Dec 2026 14:41:11 +0100
Message-ID: <20261220134112.1913270-3-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-3-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-3-0b38e2811716@gmail.com>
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

On Tue, 08 Dec 2026 11:05:19 +0000, Michael Reeves wrote:
> Enable 6 GHz band support when reported by the firmware and HE is
> enabled. This includes registering 6 GHz channels, populating band
> bandwidth capabilities, adding regulatory rules, and parsing 6 GHz
> chanspecs in channel lists and scan results.

[...]

> @@ -234,7 +272,9 @@ static const struct ieee80211_regdomain brcmf_regdom = {
>  		/* IEEE 802.11a, channel 36..64 */
>  		REG_RULE(5150-10, 5350+10, 160, 6, 20, 0),
>  		/* IEEE 802.11a, channel 100..165 */
> -		REG_RULE(5470-10, 5850+10, 160, 6, 20, 0), }
> +		REG_RULE(5470 - 10, 5850 + 10, 160, 6, 20, 0),
> +		/* IEEE 802.11ax, 6 GHz */
> +		REG_RULE(5935 - 10, 7115 + 10, 160, 6, 20, 0), }
>  };

5935 MHz is 6 GHz channel 2. It is a 20 MHz-only channel and cannot be part of
a 160 MHz channel. Please give channel 2 its own rule with a 20 MHz maximum,
and start the rule allowing widths up to 160 MHz at 5955 MHz.

[...]

> @@ -7608,6 +7658,18 @@ static void brcmf_update_he_cap(struct ieee80211_supported_band *band,
>  		mcs->tx_mcs_160 = cpu_to_le16(0xffff);
>  	}
>  
> +	if (band->band == NL80211_BAND_6GHZ) {
> +		u16 capa;
> +
> +		capa = FIELD_PREP(IEEE80211_HE_6GHZ_CAP_MIN_MPDU_START,
> +				  IEEE80211_HT_MPDU_DENSITY_8) |
> +		       FIELD_PREP(IEEE80211_HE_6GHZ_CAP_MAX_AMPDU_LEN_EXP,
> +				  IEEE80211_VHT_MAX_AMPDU_1024K) |
> +		       FIELD_PREP(IEEE80211_HE_6GHZ_CAP_MAX_MPDU_LEN,
> +				  IEEE80211_VHT_CAP_MAX_MPDU_LENGTH_11454);
> +		data->he_6ghz_capa.capa = cpu_to_le16(capa);
> +	}
> +
>  	_ieee80211_set_sband_iftype_data(band, data, 1);
>  }

The SM power-save field is left at zero here, which advertises static SMPS.
Please set IEEE80211_HE_6GHZ_CAP_SM_PS from the firmware capability, or use
WLAN_HT_CAP_SM_PS_DISABLED if SMPS is not supported.

Regards,
Arend
