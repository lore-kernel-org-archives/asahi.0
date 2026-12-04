Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390619;
	b=nsR9Dq7GbLiG0h+Wbws4KhQa3DbGx/iYUZaHBKUJU2A7u1KotBOY8evPIqoZNDEdbHEj
	 YzVaP9wKEAVZATuekPrviriw9iXlktdTAPrlVOhE/YFCR4naUGKQo/KXHyw9xbV+uAOyZ
	 LoPtDo6CR2JNJs4pUS0VSvV0ElTf9X14LQYdfVdMgB0bGfltUgonhCrJssqfmus958yvf
	 /TTN5LmEH4cqC5AJ6GmlmimeKYWV1rrzX3wMYBhLoXSxpokKKmpFwgD8QC44R8yO+RyZk
	 dQlMDuF/g4dWWUF/qtE5PvKOV4EL1feAkWWu4fQT8UlutGHJ4xBL0nR9SvQqESQ505A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
	b=zS2kjnU4qzOe+aeRvc5eCVMExOH5EaZM3tbXRFN5gsCUVHz8gU8mgM4rbfvPlUU0aSqA
	 ujSxKp19hIjLduc7+cNJvh9wVUKI9CEP5boyb26PqDtcXea+6v1AtosdaudcFSQNbSfPS
	 nnNKLpC4WLg9x8qmJPbJ2J6MLpk3iyLrb8buN6vNmZjhO28uiKm2dYscqeCuiH0IINoZY
	 fEwQ52rJMWewgSXduRcKnw6YOEA1H29A97b02UZXnKTHlvD/i147Lj5e6ivr+fEyLv1yG
	 Vz+9/SieQZcuL+CuSBcmrmLbCVABR/OkCcz2JxdUt47UksypjA+LwOzBnN5SVwlNA5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnqyEAAu;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8E4606A332
	for <asahi@lists.linux.dev>; Fri,  4 Dec 2026 13:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D8E4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnqyEAAu
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso1285616eec.0
        for <asahi@lists.linux.dev>; Fri, 04 Dec 2026 05:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390618; x=1796995418; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
        b=GnqyEAAuhKn54tn8Rq8y7IzgCF8zVTU01QbwAvnlY/edIvez38NoojF5O9YoJK2vVA
         KXFEONoHdDlV2iZC/08NhD4qfQnDOKpLWNbzAafgtMHUuYPDm32YEzmoLmUl5tFQX1As
         LZN9gFbU8Q5hFSCZrGxJsLWJXt5s3XABKP+nMSNdLI/39Z2yVsgKSl7DruobL+gr7jw/
         rQba4NcK4IB7z6lXjav11PJVqjT3QA6Qf+SjNtesBgkfXGQM2JE6bnN/gyhmAMtBmxOY
         ZFVMsFG9IEiQ4JCTBg95YT46iXYoGvvTErmcWZaOLfzPFjDndU+9FK7OKarQ41Tlp51i
         v0fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390618; x=1796995418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
        b=cSmsFfQHbBIsNYA9es/ad2p11KziVPWH3VjAw9BSjCm6vcTcow5KyTCsPWrQsXUB7Q
         OIHRa/7nxczyMFDoNLilXFvHmaKU52rq5s7JGq+4Sp5NqFZ0zkw3b1Uk9Rv1YyDt34k3
         C8ksrPpf2o/V98ukoFoUpAPpxtnSZBovA8ho/4oUUJWM2R+6fYjuO1wY4IuUSLbWxZ24
         UxBbg62XNo+suEml36vXnnbqfxNWtBjH8zsIUhvu5pIPfe4TMatsp5qrwuElk7Y/L+E3
         XjOnXerEo5vM8zRwkBILQjJQU3wL7bE0T+X+Bvr12Bno266Z9SAonpb7izOIWIYuke0F
         Kw2A==
X-Forwarded-Encrypted: i=1; AL+hErE53x3bivhZY7qTH8bxfadfVkMNSvOmAGahcgodpjCDORSc/Iq8HyhDnApVD0Ogo8tXYYIz6Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uE7AO02I20Rp/AHdyUjRZdq/zCWUdaJPTsGLKrQa8BVh7aZU/FZ
	uTURzHfX0YWYcbFRP+526hCqpMxG0GL+QseqhZGEcZyR4AVlOrRR3Y8=
X-Gm-Gg: AZFdTZcBF2B+nzv3gdJxTXTALK35rsHBrzNPnZE+YwUjji0YACDZtQQ2FpjEpaxkSq9
	B7bR69DyTL5oFNhtjKSv6O2Q6MPrgzCZEb59WEniE9uJVJEew6kZ7TzYGkigvbI6Xo4jx4O28PF
	9RzrIMvMSiNXD0qa31KcRGBM/sUlEGqvHqDftVFM/ZaVc2lBbNVxdubjgS6JpNgsMdbe9s+g1vP
	q1q8oK1BPB1ifgK0u7RLtXGDfPxqsmjZG8omHz4sZvPARl6BnmL7pj5Om+yPqXLFBG4OLNaqZwa
	Jd0F+wPCO7stOfc35pI6R+v+9knEOmIAkki5dXKZj3pr0EfUdkOtnO5DsfgNJ4Hzy56yrGrNRJH
	JYz9MsZWywleP/kBc/t28/73x78g4kJW3xmkUi0TYkIfWdGhTBAduSN79s9/tSp0n6q9lgyr0JZ
	MniJ2abIqa20x7oCbgsDXha3DzgSMDFvngJtzFYerMEvth0uWFI7PDujgSpA2rOknAutRuwoOqd
	J34env95LIha5MqL27uNPJMYYsnDgredJsDDcRPqCno7ABJV2VvAAm2wanUrA59MKnQZbQW78XW
	GELjEfYPnPo7cWmz3V/ScX3D9gAe4DqIKV0f5W5NRWa+LcTuFAuZsN75SHM6UA==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr2770245eec.2.1796390618185;
        Fri, 04 Dec 2026 05:23:38 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.23.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:23:37 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
	Antoine Sidem <sidemantoine@gmail.com>,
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
Subject: [PATCH 11/14] acpi: disable battery and adapter for x86 apple machines
Date: Fri,  4 Dec 2026 08:12:51 -0500
Message-ID: <20261204131619.5059-12-atharvatiwarilinuxdev@gmail.com>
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

When macsmc-power is enabled on an Intel Mac, skip acpi-sbs
and the ACPI battery and adapter drivers, since macsmc-power
now provides them. This avoids duplicate devices.

Tested-by: Ihor Odainyi <pv4k@odayny.com>
Tested-by: Antoine Sidem <sidemantoine@gmail.com>
Tested-by: Aditya Garg <aditya.garg@linux.dev>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 drivers/acpi/sbs.c       | 5 ++++-
 drivers/acpi/x86/utils.c | 5 +++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/sbs.c b/drivers/acpi/sbs.c
index f10bbf13c..368bcae72 100644
--- a/drivers/acpi/sbs.c
+++ b/drivers/acpi/sbs.c
@@ -634,6 +634,10 @@ static int acpi_sbs_probe(struct platform_device *pdev)
 	int result = 0;
 	int id;
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
+		return -ENODEV;
+
 	device = ACPI_COMPANION(&pdev->dev);
 	if (!device)
 		return -ENODEV;
@@ -664,7 +668,6 @@ static int acpi_sbs_probe(struct platform_device *pdev)
 					acpi_battery_add(sbs, id);
 		}
 	}
-
 	if (!sbs->manager_present)
 		acpi_battery_add(sbs, 0);
 
diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
index 418951639..2c54c0f67 100644
--- a/drivers/acpi/x86/utils.c
+++ b/drivers/acpi/x86/utils.c
@@ -14,6 +14,7 @@
 #include <linux/dmi.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
+#include <linux/platform_data/x86/apple.h>
 #include <asm/cpu_device_id.h>
 #include <asm/intel-family.h>
 #include "../internal.h"
@@ -608,6 +609,10 @@ bool acpi_quirk_skip_acpi_ac_and_battery(void)
 	long quirks = 0;
 	int i;
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
+		return true;
+
 	dmi_id = dmi_first_match(acpi_quirk_skip_dmi_ids);
 	if (dmi_id)
 		quirks = (unsigned long)dmi_id->driver_data;
-- 
2.55.0

