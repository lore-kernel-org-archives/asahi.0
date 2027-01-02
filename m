Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874303;
	b=v28o0lKvMZcrNnja6Cyb0teoiFYcxJ9bXM/lQhQ4WdgglcsTL5pfprazMIyrMRpvxgU2
	 QC+gqq1GEXI+5o6OiTJokk0QUYUSRPM2Aum9OWAQf+FadhYzhqBHPZY9QBBLrLEimVjqo
	 rSKfnbNtQTARTjWXXb7TF65FqgLEQSlnkssLv/wj+visEH9FrIjLMAb7kbtIEoqI+ymnM
	 p7GZmgsY0CRP+WX6s3oW3UEX45XbgYp15GrNEZSFGBVCRAYesDvPz/cjd7E4I1ncyzRdu
	 VJOJW/FsMCINakPah2C2PWrUz9AWEO/GRDszccAZefJZn9MYjNUrnbrTUB9EZ1rvZsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
	b=B2TTf1Qpj7Hls/U0EDBVPFhqxsRx32oQlNQ/Gxp9WGlEtkHa4qNBtL2+6zmgTpKp0OAq
	 m8R7oEntQVnoOj4oz9flC2Ek9QbJnZk4pSVctvdyhzxImpaJ5MiHLY6lJRCOy+2nPNQZ4
	 0baniMSZ7ajBCK5qZDEavo2/3msmQkWYo9c2Kdf75MGZF/3CNnVHKs/VVsuEmWjKFI+KO
	 RPOEP3jKBKGmm+IAey4QDMaHWZibOiN3HC9iLJ85M6tAdKCxx5exy83KBLeXsL62zOWgR
	 xJuJ0Va+cI6iDIudvq7X7CkbWS3RBQ+XLlGymfM3KSjLdJ3jRGFcUtiq4zTiC+5eOxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iqPNCAL0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bi0Uu8NS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE135606A686
	for <asahi@lists.linux.dev>; Sat,  2 Jan 2027 07:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE135606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iqPNCAL0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bi0Uu8NS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026mY4e3308128
	for <asahi@lists.linux.dev>; Sat, 2 Jan 2027 07:18:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=; b=iqPNCAL0EOXPVH3Z
	h+S0m77SAnMBT0PYHj0K29MycLz5RtW1K5FynOmRDPJVAguYYbAOwgnwyPhDvA1D
	Gp47Kn930V2krNv8YGSAkd4gFVvF/W6gtsiZ//UW5uUKC4vtwjr41kmN+LHucvhs
	v5SdoHURbl2dQ66i+6vHE/iiBGzUDySB8V1p4+QB3IImwVyAze8VquabCy5fIStq
	QU4Jt8f3gO/gcrMqvPvpoELaYBhWStShtjc4U+YHuA6hXMH26d1zYMGfF3vufxMn
	8M5ILsDXhM6dVKifQ/QsFY8d1vAc6XpP/ToUf/xoQj6PsLKInUKttEP2UcLjHMKU
	9Je+dg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxpknghrd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <asahi@lists.linux.dev>; Sat, 02 Jan 2027 07:18:21 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso7788700a91.0
        for <asahi@lists.linux.dev>; Fri, 01 Jan 2027 23:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874301; x=1799479101; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
        b=Bi0Uu8NSe/zo35Tl/4jUOXHRoP4+MPk7fjg6agmBE5ECdxFRokmE/F1pYgLVqC0g5J
         JAJilyhksQT9JHRULfVC1P2GdP5nHzSKbmonE0NRLipr2aoRJXEUxfc4f/qKhFUcFpRr
         +K/xHCN+ELKg5+/ZMUuV98tq+w+3nFwMzxk7+2MLl3B7P7UwKh/Q4UyO5VAZHwRwk1+W
         3BQJ99+Od7KJro2Sd/kcpYdS/EQL4PfHpT96/QhU0SDHsIaSvqzrvDxwRR1DqS78LceY
         2YtOOqMtjr+V1PksS7CcCRbt0mFuzjlYzBzBNAfiyK8FAswIUI4oijdc16GDGPC+njXx
         wHMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874301; x=1799479101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
        b=E+ztRYBCJEOoGAEkDA2c4MBPxHy/qVRgLir4mn1kDRjYyFA9Ryq+4AOE9vHrDab2PL
         47lVIOUGQoGvQGe8vK0CrMMFEK1JLZDKRoL98FcUrh+aaMTgV0WC+uqxx3hPbOGvDCdR
         ZDcNjbHzYnvPJhKMbwPAxN4jMYTRfSGcLI4U4JxHBOJd/z++fEkwvJGeBO/4lLgb/ett
         Mntx5vGi3j+0u9/J/+nUY48OrwcHbdKUxhzQ9lNhW8cdAfSCjnCWPHGwmz00QyxgeIf+
         No2OlJxFh/YVYSCTj0gKIhBBR7YQbWrtt/8FMysQAxAX4OFpS0ywPtWare7wfykwSpqc
         edtA==
X-Forwarded-Encrypted: i=1; AL+hErFkXES6vMr6B/NoLrLm8vhztmAnVH9nIq8ZJcT8vYFnU4bcz0/9vDmLORV5V0Tszostf+6c2A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFRgOM/02Y+qqCoj0xRURtkIym3kPcUKLdakcENOaTxhL+0CMqt
	ykpxxRIKYSUW7OzzUt6vDRoJrFfg+uhTN22RYv76ncO//IDQ96mL/U88bDvczbAR07oe1UbKZlG
	o8wtaO1FbM7JMa5iYUJOjKHW9WH+UZfFskMtjT2iG8jJxWwPldcE6KYc1
X-Gm-Gg: AZFdTZe+f+u6hsZs+HKoWRoJVp3qlZzdAAh5PMkiU7E+eW6p7ITvOOwJKoeY++qMtVb
	0MQDFIXdb8FX0y0kcQphUNZc6AFqU/MFk9Ig9t3OkPdIHE4MOUmOjrEGYLBqo/TdfCnZeBrEPyj
	BQg138yjUrLBkLLSyBQh5pvYS7BMuNyASlAQ3oY9So8sYZKj8efiVN2cDdGR6pPSnwNEiPODJYq
	pjqXx5/Cpp1PyMcNY0Kad67aqW3GDTeRPgm19kV/gnVuhBNJ8+/4x+rF/qB1gNzdJsLQhHChDwn
	jOovJ0V3ZoztMTofdW1b0eJYkTWQCDKRdCUTr2KgXITR46BNdXJNydzgm9Ip7yF70GaWDrY0h4q
	Cus6xs4ASAIKcnfKNPjKwvQZx+E/7mdAqqbgAgFuNM0cPY+L1oWXrkhr6M9J4PvEBc2GeYdJuFd
	QA/L3LBmrkIOWr9inVZQ==
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr28680949a91.61.1798874300747;
        Fri, 01 Jan 2027 23:18:20 -0800 (PST)
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr28680919a91.61.1798874300154;
        Fri, 01 Jan 2027 23:18:20 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:19 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:41 +0530
Subject: [PATCH v18 1/6] power: Extend power_on_reason.h for upcoming PSCRR
 framework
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
Message-Id: <20270102-pscrr-framework-v18-1-51cecce4faf5@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=bcf+w+PB c=1 sm=1 tr=0 ts=6b38a4bd cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=QX4gbG5DAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=7kjejDXy1mYeYQkWB3oA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=AbAUZ8qAyYyZVLSsDulk:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX5nUuIWeaVEep
 muGpvc6cfG/V3m/426sDkoo70BNzj9o4W0nvy1cRkYUaJbY17uUXMH9zp0u2bfcLywOO02nh0Pj
 YPA+ekliATBcF/7IT3RawzdOFJ2UQ7U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfXwKJx/qCfsU9u
 nHNeaHJx3Zmsi+HLJsH1Xr1zPL2hPKgTJnrfPyyTxrM/EZxBn2qfKMZAsNiRoXD7OfFqCr7rrKe
 4j7gVAx31vURAEMpNmyF4uNJKcfJbSQiGjVm/vnceG+DxS+WZKW6nFXiGcBdxwF2UN+umROsC26
 8UF9H2zAkf8eTNH2s4Vgkud/B51EcB79VcMdayyhbC4CmH2uCi908Qs6EvL7yYRb7vf0b2SJW+b
 ClEn82kCPYVUNzxwr3J4cS9tzy7y2S8uR3KWQO0b6/J/Fup8uFoi09ORVTiv206S+1EtbXlSic9
 yV61mMHxaHyCNMfmvfh1aqW/yFxCphCHyM0RkqdflD+K2JmJQAOtTKFGzFxwJ3gvgsxX+WE8k4U
 CQjMTVpwYdQno1pQXZQmhwNBu2z+Wliv7WVu+y3GQ2kFS2PmzcENYbv/lNc7JRIPOxv3/HEEyHI
 hOaifp0CzezWe6w1z5w==
X-Proofpoint-GUID: VGDdJ0tU3Cm5qFwX67uR3vQHD6ma94D9
X-Proofpoint-ORIG-GUID: VGDdJ0tU3Cm5qFwX67uR3vQHD6ma94D9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020028

Prepare for the introduction of the Power State Change Reason Recorder
(PSCRR) framework by expanding the power_on_reason.h header. This
extension includes new power-on reasons:
- POWER_ON_REASON_OVER_CURRENT for over-current conditions.
- POWER_ON_REASON_REGULATOR_FAILURE for regulator failures.
- POWER_ON_REASON_OVER_TEMPERATURE for over temperature situations.
- POWER_ON_REASON_EC_PANIC for EC panics.
- POWER_ON_REASON_EXTERNAL for an external reset source.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v12:
- add POWER_ON_REASON_EXTERNAL
changes v10:
- add Reviewed-by: Sebastian Reichel ...
changes v6:
- add POWER_ON_REASON_EC_PANIC
- s/POWER_ON_REASON_OVERTEMPERATURE/POWER_ON_REASON_OVER_TEMPERATURE
---
 include/linux/power/power_on_reason.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/linux/power/power_on_reason.h b/include/linux/power/power_on_reason.h
index 95a1ec0c403c..13e61ace14f5 100644
--- a/include/linux/power/power_on_reason.h
+++ b/include/linux/power/power_on_reason.h
@@ -15,5 +15,10 @@
 #define POWER_ON_REASON_XTAL_FAIL "crystal oscillator failure"
 #define POWER_ON_REASON_BROWN_OUT "brown-out reset"
 #define POWER_ON_REASON_UNKNOWN "unknown reason"
+#define POWER_ON_REASON_OVER_CURRENT "over current"
+#define POWER_ON_REASON_REGULATOR_FAILURE "regulator failure"
+#define POWER_ON_REASON_OVER_TEMPERATURE "over temperature"
+#define POWER_ON_REASON_EC_PANIC "EC panic"
+#define POWER_ON_REASON_EXTERNAL "external reset"
 
 #endif /* POWER_ON_REASON_H */

-- 
2.34.1

