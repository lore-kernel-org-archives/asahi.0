Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874346;
	b=bsuWlkosoKLdLid6Sc/I6nla7DbeUJqx9/dO87jZthQqBgWJxn21J4Hm1qNlu9MMXp/C
	 uOdhxstXw8L2QuIOwUs/cJVuIdmVD5CgRAgjf+14YXSvL8hw2Mka0IK2/bOvLTqcwrEKs
	 bQ53nnZrsOO//Swe0WE8ENgKLtDwMWuMWIHHMySNXWRvCT8jvBsA1QTM/DhrGsKQIgB7C
	 1iiWqdiJvH+XuAyXi7x9Y2umgRwzIw1rwqun46gIgd/mawsil7+KLulSQYppHLbjxzpmQ
	 06qte0jrzRMlrSG9TJ01r+2R6gfytMalpek4n25a0+Z3Dbj4ozbebHf6QCf9QrhyH+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=;
	b=fyDzbrA/9/0Qx9j2CKHvFZ4pi/I0B3dPaJp+XW7s1BWtPTRm4j5Phd77xULnbrMrxACc
	 ztkUOTc8BbQJs+VOa82xZ7St5TnRiPD8VpekTQRVJEhCqQE1OvN25CMZdvVlN9+qsyuUc
	 /cFA4CkjRwecfcTOExAdyneUmv7BqlamwOEn0dVaPlTwwNqTkq2GDPNMlpyLsTzDQah82
	 r2lSHGQNTL6w16oX2Tzyu81ptTZd5UWW73tjGcRapYKkbwAp403hd5Sd4gmnSDUH7MbPH
	 5kfhzIKTaCMpZtW9hdB1+ONklxbPlvLdWZeJO45w6EoE/Iz6RGmYxqIRT+fSwyPDLgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9Jzm6MO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBlRUq8k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2DC606A684
	for <asahi@lists.linux.dev>; Sat,  2 Jan 2027 07:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2DC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9Jzm6MO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBlRUq8k
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026kARe578642
	for <asahi@lists.linux.dev>; Sat, 2 Jan 2027 07:19:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=; b=j9Jzm6MOV9nONeMp
	3H3cp0akeELOj4omT2XfIZs/FNC6YATbEAz7y0D2OppAXOiDGCsvDyA45Uj4a+Cs
	IxSf2mc3CAVlfPxKWFuTIm3V6o/FqB60qD/wMZLCfgDTSDhcf0srQXPqASg0XYnW
	tsNxZXImkJQq3LzUCPkTAaBWS9TTgzq5vQTQarCJfPF0xd3kMHPjAhqHyCLQTTIN
	e7oA1h9ngJxm52TUkF6f5eSEgjqDsLzXfFzbEh7zO0LR8YnUaa8Ey3GuvnO4c4aj
	uzPqGIZU/313NM+HhkkVAPQcS24xLc4TMeNOF+7y1QXPoyPtCDGYYpWJkJOGzaBH
	Zooobg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxsm8g9en-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <asahi@lists.linux.dev>; Sat, 02 Jan 2027 07:19:05 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so9900069b3a.2
        for <asahi@lists.linux.dev>; Fri, 01 Jan 2027 23:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874344; x=1799479144; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=;
        b=fBlRUq8kY0Y1h1i0VbJyjR7IPdY59CAY7D2hVGyr6jFugswz1sfayqxnYWnlj0l5pg
         TosMUmkf8Eai3+QqngEMMFATkoSgIuM6pNithtZtm/bGozQRBhd+36KpM9a/B+JNuLmt
         jr8in5ROQeRHkgX+73MFEYMUN00ytbrCa4tF2WjE8ZV0rp2rkR5ZugaV/4SGLuLAn3EB
         1qyohUAUwP8ekfQsyDfe9mMNtfaN+ZL1T8EhU4axIeY8IVQ7Dcz+kWfjCDW18AfrFpDX
         uVbDE4bbbE1VapfZQN483/RTv31wwpY241gG6mtf6iS7h48rI3IEpJ5glieMWltJeYM1
         7DBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874344; x=1799479144;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=;
        b=teIT6q0FmbPI/YtglioArFfHL6RXsuyn7Zaq+hesJsSPO+K/XtysCLj4mugugxV5Ij
         3zyqTr8LUl+2AooXLWaL+0wtmbNJOVjJZmnlK5WRJYNTBXXhFOw8xEZljPWAPXnMKUcz
         eZw7jUy43JqJs4tHlZrIxtUUoUCilGjT1f69qPD0QFbpLQ4rBl4GULDFB2RArVVVL3OY
         0qpOs5YAkFKItyMjM1DCBnAcAMdiMeGlYRSpop0NJBLeuhAwMQhVa0akmUMgbBePr0Ag
         /ek2zNr92Qg8UhUWr+NfD+3wCfDYwxW7EFe/rgk4ffvyB+LnPkB6TxpFG4UCZQIvazfS
         sqQw==
X-Forwarded-Encrypted: i=1; AL+hErEwx516g/G/tz7gbRfxG+QSHbjBKXt0Ubheds32KLZj/Q5FZTw9/d2No0HxvC9gtyTEQu3qNQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uElhp/gHSqjfJMlZxcPtNLqZlfCmtDqqo4uyTTt3a1zhf2cSkjg
	SNEipSo9CEL0Lh29JEykeE8H9RBMbDVNchVhElMx7xhm+LAFY2grOTbHRwvVxE2zOKShkJwwiIK
	3ZRyGl9QOgm45Y0ObTtjYzHIOBZLY4pGHHmYGuOwhL+kFwqzUprFDXDeM
X-Gm-Gg: AZFdTZfeH6OmlOK1D4AahciiWQzTrQkb92gcE65jvpXwSVK7oqY/SZ/RJA905etncUg
	PtgTY+9XdZI7blAHXZyp7wA1x6XAFoJqV1WTJMvfd/12RDb2rhDzyLTomR4Pnrd7x3NGdqUXCWV
	Q9qtTYsNyTrVywupMKVvIEu+3imM2fWSwFKddaInrvfxgMzrvH2PnuMdSrKExhkI6pFjKn3i/ut
	Sre1/Rg1pyP2IFqwwFEpiAhMnhGqNxjevn1Xf4XuZkKitUp+jrVKKHD0w77ijqAFWOUDjBdwasI
	wAzP4y3zpH8Y+jxAICx2Ii9jq/GdLJuShdb+20wlb/3im8P/C3fA70a0dnBalX+Z3tNwtGF6ZKC
	u3i5Ir85GlLGs1X+NVuhfM9x067BYvOmaxCeYBdvzFMWSBh4GD0STfoSS+limtiuPd0qaW9xX7u
	WEJRJgiFutf7+rs992jQ==
X-Received: by 2002:a05:6a00:3392:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f274e00e67mr27383525b3a.35.1798874343872;
        Fri, 01 Jan 2027 23:19:03 -0800 (PST)
X-Received: by 2002:a05:6a00:3392:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f274e00e67mr27383506b3a.35.1798874343209;
        Fri, 01 Jan 2027 23:19:03 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:19:02 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:46 +0530
Subject: [PATCH v18 6/6] Documentation: Add sysfs documentation for PSCRR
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
Message-Id: <20270102-pscrr-framework-v18-6-51cecce4faf5@oss.qualcomm.com>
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
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfXw1rawNwUdzjr
 piwszchEceu2/8p24Af8fPUThRPIs4QJ1IQvomJPyCcdnMRHuWNcrye217YQGRDSzkEXQxvVfpS
 AcppYWm+bk1b1s5c3cVjKdvbiHsS6bE6t2ROfU/dUP6OJLNfYnVSbQANNADyTVwpnoXwiRh9Nw9
 wQ3jCujkQ5I8h7IfXJlIWdYaIX2UU5BTB0eY3FPT60AndVXEGdvxTVa0XU9BQMPfzJnV0Tjd11N
 lNKPjTN6o/KfqvdVq+gPBWlOXxGY+IHEZuUWmJa5Ry15ZGzTkewdbD7tPFO/77D49psdsG0t2l2
 AmGNrgpVsuu9QkykyHydrm4kpuVIYogLMTqhRKQNtiXxM9fSltgtUn+yz3vxVA+zNIHIwCKnWs+
 Y1IZux1ZbYaSJGGrXoDuG2sJp4dtSjU5a4e83rAcPKFgn+L5RdNxegGfBFDqtDnImrANbzZFID5
 aeq/doSlo2mQNlcx9mQ==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX9d1O1PMSZHV8
 6C3THW39at04ZhhRU7D6cpH1Iql+Lg/BFCxM+Uz/e7a88Z6QLk0xGGr6/xaeAY3BgRui9ly/F8q
 8BBR3z0zrEUxQ4nrtc038i5F9Dxvcp4=
X-Proofpoint-GUID: QNVMHQdUncrOWVsbst3BhjmMnQVC1nau
X-Authority-Analysis: v=2.4 cv=M//YuCws c=1 sm=1 tr=0 ts=6b38a4e9 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=eG3WmpGALsbKIvMRAg8A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-ORIG-GUID: QNVMHQdUncrOWVsbst3BhjmMnQVC1nau
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 bulkscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020028

Document the Power State Change Reasons Recording (PSCRR) sysfs interface
under /sys/kernel/pscrr/: the per-provider directories and their name,
device, reason, caps, supported_reasons and record_policy attributes,
including the stable reason token values.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

Changes v18:
- Bump the ABI Date: fields to January 2027.

Changes V17:
- Add Reviewed-by tags from Daniel Lezcano
Changes v15:
- Add Reviewed-by tags from Matti Vaittinen.
changes v12:
- rewrite for the per-provider interface (providerN/ directories with
  caps, supported_reasons and record_policy)
- rename the file to sysfs-kernel-pscrr to match the sysfs path
- refresh KernelVersion/Date
- drop Reviewed-by: Matti Vaittinen; the documentation was rewritten
changes v8:
- simplify and clarify example sysfs value comments
- add note that not all values are meaningful on every system
changes v7:
- document expected values
---
 Documentation/ABI/testing/sysfs-kernel-pscrr | 108 +++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-pscrr b/Documentation/ABI/testing/sysfs-kernel-pscrr
new file mode 100644
index 000000000000..6509f8e28037
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-pscrr
@@ -0,0 +1,108 @@
+What:		/sys/kernel/pscrr/
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		Root directory of the Power State Change Reason Recording
+		(PSCRR) framework. It contains one subdirectory per registered
+		reason provider, named providerN (N is an arbitrary, stable
+		index assigned at registration).
+
+		A provider is either a hardware reason source (a PMIC, SoC
+		reset controller or watchdog exposing a reset cause) or a
+		recorder that persists the current reason across a power cycle
+		(e.g. an NVMEM or RTC scratch cell). The set of reasons is
+		deliberately not collapsed to a single "winning" cause, since
+		resets are often multi-causal.
+
+What:		/sys/kernel/pscrr/providerN/name
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RO) Human-readable label identifying the provider, e.g.
+		"pca9450" or "nvmem".
+
+What:		/sys/kernel/pscrr/providerN/device
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		Symbolic link to the backing struct device of the provider.
+		Present only for providers that are bound to a device.
+
+What:		/sys/kernel/pscrr/providerN/reason
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		The set of power state change reasons observed by this
+		provider, as a space-separated list of reason tokens (an
+		empty line means no reason is recorded).
+
+		The attribute is writable only for providers that can record
+		a reason; for a pure hardware source it is read-only. A write
+		records one reason and accepts either a reason token or its
+		decimal index. The tokens and their stable numeric values are:
+
+		==  =================  ============================================
+		0   unknown            Unknown or unspecified reason
+		1   under-voltage      Supply voltage dropped below a safe level
+		2   over-current       Excessive current draw / possible short
+		3   regulator-failure  Voltage regulator failure
+		4   over-temperature   Unsafe temperature detected
+		5   ec-panic           Embedded controller (EC) panic
+		6   power-on           Regular cold power-on
+		7   watchdog           Watchdog timeout
+		8   software           Software-initiated reset or reboot
+		9   external           External reset input asserted
+		10  rtc                RTC-triggered wake-up or power-on
+		11  reset-button       User reset button
+		12  cpu-clock-failure  CPU clock failure
+		13  crystal-failure    Crystal oscillator failure
+		==  =================  ============================================
+
+		The numeric order is stable ABI: new reasons are only ever
+		appended. A provider may support only a subset of these; see
+		"supported_reasons".
+
+What:		/sys/kernel/pscrr/providerN/caps
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RO) Space-separated list of the provider's non-default
+		capabilities. Being readable and storing a single reason are
+		the defaults and are not listed. Currently defined:
+
+		========  ==============================================
+		writable  the provider can record a reason (see "reason"
+		          and "record_policy")
+		========  ==============================================
+
+		An empty line therefore denotes a read-only, single-slot
+		provider.
+
+What:		/sys/kernel/pscrr/providerN/supported_reasons
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RO) Space-separated list of the reason tokens (see "reason")
+		this provider is able to report or record. A provider that
+		supports every reason lists them all.
+
+What:		/sys/kernel/pscrr/providerN/record_policy
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RW) Policy used when more than one reason is recorded during a
+		single power cycle. Present only for providers that can record
+		(see "caps"). Valid values are:
+
+		=====  =================================================
+		first  keep the first reason recorded this cycle (the
+		       root cause); this is the default
+		last   overwrite with the most recently recorded reason
+		=====  =================================================

-- 
2.34.1

