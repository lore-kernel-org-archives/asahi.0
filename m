Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874320;
	b=agG7gcSb7c9TI5IxpQlraAJx+wMJzlDQV0wO2KAmvTmaVDZD7a27TH8e0VeSbvaqd04t
	 VS+lG9uSXRXZbyt0eWBzvNHLVSmWQ6QWoPb9kAGc9r8iu8Z2zjgkWxWf2EEe8piwDspbj
	 GvS8g3DgmiN0lvKgPnwKNg5ra4+qzk9V/yVg/VTmj02T1ADwg+amjyrM56EzXOp5MMLh/
	 a68Jlx6TbkRJxfW0P6yTrj6hgBBUrjqnuZbiagaC4pp2J2fVbrmHW0mym8YhH2j8LJcUo
	 WrjpJz02mc+c3KW7fpDcDbbD/cG42DFlUUV3jZbQKbY91yatdfeOmTjnkWxgoRQP/zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=;
	b=LAWm2Vd2Ck5bezCAF8IKqd8lRSSYDb5L2Yi34Zlnfmp39TaYlzyIY9YsHbo3JMfsStbz
	 Z104JbFyYrquhbnY7VnkkZqf2D4xyvfHpDAFrt+xRRJfR34CntR5EbarICCwPiU4v/SlT
	 y0uBLcLJCh8QUy/nWGyzHr8Nim4HAixUXj+7mi76v0MXAnU1TWx83zEOdxCg8yBZWIwyA
	 kTe1PNDsSEClRfGPm2IFpIsWQyOBt2SqJD9jT8eOH+sqJAfIEOJsG+mxl505PMObfbYB5
	 nXbm3YMZfHxaj3OGeuKCzL5PBQMbpT1sCe9Pzhxe5tIT4XrZYnli/cdT551TuFYK5Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9KHbFu6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O3LHcJs+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AF6606A684
	for <asahi@lists.linux.dev>; Sat,  2 Jan 2027 07:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30AF6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9KHbFu6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O3LHcJs+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026kRQS1764936
	for <asahi@lists.linux.dev>; Sat, 2 Jan 2027 07:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=; b=F9KHbFu6rkael3wm
	9DBYPhhkEz3n1CC/dTHJm2ILHgYQY6+NZrnX8FAWVh7t7jIUGy/4beou1bq08g5e
	td9v1XnKw73mqIm8FEkYSfR/Lz4S7VQCiRiVafSdMF6wV7RwHN5uUbZzcU4Yqkn+
	2y0+maLN3h0T+Bp3htD7TfDlLhM9Gf/08PFmM1g8/I0MkydbLEKfNGPyuDogVZCj
	XSvb+uUefHPDgKtm3xxXSoLg5VDVBIPLVyioem/PUEwSJvkSV8R9TL0O49kfXe5k
	SoPMWwa/m3jnldxsC4UHNLKhtY1pumO/cMVW7H3ODeB9zs+TQNszaAf5lVSOhRq7
	kC+kgQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxr6rrcff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <asahi@lists.linux.dev>; Sat, 02 Jan 2027 07:18:39 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso9505490b3a.3
        for <asahi@lists.linux.dev>; Fri, 01 Jan 2027 23:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874319; x=1799479119; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=;
        b=O3LHcJs+O6yGomLrTTlTN9ON+BpC3KhG5lt8mCDdum88E63js+lT5y1z0iO07lFQeh
         nafruFgZf8HqBfvuTJDjR+nJSkOcznQ9gROZVRBtOD/59aI85gdq421L+Dt9YRwoVOXc
         z9ArytwavYVRyynDMRXLO6mRfGXwhgaOObTWTgBi819sfUmmMIZh5CapAD4BoiSRKfH4
         ALn8BaZFdJJcmHPeg38gypMUqMeElG+B1VWtEb+XacrIZ6lfii15+8EFMuCDCwDYBabR
         SnbvTif9N8eBBawS+PVtz2/gKZY09QtUIZxa6JO5PUeUZpR0ol02ZwTKFcp9gw2Fgy8B
         PPIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874319; x=1799479119;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=;
        b=a6GavrqnUf+/RcH2mLxP7W7uWVWe7yb9BbK0nWb7CtMPFOE5WaWctdYvXLPAOf/TBc
         Y9M6GMrSesYmOk+A581fDhE+5btqW5UJU9MXLIoa10aeDrq3jigAAYMAxDsL+gvoN7eu
         wcJkAKgi12CEigoo1tMsikLa81UBadW/uuG1mf9GPo3ArXQFYFjhtEA1aCfHvjYJJvyG
         Uuru70JfBG4+yHb3JQsZiQaxQ4as1sGbo7S6TRLyuwMS3rxuldBm0MOGJubF259DdLfn
         9RyuWA5MpEUUKwqkurDa+CQYM3XgYf6Vzyuiz/4yM/mQM2ouZjFWZj7sAZCMizO8C1xZ
         Za7w==
X-Forwarded-Encrypted: i=1; AL+hErEnf24VCr9qGPGbIikmmfFCsRBIMM+y/GiKicxYnYW/535sl4stKBbQVrsHQDOnOTOAbW56Fg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEa331RdL6OO8WrfYIfCfHwyyw5YyeCF0mQG6bNaopXLlh22G0m
	ZkErF/ueJceCI9XlSRutMp9h4pZex3/I9hcDK2zrC7/1D1nXdmKuDbSAWJGxrCRKtq4JsYzF5Zb
	8k8Y/ibhLR49THjJolXS2/saO48UZfuP+5plpuhEoY62oDrez7+BzIKxT
X-Gm-Gg: AZFdTZe5fFCRzUMxW2VinJ4PGqW360XQFvjikXZVvj6vs5SQfyRaM7mt7k/iCkGygdx
	h89o4oSyAZbd4aQZOv2CMNKtZzWi6gxmihCRvMPBpTGbs6Y1LHzKURPxxWA0tf31Lc/OQeVS7QC
	ufJrky5KESEHz9n5H1TQPTAucvJrNVTx/zEbXrmI5Yhz8DJHBqVn2zm38rV5bV/8cMU4cNaUL58
	aW/FG9s4oNwkiKuq65Wz0uWIsB2L8Et8AfF/4WF/RyeMF0WZ4ERU2dsgTkcNhEru3MbLo5wvXGE
	HOOk825+bta/3Y/HAG/lUJIiThQbtg7KShIMp6fpk4zF6pky6c9ZwYmeZ8qOCC3dZOEI0YTd0ZD
	owRoSzQt5zv1MTCQ4vxFOqGOyj8M5/qANzUN5DOTP3Awty6+jeCc5aEoFDv2TcSoVw1297wbMdm
	pAKZ1Qqs/WvKPxxE6D2g==
X-Received: by 2002:a05:6a00:2ea3:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8f274d734f9mr23978093b3a.30.1798874318247;
        Fri, 01 Jan 2027 23:18:38 -0800 (PST)
X-Received: by 2002:a05:6a00:2ea3:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8f274d734f9mr23978062b3a.30.1798874317617;
        Fri, 01 Jan 2027 23:18:37 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:37 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:43 +0530
Subject: [PATCH v18 3/6] reboot: add parsable tokens for power state change
 reasons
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
Message-Id: <20270102-pscrr-framework-v18-3-51cecce4faf5@oss.qualcomm.com>
References: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
In-Reply-To: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Benson Leung <bleung@chromium.org>,
        Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
        Neal Gompa <neal@gompa.dev>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrew Morton <akpm@linux-foundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfXz0jm4HzgNgEV
 MTADwU94RVx4u9jYJHkCOyyHkhFrFBCwbTPg1xaDMLNixfaHF3SPad07xumlRhtbk398vYEIV2u
 jEHQUqPlJ+DmPO4sixPhrOjYdlvg1YBocVT6dVcfQiICtwUi2fpXDK/6UfqGV32BCZyJxYq2+2p
 k8Sdx+LGLs0XGJOo9w/2M0GhSBeOE/72XS+BensMweGvf5e0LQNYT9nvQaUvS4Q0E+D12vdmp8Q
 FYHea765jeRpFll8fivopr1fI5fn06M/iNDDLEn9xDDonNUFPHoAyxMDW6djJiX9pMDHA66rzYM
 DIzBvBeNNiE7gwzeNWecAO/dD2dKjyQc0YEczHM+wYRBKKK+hUeeks26jaeAqHQUmBSxDnWqsOU
 T505xv/3LOfHPMr9QczY8iGiLCUeWLzJKUzvhKKsxlMV18qNonYMsRpR39xKFhaDpjSnGF+I6c8
 c7Y2btZ5MsSWUnXFoFQ==
X-Authority-Analysis: v=2.4 cv=XeUcX455 c=1 sm=1 tr=0 ts=6b38a4cf cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=0cSYWeX8DinV4I8qkw8A:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-ORIG-GUID: O-NtHCZTGSuxH7SBF6lWmYsiEP9P-LDG
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX0tMGgex8N6f9
 8bLTSYy5SwP8bQauLdETH+9i5lxff9MohfAe7ev8fMnf+jJqlAZz8XKrjyWE2mssqEIfDEdTeuk
 gXxiULfU/H/bg4Np7w9OdKEEkmnHrU4=
X-Proofpoint-GUID: O-NtHCZTGSuxH7SBF6lWmYsiEP9P-LDG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020028

psc_reason_to_str() returns human-readable labels that contain spaces
(e.g. "over temperature"). Those are fine for logs but unusable as
values in a space-separated sysfs list or as a write target.

Extend the single reason descriptor table with a stable, space-free
token next to the existing label, and add psc_reason_to_token() and
psc_reason_from_token() so consumers can emit and parse reasons without
inventing their own string table.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v16:
- Add Reviewed-by tag from Bradley Morgan.
- Add Reviewed-by tag from Daniel Lezcano.

changes v15:
- Add Reviewed-by tags from Matti Vaittinen.

changes v12:
- new patch
---
 include/linux/reboot.h |  2 ++
 kernel/reboot.c        | 77 +++++++++++++++++++++++++++++++++++++++-----------
 2 files changed, 63 insertions(+), 16 deletions(-)

diff --git a/include/linux/reboot.h b/include/linux/reboot.h
index 190b5838fda1..b0fac2258413 100644
--- a/include/linux/reboot.h
+++ b/include/linux/reboot.h
@@ -244,6 +244,8 @@ enum psc_reason {
 };
 
 const char *psc_reason_to_str(enum psc_reason reason);
+const char *psc_reason_to_token(enum psc_reason reason);
+int psc_reason_from_token(const char *token, enum psc_reason *reason);
 
 /**
  * enum hw_protection_action - Hardware protection action
diff --git a/kernel/reboot.c b/kernel/reboot.c
index 53a095553827..b93da3ebe96f 100644
--- a/kernel/reboot.c
+++ b/kernel/reboot.c
@@ -1099,34 +1099,79 @@ void set_psc_reason(enum psc_reason reason)
 }
 EXPORT_SYMBOL_GPL(set_psc_reason);
 
-static const char * const pscr_reason_strs[] = {
-	[PSCR_UNKNOWN]            = POWER_ON_REASON_UNKNOWN,
-	[PSCR_UNDER_VOLTAGE]      = POWER_ON_REASON_BROWN_OUT,
-	[PSCR_OVER_CURRENT]       = POWER_ON_REASON_OVER_CURRENT,
-	[PSCR_REGULATOR_FAILURE]  = POWER_ON_REASON_REGULATOR_FAILURE,
-	[PSCR_OVER_TEMPERATURE]   = POWER_ON_REASON_OVER_TEMPERATURE,
-	[PSCR_EC_PANIC]           = POWER_ON_REASON_EC_PANIC,
+/**
+ * struct psc_reason_desc - Descriptor for a power state change reason.
+ * @token: Stable, parsable identifier without spaces (e.g. "over-temperature").
+ *	   Suitable for use in sysfs values and as a user/kernel contract.
+ * @label: Human-readable description (e.g. "over temperature"), for logs.
+ */
+struct psc_reason_desc {
+	const char *token;
+	const char *label;
+};
+
+static const struct psc_reason_desc psc_reason_descs[] = {
+	[PSCR_UNKNOWN]		 = { "unknown",		  POWER_ON_REASON_UNKNOWN },
+	[PSCR_UNDER_VOLTAGE]	 = { "under-voltage",	  POWER_ON_REASON_BROWN_OUT },
+	[PSCR_OVER_CURRENT]	 = { "over-current",	  POWER_ON_REASON_OVER_CURRENT },
+	[PSCR_REGULATOR_FAILURE] = { "regulator-failure", POWER_ON_REASON_REGULATOR_FAILURE },
+	[PSCR_OVER_TEMPERATURE]	 = { "over-temperature",  POWER_ON_REASON_OVER_TEMPERATURE },
+	[PSCR_EC_PANIC]		 = { "ec-panic",	  POWER_ON_REASON_EC_PANIC },
 };
 
 /**
- * psc_reason_to_str - Converts a power state change reason enum to a string.
- * @reason: The `psc_reason` enum value to be converted.
- *
- * This function provides a human-readable string representation of the power
- * state change reason, making it easier to interpret logs and debug messages.
+ * psc_reason_to_str - Human-readable label for a power state change reason.
+ * @reason: The `psc_reason` value to convert.
  *
- * Return:
- * - A string corresponding to the given `psc_reason` value.
- * - `"Invalid reason"` if the value is not recognized.
+ * Return: The label string, or "Invalid reason" if @reason is out of range.
+ * For a stable, parsable form use psc_reason_to_token() instead.
  */
 const char *psc_reason_to_str(enum psc_reason reason)
 {
 	if (reason < 0 || reason >= PSCR_REASON_COUNT)
 		return "Invalid reason";
-	return pscr_reason_strs[reason];
+	return psc_reason_descs[reason].label;
 }
 EXPORT_SYMBOL_GPL(psc_reason_to_str);
 
+/**
+ * psc_reason_to_token - Stable, parsable token for a power state change reason.
+ * @reason: The `psc_reason` value to convert.
+ *
+ * Return: The token string (no spaces), or "invalid" if @reason is out of
+ * range. Round-trips with psc_reason_from_token().
+ */
+const char *psc_reason_to_token(enum psc_reason reason)
+{
+	if (reason < 0 || reason >= PSCR_REASON_COUNT)
+		return "invalid";
+	return psc_reason_descs[reason].token;
+}
+EXPORT_SYMBOL_GPL(psc_reason_to_token);
+
+/**
+ * psc_reason_from_token - Parse a reason token into a `psc_reason` value.
+ * @token: A token as returned by psc_reason_to_token(). A trailing newline is
+ *	   tolerated.
+ * @reason: Output; set on success.
+ *
+ * Return: 0 on success or -EINVAL if @token matches no known reason.
+ */
+int psc_reason_from_token(const char *token, enum psc_reason *reason)
+{
+	int i;
+
+	for (i = 0; i < PSCR_REASON_COUNT; i++) {
+		if (sysfs_streq(token, psc_reason_descs[i].token)) {
+			*reason = i;
+			return 0;
+		}
+	}
+
+	return -EINVAL;
+}
+EXPORT_SYMBOL_GPL(psc_reason_from_token);
+
 /**
  * __hw_protection_trigger - Trigger an emergency system shutdown or reboot
  *

-- 
2.34.1

