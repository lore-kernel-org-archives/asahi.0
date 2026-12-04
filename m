Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390562;
	b=1UIe3a4aRgav1aQxKRNFrQZ1JX8cTj1m5VIPWu3nSb8b0OlMyAXX3k8K9AmlFThh/c/k
	 IEDUARIsFCl+MKi+T/M/ACc5TI8d9QbmpP4ov3dqeotw7wEVTOw/kjyJf8HJLnjwy9xDD
	 gmw2PZD/BdQ3Hpa7uuLykgMiCKZTOkQG+Z9BWG+Fa3emonLg+N3cHJNnKL0lRRGpBRb5G
	 chFgggqC2/k8AYN79ynWAWM0lECWt6ph5WAzb7F3DiAMbA9Se9ZBPWc7g7XLEY4Xb309x
	 XQkgHTcyJdnIKQ8LWiO3mo2GqaE+aLtKMPCy0GaVAj8yNjjun4JtB9BCclIus1M28xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
	b=BG9DMwh7ILTwffzl+rnu7aM/b967sqyC/6P4/XkIYNr2FXbO5ZJ0jLW58zm6720VZLHc
	 Ni59MOkgWqpG48ta628PJngL7yrMb/43Qm8qZ+vEZ9pIXdaHuZG0nvTOA5t9xc4ZqQTxt
	 3sQF0IDocH/a4FGizW5ilu4cgSwVBjnYs3WaMYSmwP6NTjUYlqaVvDITdnMLMUwPaRQXY
	 qzW9MKN3x1d16VkZmCGFxun1KuMeWr5IJSJIuQbiud6ERzeUp8YPfCyFu0CkAMM1ZW51I
	 TRu9b9mxYiqq3gYng5L2zcZX/37aP278tTK9QRaT9E3zxHfibHSTWFJMZZyyGkJYf+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqn+zfVR;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3828606A339
	for <asahi@lists.linux.dev>; Fri,  4 Dec 2026 13:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3828606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqn+zfVR
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c336eab8so2634049eec.0
        for <asahi@lists.linux.dev>; Fri, 04 Dec 2026 05:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390561; x=1796995361; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
        b=zqn+zfVRPsDPb8z1FVrEp6OAu3l0ZfYdPsub3ax+52ZgHsfmJfWgBuuFsIBlQN+X7D
         ED0Hl3shnxgFxC1InCLhXUNShUBq+o5ZSQs/kvmnyfmod1mFZOqacpGJuWs5hHvzK7DO
         ZPG1ZzXDSbwWxYvoNJWuKMeFIsjWmSkSeWeE8EPCTIVbUmTcahNfgeVqdTc3UohxCjAm
         Fa6lDhX2a207SZGO12HAmJ+o1//mzS0GWuMDgD0zTFemPXSgxC4fWkmvBdCtonTjfdTr
         eKHJJmGdw4wpg75OA9x9VH2Tqw4W1QVDryyCcsoTEGEpeAIQ/8Avcj4biERG/T5YNA+5
         fWng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390561; x=1796995361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
        b=wwRZUPDn1h3e7zb38IJkozS5hdm0f7ufABT6IXPSO7CrjGSsndb8ZD7+5fNnAAiODZ
         h7V3ZnCDbC92QEaEeBeGhhNjr2gphe0zJP86fzAsysfTh2xVmora2Bm24SsGEsHAdgHg
         X3WqGswB1SYTJE/FABPbAYMlmY1iX12R6il0ptSLLUA2eucfzMQw/IIbWs1xJLOFaoeH
         z9u97XdWWnnhaOKAIe62TKlcwNQztKoA5jcE5C0GxF4Exy1ReuEfon7cuIHqowMRXycc
         RxZRLheaxmIS1Dxc7OQBBBu0iFg2NIJqBKltY1LCE+cBL1WrBkn4KEtLilQR97nNxBVS
         inXg==
X-Forwarded-Encrypted: i=1; AL+hErHc6pl4HMENH0wxVHp/5v1VxAhZutj/U27D9t827bB22o9LN0wXbIaRZMRGM8hxU5FRRXiKmw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFzVyRC6Ds/aqajI0F25z+tQXs8hW96NOob2s7m7FynqNKFPU5V
	wyvcz1lPU295CBi8kT9JWFaK2fUQEpQw0o0kgwj+8cq7b970AZqqrAs=
X-Gm-Gg: AZFdTZfHQPkfY8gk6CFZhcP9MbxwiqjHzoXFgPFuK00rG6Oh16KIbJJpvS/464WieOR
	+pCbyAZvIiMWPfFrRjvRFC6sqNHzjIJDVHy8NkJBGNcW4W6aB9GauL7Gz1z/SWnGcvYJGInEEdU
	m3ps2BcRPB3pW62YREly2mwrOniFnltgulTGfZfCBe97HVTZmPm6LRv2lgTM45sK8coG8qpwyBY
	dwzty7i9VlRQL7jR1HsDEsS+TkePkBo231YPC1DMjIvw6mUjsdL7g2kniz3mOL7ZXutWLW+EgT7
	EYxUzJ45zY/nDfxKlncbXKUDAGIUiQS4oUcXnWAT4jdjpMCOwUUcZkaj17daRfb+TO1Zw+KzSox
	v00ixrtkmf4fxhG6QFvK1JFl4C6+bw8IR24gnSj5REHLdkaeCGnHcz1yn53KRbLgPiDguW5Y5gf
	rJQdXnIdysZoJpBQYOv6zY94G2NHhduGVGFbdCtkPkPZYFYkKGVZjcO/Gglmn/4wFpAZN3kqp6D
	X4MJYnYNstG9oYMGmeOjIf+MkyNQCjOtltdGisBEUNdoGDM4UQHzX+jPpsNd0qMcPd8vPqGbwju
	+NSWCgJRRszDVqHlBfyvsKPz2Ixmzo04xWnhGoOSqS5xiH0yNE2qWGHpQvxOOg==
X-Received: by 2002:a05:7300:4312:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-38742d574b9mr7045174eec.13.1796390560687;
        Fri, 04 Dec 2026 05:22:40 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:22:40 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Aditya Garg <aditya.garg@linux.dev>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-leds@vger.kernel.org,
	mfd@lists.linux.dev,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 09/14] treewide: disable other rtc's in t2 macs
Date: Fri,  4 Dec 2026 08:12:49 -0500
Message-ID: <20261204131619.5059-10-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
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

The CMOS RTC and the ACPI TAD clock don't work correctly on
T2 Macs. When macsmc-rtc is enabled, turn them off on these
machines so macsmc-rtc is the only clock.

Apple also uses RTC to update NTP instead of wallclock so we
do that also.

Tested-by: Aditya Garg <aditya.garg@linux.dev>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 arch/x86/kernel/rtc.c   | 5 +++++
 drivers/acpi/acpi_tad.c | 5 +++++
 drivers/rtc/rtc-cmos.c  | 5 +++++
 3 files changed, 15 insertions(+)

diff --git a/arch/x86/kernel/rtc.c b/arch/x86/kernel/rtc.c
index 314b062a1..90f24e6ce 100644
--- a/arch/x86/kernel/rtc.c
+++ b/arch/x86/kernel/rtc.c
@@ -3,6 +3,7 @@
  * RTC related functions
  */
 #include <linux/acpi.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/mc146818rtc.h>
 #include <linux/export.h>
@@ -101,6 +102,10 @@ EXPORT_SYMBOL(rtc_cmos_write);
 
 int update_persistent_clock64(struct timespec64 now)
 {
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		return -ENODEV;
+
 	return x86_platform.set_wallclock(&now);
 }
 
diff --git a/drivers/acpi/acpi_tad.c b/drivers/acpi/acpi_tad.c
index 45459a4ca..a13716451 100644
--- a/drivers/acpi/acpi_tad.c
+++ b/drivers/acpi/acpi_tad.c
@@ -28,6 +28,7 @@
 #include <linux/ktime.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/rtc.h>
@@ -845,6 +846,10 @@ static int acpi_tad_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		caps &= ~ACPI_TAD_RT;
+
 	if (!acpi_has_method(handle, "_PRW")) {
 		dev_info(dev, "Missing _PRW\n");
 		caps &= ~(ACPI_TAD_AC_WAKE | ACPI_TAD_DC_WAKE);
diff --git a/drivers/rtc/rtc-cmos.c b/drivers/rtc/rtc-cmos.c
index fa04ece15..f930a36d0 100644
--- a/drivers/rtc/rtc-cmos.c
+++ b/drivers/rtc/rtc-cmos.c
@@ -33,6 +33,7 @@
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/spinlock.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/log2.h>
 #include <linux/pm.h>
@@ -944,6 +945,10 @@ cmos_do_probe(struct device *dev, struct resource *ports, int rtc_irq)
 		.priv = &cmos_rtc,
 	};
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		return -ENODEV;
+
 	/* there can be only one ... */
 	if (cmos_rtc.dev)
 		return -EBUSY;
-- 
2.55.0

