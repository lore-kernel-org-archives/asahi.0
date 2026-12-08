Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.248.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730346;
	b=J6KvM1/ibDj+Yw20bXbWoGtrY6hs8MJOBrvXjRSPN09IzeX0+EY7RuC0PMButKa3PI3u
	 GreGrkDClKtX4hubAFWdB14VLVlXSFVKRDtSfcL0jHddL3yJWl7v4FXUTWO4H+RggRor+
	 pTx4CNQ26k/wH+SsFUW1DPL+l3JFw5mZIXaUZ/7cYPPTUXMDS0/G41KM9jIzJ5xB3bw9d
	 V95kzZGGF9C2901UQHrnIN4+2bk5iNelAi34SMd0uK1K8I0w9uE2nvdOnZvJh2xhRcjWg
	 +OJ+GVGyQRr+cjDW3RhN50LW4seSrbrtuG7hjs7JezSg6aZ1eOlEo6o5kFrZFfKhmyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730346;
	h=DMARC-Filter:From:X-Lima-ML-UUID:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/uDoh/BwhgTkhWr8z2eiDfs+ir3HWeiw7hMRvPI/yNs=;
	b=Ocv7F9VdO6tzRBn5rwwT1uB5BFtH+HL4m1oRIKPGaSX50iSccf2y1Vzag1siobgf07Q9
	 /Z/OxboVkXqIozEcwgxSYOoI7UtylNKGzVFE/SYF+bgjTHaU+Ews1CxZv/o+9BUEy3B57
	 rvEK/ZZukqLn3whXLIXZ2fp+UZQMeUqnM0QtFn2/Exf+E5+nvzVvTOVxdQdlMymUpJCTF
	 ET1OhsfS3yq+AktUo7cxP9H5puDsILh5BfHPrT5W7c8Al5xgydOBw+P1xPFb1AeonENIP
	 AvSBJCIISwzraiwHT6HCm2F+pLjyKMvl9/8L2I72+f6JiqkQscxybAXwGPxNDgdIvgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=deq.rocks;
	spf=none smtp.mailfrom=deq.rocks;
	dkim=pass header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=txq44ydP;
	arc=none smtp.remote-ip=91.216.248.207
Received: from mx5.mail-out.lima-city.de (mx5.mail-out.lima-city.de [91.216.248.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0A7606A688
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 11:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0A7606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=deq.rocks
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=deq.rocks
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=txq44ydP
From: Andre Eikmeyer <dev@deq.rocks>
X-Lima-ML-UUID: 0215c189-f0fc-43f5-b301-607fed3c5ca1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=deq.rocks;
	s=securedbylima-20251205; t=1796730342;
	bh=MCP2jqh+tluNy+ZanYLf6CUEloPgnXiLQbh6O2y6zD0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=txq44ydPKqeoBsjMObKFSElKQxmk7YFI38akFM6ka/3qgakln5oR3UBnQaLQ/lbz2
	 G+DIAZdGnW7MqlmZdgEQOaIuxXxjt4HVcn4e/ql2quHashkCEhij5YDQuiodPfsPAe
	 YEufbSqE/PHwz3s/NhRmpSioVs35trbrkeP6GNsik3XxJmLsawcCKyHntiP2GyEWuj
	 Q9JSIHi0w65gErQ9AjTmFvyffJGJeVCuDyUU/YW1p4TYB7EQGZSD+tdCIE73cgK50J
	 syjz5N2WghOzZmEJBFOKAJSV/fuRs8oq8IpTsXxsT7IJWSVoqYMP8ihqL3sYYuLZ+t
	 wB0saCEACMEMg==
To: sven@kernel.org,
	marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: j@jannau.net,
	neal@gompa.dev,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Raymond Berger <ray.berger@archive.org>
Subject: [PATCH v4 2/3] Bluetooth: hci_bcm4377: probe again after a resume through firmware
Date: Tue,  8 Dec 2026 12:45:36 +0100
Message-ID: <20261208114537.148960-3-dev@deq.rocks>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208114537.148960-1-dev@deq.rocks>
References: <20261208114537.148960-1-dev@deq.rocks>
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

The BCM4377 is powered off during ACPI S3 and loses its firmware. On
resume the driver only unquiesces it, so every command times out.

When the platform firmware handled the resume, probe the controller
again from a work item and skip the ring teardown messages to the lost
firmware. Suspend to idle keeps the quiesce path.

Tested-by: Raymond Berger <ray.berger@archive.org>
Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
---
 drivers/bluetooth/hci_bcm4377.c | 59 +++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/drivers/bluetooth/hci_bcm4377.c b/drivers/bluetooth/hci_bcm4377.c
index 8c9833d625e..f1beb09c9f5 100644
--- a/drivers/bluetooth/hci_bcm4377.c
+++ b/drivers/bluetooth/hci_bcm4377.c
@@ -16,6 +16,9 @@
 #include <linux/of.h>
 #include <linux/pci.h>
 #include <linux/printk.h>
+#include <linux/slab.h>
+#include <linux/suspend.h>
+#include <linux/workqueue.h>
 
 #include <linux/unaligned.h>
 
@@ -566,6 +569,9 @@ struct bcm4377_data {
 	struct pci_dev *pdev;
 	struct hci_dev *hdev;
 
+	/* set when the controller lost its firmware during system sleep */
+	bool fw_lost;
+
 	void __iomem *bar0;
 	void __iomem *bar2;
 
@@ -1017,6 +1023,11 @@ static int bcm4377_destroy_completion_ring(struct bcm4377_data *bcm4377,
 	struct bcm4377_destroy_completion_ring_msg msg;
 	int ret;
 
+	if (bcm4377->fw_lost) {
+		ring->enabled = false;
+		return 0;
+	}
+
 	memset(&msg, 0, sizeof(msg));
 	msg.msg_type = BCM4377_CONTROL_MSG_DESTROY_COMPLETION_RING;
 	msg.ring_id = cpu_to_le16(ring->ring_id);
@@ -1107,6 +1118,11 @@ static int bcm4377_destroy_transfer_ring(struct bcm4377_data *bcm4377,
 	struct bcm4377_destroy_transfer_ring_msg msg;
 	int ret;
 
+	if (bcm4377->fw_lost) {
+		ring->enabled = false;
+		return 0;
+	}
+
 	memset(&msg, 0, sizeof(msg));
 	msg.msg_type = BCM4377_CONTROL_MSG_DESTROY_XFER_RING;
 	msg.ring_id = cpu_to_le16(ring->ring_id);
@@ -2432,11 +2448,54 @@ static int bcm4377_suspend(struct device *dev)
 	return 0;
 }
 
+struct bcm4377_reprobe {
+	struct work_struct work;
+	struct pci_dev *pdev;
+};
+
+static void bcm4377_reprobe_work(struct work_struct *work)
+{
+	struct bcm4377_reprobe *reprobe =
+		container_of(work, struct bcm4377_reprobe, work);
+	int ret;
+
+	/*
+	 * Probing stays blocked until the system resume completes, the driver
+	 * core then retries the deferred probe.
+	 */
+	ret = device_reprobe(&reprobe->pdev->dev);
+	if (ret && ret != -EPROBE_DEFER)
+		dev_err(&reprobe->pdev->dev, "re-probe after resume failed (%d)\n",
+			ret);
+
+	pci_dev_put(reprobe->pdev);
+	kfree(reprobe);
+}
+
 static int bcm4377_resume(struct device *dev)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
 	struct bcm4377_data *bcm4377 = pci_get_drvdata(pdev);
 
+	/*
+	 * The controller is powered off when the platform firmware handles
+	 * the system sleep, as with ACPI S3 on x86 Macs, and comes back
+	 * without its firmware. Probe it again.
+	 */
+	if (pm_resume_via_firmware()) {
+		struct bcm4377_reprobe *reprobe;
+
+		reprobe = kzalloc_obj(*reprobe);
+		if (!reprobe)
+			return -ENOMEM;
+
+		bcm4377->fw_lost = true;
+		reprobe->pdev = pci_dev_get(pdev);
+		INIT_WORK(&reprobe->work, bcm4377_reprobe_work);
+		schedule_work(&reprobe->work);
+		return 0;
+	}
+
 	iowrite32(BCM4377_BAR0_SLEEP_CONTROL_UNQUIESCE,
 		  bcm4377->bar0 + BCM4377_BAR0_SLEEP_CONTROL);
 
-- 
2.56.1

