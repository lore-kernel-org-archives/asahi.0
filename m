Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370216;
	b=n7QP45b7Qer6L30mRqDNm9dEc8xahkpDm4i5rKIjPmuvBR7PBKOEV7q7zZqgit4Xmb/d
	 U+mHv4UqBt22IdWib+fgYSbxH00drMJ2X4tYbbikSynQtgocMzF0fxhdtk6iYAYLMOkfe
	 3tVfiYXpNXFw8kpI6qsCRrm4SqWR38ruxtSB/vY5OSmwAO28ePIdU+XBYPmuj23MKX4GQ
	 B3pJ2qtTdbUIq6pMt6IEToZ9LQ63en2O+l5q1xnEdZPwnZBdhG1f5pLY5cT87qrp3c+Wu
	 ID4Bi+WkHIKFt0KzJBdHuoa6JVgoUWCYAmjSJI6tVaro1uul5QrvwhlLSmbVin1s7NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1gDKI2auy6Mdlt7D7P/Db2B7MKb+J4m229LRhAlM05A=;
	b=BXuZb4rmKXWz1/hEleasoLsb4qgKLaFwF2zT1BZ3cXk97+MKEqyFxj12eunBytZxHgy8
	 KI7ySpSKm30G2v0xBqTgtMJH9HJkF7jXvVYoR93cXgL4oFJGL/hsi/koaJ6+l80CL6KfB
	 Ds8pZrHRfemo0cGquxb7+2yfyCGBN0q7dem5YQmtbyCrhxRX0qJTqXeKn5ikzlzHFkO3g
	 GVb2o0++VyZaxv9Nc4HWE8X3ginqMcnPGGMVI9VNoU+Vp7dE7xEiRcOTWmAGamfLVqK8b
	 YeR3NsrvhpeocJ5SHTI35Q7WCweFS6WeHI01PPB4Bla3qyIZEmAG3uxW+P0P3Xn147w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPG2Za7R;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F1A606A6A0
	for <asahi@lists.linux.dev>; Fri,  4 Dec 2026 07:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F1A606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPG2Za7R
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso5400795e9.1
        for <asahi@lists.linux.dev>; Thu, 03 Dec 2026 23:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370214; x=1796975014; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1gDKI2auy6Mdlt7D7P/Db2B7MKb+J4m229LRhAlM05A=;
        b=OPG2Za7ReqwGAOxa7vn7yYSZIVGpSpyGmkm+7z7nu6q/+2uFsZpg/Ix+TJwfk7WVIY
         AsmnWCCtbYY3/c5b0QV3Vum0CoGBLdXDjvHDgFCxqTZ4n/Ax0Q92Rpzc/ouMhuK3mZMi
         0UXCB/l+OPM5XWkePozfG65lM4GKRoDjH9WVc0fsfCJ16U7Yz3tB3e+CNDLpd2uG9R1u
         uheS4yh+JHrbCvYLwavkBjVGE29OjneAUP9OFY4+nAqBlSTuB6Tx62AUCqkPQpClyE9x
         FHeSTNZz5br2YlA+mzxkASdG36Dqk7V9OtVDdsMZjjR+YTowR6dsMptarwHYpOwta9yk
         OD2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370214; x=1796975014;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1gDKI2auy6Mdlt7D7P/Db2B7MKb+J4m229LRhAlM05A=;
        b=jzdvktB3nlGb4sXSI/y/gEAa9QjRHzCsHV7TUUO3GZOpP7kpoHmEit8uem+TIlosV7
         GrAwvWYKtvrFZInuZAX4EWJ3Ql13lAuDTpdHVEMb//pZCi+h8dh8GqDO+Iucxxl+3XpI
         Tq8HsTux4h98lC9IoTEXud6GdvilWo5jVuMnVRClqg/I9fpwCVdFMlWh829XnECnMGOf
         SOK9QRSp2otiYAoxvlmn3ZrKGaC/nTIRuDuOELfdQmOVk5K2ZCMpa++kE3XKfBcjW0/a
         vxz4JyidiMCC6sToBs8aVCB+0kNjiJuJ0dl2q11GGoZwHtoODmyqgGnp5cDBAZt80bH7
         +jtg==
X-Forwarded-Encrypted: i=1; AL+hErEfeTWTyXRL7Lh6eGz/wJlcLftP2wWgEXFRh7OYAWBwbVYj1Y86Ameyhcxu/Wjssc0iRiSowQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Zesgf3zv4Wv6vwtxIzoDc8oi4NW4jqQ4hfnSRmBVowyTdMd9T
	ll47O4nQ0hp8XD3C8YtWKPkvLLUkb7HqCkn/QrfXXxwmqCUcXVpAVwCW
X-Gm-Gg: AZFdTZdRb0j0z2nDqfkDwuuEFRcntK5cCT5xPIZ2j/AU8ZM30O+ZPRhlFX+M67Jby36
	wHHSRMhmjliEB38gAsDxYakfjf+G6PNY3iEDDuNZLTnQBJfVPBklNeCXy0xCFQpIgZVLvqf41tC
	beoOyZP7BKommMQxhY1K9KRJdi6lG+9CWlakJU2EIAw6XP3Z9UzGLjqNaiq611j0QsmePsXthgQ
	QqSmNgqJmi8nWuYF4XPu0aEnJhmA0vjrQpefHasK0PhTunsBtisBaK5vPCeaWeAh2H1hXw+bZY/
	H9sJG9BNd7i7h0l3sKBxzhDt13mdc1kPI3chAWroclZX2SEQnaSaPth9qpsQUEIA06aY77unuYU
	Khx5Jn8KyRnDtzQyQoh6aPfN1iqnDIQcPyMEpTMqRqkUqRJwe9VtEblbrehd5zo80vh4iERw44U
	zCH+lXOYzfRNmRbeCqltBsG/VgnA/w2Y6BHLC/RpPcjscIC5aAJLy693D7CeA9sF4LUXpTafI5a
	8PzZJ4f7bjw8OG5mZygf5k0sO79kyBSwLhzfBf3RdZIBx/CgXMiyBuhoU3c//Wgo7GemAD3BJzx
	8md2q0Hwu6ctpzIICK94OcX3jw0nu7C6hkHR2JmsO+fdylSWUe9rgp4SsutQG+Cws27ZB6wUVCM
	Sm3sZvB/5klJf26wcZsWNQ+xI1kZVKosWUxalHA0zM1tQ8A==
X-Received: by 2002:a05:600c:3487:b0:4bb:6752:8413 with SMTP id 5b1f17b1804b1-4bbeb8512d4mr16755845e9.8.1796370213560;
        Thu, 03 Dec 2026 23:43:33 -0800 (PST)
Received: from thinkpad16.ts.appmire.be ([94.110.48.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm129692405e9.1.2026.12.03.23.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:43:33 -0800 (PST)
From: Jeroen Trappers <jeroen.trappers@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	sven@kernel.org,
	j@jannau.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	neal@gompa.dev,
	towinchenmi@gmail.com,
	konradybcio@kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeroen Trappers <jeroen.trappers@gmail.com>
Subject: [PATCH v2 2/3] thermal/drivers/apple: Add T7000 (A8) on-die temperature sensor driver
Date: Fri,  4 Dec 2026 08:43:27 +0100
Message-ID: <20261204074328.3741080-3-jeroen.trappers@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
References: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Apple A8 (T7000) has the temperature sensor blocks iOS drives with
its AppleT700XTempSensor class. The per-sensor register offsets are the
sensor-offset-* properties of the tempsensor0..4 nodes in the iPhone 6
device tree. Each sensor accumulates samples between a start and a
freeze of CTL0 bit 3; a read freezes it, reads the result word (bit 31
valid, signed Q6 degrees Celsius) and the sample count, and starts the
next interval, as iOS's timer callback does. An interval is never cut
shorter than 100 ms, however often the zone is read; readers in between
get the last sample. A sensor without a valid sample for 5 s is
reported with -EIO, and one disabled since probe with -ENODEV.

Only 32-bit accesses are made. The driver never writes the trims,
CTL1/CTL2, the alarms or the SoCHOT thresholds, never sets a sensor's
enable bit (a sensor the boot chain left disabled is skipped), and only
starts a sensor once a thermal zone using it is registered, stopping it
again on unbind. Sensors no zone uses are left untouched.

It is a thermal driver rather than hwmon because the zones drive CPU
cooling; the readings are also exposed through the thermal hwmon bridge.

Adapted from Berkay Kösebay's out-of-tree driver for the A9 (S8003),
which uses the same block. The driver was drafted with an LLM coding
assistant and reviewed by me.

Signed-off-by: Jeroen Trappers <jeroen.trappers@gmail.com>
---
 MAINTAINERS                           |   1 +
 drivers/thermal/Kconfig               |  13 ++
 drivers/thermal/Makefile              |   1 +
 drivers/thermal/apple_t7000_thermal.c | 295 ++++++++++++++++++++++++++
 4 files changed, 310 insertions(+)
 create mode 100644 drivers/thermal/apple_t7000_thermal.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 667f9f37b824..049c3b8c8377 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2146,6 +2146,7 @@ L:	asahi@lists.linux.dev
 L:	linux-pm@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
+F:	drivers/thermal/apple_t7000_thermal.c
 
 APPLETALK NETWORK LAYER
 L:	netdev@vger.kernel.org
diff --git a/drivers/thermal/Kconfig b/drivers/thermal/Kconfig
index 810eeccedfba..4a2190b9f4a0 100644
--- a/drivers/thermal/Kconfig
+++ b/drivers/thermal/Kconfig
@@ -432,6 +432,19 @@ depends on ARCH_MEDIATEK || COMPILE_TEST
 source "drivers/thermal/mediatek/Kconfig"
 endmenu
 
+config APPLE_T7000_THERMAL
+	tristate "Apple T7000 (A8) on-die temperature sensors"
+	depends on ARCH_APPLE || COMPILE_TEST
+	depends on THERMAL_OF
+	help
+	  Thermal zone sensors for the die temperature sensors of the
+	  Apple A8 (T7000) SoC, as used in the iPhone 6 family and other
+	  2014 / 2015 Apple devices. The sensors are read with the
+	  calibration the boot chain programs.
+
+	  This driver can also be built as a module. If so, the module will
+	  be called apple_t7000_thermal.
+
 config AMLOGIC_THERMAL
 	tristate "Amlogic Thermal Support"
 	default ARCH_MESON
diff --git a/drivers/thermal/Makefile b/drivers/thermal/Makefile
index 3b249195c088..f2b6cbbe3307 100644
--- a/drivers/thermal/Makefile
+++ b/drivers/thermal/Makefile
@@ -64,6 +64,7 @@ obj-$(CONFIG_HISI_THERMAL)     += hisi_thermal.o
 obj-y				+= mediatek/
 obj-$(CONFIG_GENERIC_ADC_THERMAL)	+= thermal-generic-adc.o
 obj-$(CONFIG_UNIPHIER_THERMAL)	+= uniphier_thermal.o
+obj-$(CONFIG_APPLE_T7000_THERMAL)	+= apple_t7000_thermal.o
 obj-$(CONFIG_AMLOGIC_THERMAL)     += amlogic_thermal.o
 obj-y				+= spacemit/
 obj-$(CONFIG_SPRD_THERMAL)	+= sprd_thermal.o
diff --git a/drivers/thermal/apple_t7000_thermal.c b/drivers/thermal/apple_t7000_thermal.c
new file mode 100644
index 000000000000..ced00c1b9bbe
--- /dev/null
+++ b/drivers/thermal/apple_t7000_thermal.c
@@ -0,0 +1,295 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Apple T7000 (A8) on-die temperature sensors.
+ *
+ * Copyright (C) 2026 Jeroen Trappers <jeroen.trappers@gmail.com>
+ *
+ * Adapted from the out-of-tree Apple S8003 (A9) temperature sensor driver
+ * by Berkay Kösebay (GPL-2.0), which drives the same block.
+ *
+ * The blocks are the ones iOS drives with its AppleT700XTempSensor class;
+ * the per-sensor register offsets are the "sensor-offset-*" properties of
+ * the tempsensor0..4 nodes in the iPhone 6 device tree: tempsensor0..1 in the
+ * power manager (PMGR) page, tempsensor2..4 in the CPU complex (TCC) page.
+ * The hardware converts with the calibration the boot chain programs: this
+ * driver never writes the trims, CTL1/CTL2, the alarm registers or the
+ * SoCHOT thresholds, and never sets a sensor's enable bit (a sensor the boot
+ * chain left disabled is skipped). Only 32-bit accesses are made.
+ *
+ * Each sensor accumulates samples between a "start" (CTL0 set, bit 3) and a
+ * "freeze" (CTL0 clear, bit 3). A read freezes the accumulator, reads the
+ * result word (bit 31 valid, signed Q6 degrees Celsius in the low bits) and
+ * the sample count, and starts the next interval, as iOS's timer callback
+ * does.
+ */
+
+#include <linux/array_size.h>
+#include <asm/barrier.h>
+#include <linux/bitops.h>
+#include <linux/bits.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/jiffies.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/thermal.h>
+
+#include "thermal_hwmon.h"
+
+#define T7000_CTL0_ENABLE	BIT(0)
+#define T7000_CTL0_ACCUMULATE	BIT(3)
+#define T7000_BK_VALID		BIT(31)
+/*
+ * Every sample restarts the accumulator, and the thermal core, sysfs and
+ * hwmon may all read a zone: an accumulation interval is never cut shorter
+ * than this, so each sample averages over a useful window (about 400
+ * samples a second); readers within it get the last sample.
+ */
+#define T7000_MIN_INTERVAL_MS	100
+/* Without a valid sample for this long, the sensor is reported broken. */
+#define T7000_STALE_MS		5000
+
+/**
+ * struct t7000_sensor_desc - one sensor channel
+ * @ctl_set: CTL0 set register
+ * @ctl_clear: CTL0 clear register
+ * @bk: result register
+ * @count: accumulated sample count
+ */
+struct t7000_sensor_desc {
+	u16 ctl_set;
+	u16 ctl_clear;
+	u16 bk;
+	u16 count;
+};
+
+/**
+ * struct t7000_block - one sensor block (register page)
+ * @sensors: its sensors, by the binding's sensor index
+ * @num_sensors: number of sensors
+ * @sign_bit: sign bit of the Q6 value (14 for sensor-accuracy 2, else 15)
+ */
+struct t7000_block {
+	const struct t7000_sensor_desc *sensors;
+	unsigned int num_sensors;
+	u8 sign_bit;
+};
+
+static const struct t7000_sensor_desc t7000_pmgr_sensors[] = {
+	{ .ctl_set = 0x000, .ctl_clear = 0x004, .bk = 0x018, .count = 0x024 },
+	{ .ctl_set = 0x044, .ctl_clear = 0x048, .bk = 0x05c, .count = 0x068 },
+};
+
+static const struct t7000_sensor_desc t7000_tcc_sensors[] = {
+	{ .ctl_set = 0x000, .ctl_clear = 0x408, .bk = 0x020, .count = 0x038 },
+	{ .ctl_set = 0x040, .ctl_clear = 0x438, .bk = 0x060, .count = 0x078 },
+	{ .ctl_set = 0x200, .ctl_clear = 0x468, .bk = 0x220, .count = 0x238 },
+};
+
+static const struct t7000_block t7000_pmgr = {
+	.sensors = t7000_pmgr_sensors,
+	.num_sensors = ARRAY_SIZE(t7000_pmgr_sensors),
+	.sign_bit = 14,
+};
+
+static const struct t7000_block t7000_tcc = {
+	.sensors = t7000_tcc_sensors,
+	.num_sensors = ARRAY_SIZE(t7000_tcc_sensors),
+	.sign_bit = 15,
+};
+
+/**
+ * struct t7000_sensor - one registered sensor
+ * @base: its block's register page
+ * @desc: its registers
+ * @sign_bit: sign bit of its Q6 value
+ * @started: whether this driver started its accumulation
+ * @restarted: jiffies of the last start of an accumulation interval
+ * @sampled: jiffies of the last valid sample (of the start before the first)
+ * @temp: the last valid sample, millidegrees Celsius
+ * @valid: whether @temp holds a sample
+ *
+ * The thermal core serializes the get_temp() calls of a zone.
+ */
+struct t7000_sensor {
+	void __iomem *base;
+	const struct t7000_sensor_desc *desc;
+	u8 sign_bit;
+	bool started;
+	unsigned long restarted;
+	unsigned long sampled;
+	int temp;
+	bool valid;
+};
+
+/* Start an accumulation interval. */
+static void t7000_start(struct t7000_sensor *s)
+{
+	writel(T7000_CTL0_ACCUMULATE, s->base + s->desc->ctl_set);
+	s->restarted = jiffies;
+}
+
+static int t7000_sample(struct t7000_sensor *s)
+{
+	const struct t7000_sensor_desc *d = s->desc;
+	u32 bk, count;
+	int temp;
+
+	/* Disabled since probe: report it, and do not start it again. */
+	if (!(readl(s->base + d->ctl_set) & T7000_CTL0_ENABLE))
+		return -ENODEV;
+
+	writel(T7000_CTL0_ACCUMULATE, s->base + d->ctl_clear);
+	bk = readl(s->base + d->bk);
+	count = readl(s->base + d->count);
+	t7000_start(s);
+
+	if (!(bk & T7000_BK_VALID) || !count)
+		return -EAGAIN;
+
+	temp = DIV_ROUND_CLOSEST(sign_extend32(bk, s->sign_bit) * 1000, 64);
+	/* An impossible code is a glitch; iOS substitutes 30 C instead. */
+	if (temp < -40000 || temp > 150000)
+		return -EAGAIN;
+
+	s->temp = temp;
+	s->sampled = jiffies;
+	s->valid = true;
+	return 0;
+}
+
+static int t7000_get_temp(struct thermal_zone_device *tz, int *temp)
+{
+	struct t7000_sensor *s = thermal_zone_device_priv(tz);
+	int ret = -EAGAIN;
+
+	/*
+	 * The zone may be read before the sensor is started; the acquire pairs
+	 * with the release in probe, so @restarted and @sampled are seen once @started is.
+	 */
+	if (!smp_load_acquire(&s->started))
+		return -EAGAIN;
+
+	if (time_after_eq(jiffies, s->restarted + msecs_to_jiffies(T7000_MIN_INTERVAL_MS))) {
+		ret = t7000_sample(s);
+		if (ret == -ENODEV)
+			return ret;
+	}
+	if (!ret) {
+		*temp = s->temp;
+		return 0;
+	}
+
+	/*
+	 * No new sample (too early, an interval without one, or a glitch).
+	 * @sampled is the last valid sample, or the start if there was none:
+	 * the sensor reads broken until it delivers again.
+	 */
+	if (time_after(jiffies, s->sampled + msecs_to_jiffies(T7000_STALE_MS)))
+		return -EIO;
+	if (!s->valid)
+		return -EAGAIN;
+	*temp = s->temp;
+	return 0;
+}
+
+static const struct thermal_zone_device_ops t7000_thermal_ops = {
+	.get_temp = t7000_get_temp,
+};
+
+/* On unbind, stop what this driver started: the sensor is left as the boot chain left it. */
+static void t7000_sensor_stop(void *data)
+{
+	struct t7000_sensor *s = data;
+
+	if (s->started)
+		writel(T7000_CTL0_ACCUMULATE, s->base + s->desc->ctl_clear);
+}
+
+static int t7000_thermal_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	const struct t7000_block *block;
+	void __iomem *base;
+	unsigned int i;
+	int ret;
+
+	block = of_device_get_match_data(dev);
+	if (!block)
+		return -EINVAL;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	for (i = 0; i < block->num_sensors; i++) {
+		const struct t7000_sensor_desc *d = &block->sensors[i];
+		struct thermal_zone_device *tz;
+		struct t7000_sensor *s;
+
+		if (!(readl(base + d->ctl_set) & T7000_CTL0_ENABLE)) {
+			dev_dbg(dev, "sensor %u not enabled by the boot chain\n", i);
+			continue;
+		}
+
+		s = devm_kzalloc(dev, sizeof(*s), GFP_KERNEL);
+		if (!s)
+			return -ENOMEM;
+		s->base = base;
+		s->desc = d;
+		s->sign_bit = block->sign_bit;
+
+		/* Added before the zone, so that unbind stops the sensor after the zone is gone. */
+		ret = devm_add_action_or_reset(dev, t7000_sensor_stop, s);
+		if (ret)
+			return ret;
+
+		tz = devm_thermal_of_zone_register(dev, i, s, &t7000_thermal_ops);
+		if (IS_ERR(tz)) {
+			/* No zone uses this sensor: leave it untouched. */
+			if (PTR_ERR(tz) == -ENODEV) {
+				devm_remove_action(dev, t7000_sensor_stop, s);
+				devm_kfree(dev, s);
+				continue;
+			}
+			return dev_err_probe(dev, PTR_ERR(tz),
+					     "failed to register sensor %u\n", i);
+		}
+
+		/* Start accumulating, as iOS does; the zone's first reads see no sample yet. */
+		t7000_start(s);
+		s->sampled = s->restarted;
+		/* Publishes @restarted and @sampled to t7000_get_temp(). */
+		smp_store_release(&s->started, true);
+
+		ret = devm_thermal_add_hwmon_sysfs(dev, tz);
+		if (ret)
+			dev_warn(dev, "failed to add hwmon for sensor %u: %d\n",
+				 i, ret);
+	}
+
+	return 0;
+}
+
+static const struct of_device_id t7000_thermal_of_match[] = {
+	{ .compatible = "apple,t7000-pmgr-thermal", .data = &t7000_pmgr },
+	{ .compatible = "apple,t7000-tcc-thermal", .data = &t7000_tcc },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, t7000_thermal_of_match);
+
+static struct platform_driver t7000_thermal_driver = {
+	.probe = t7000_thermal_probe,
+	.driver = {
+		.name = "apple-t7000-thermal",
+		.of_match_table = t7000_thermal_of_match,
+	},
+};
+module_platform_driver(t7000_thermal_driver);
+
+MODULE_AUTHOR("Jeroen Trappers <jeroen.trappers@gmail.com>");
+MODULE_DESCRIPTION("Apple T7000 on-die temperature sensors");
+MODULE_LICENSE("GPL");
-- 
2.47.3

