Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.248.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730348;
	b=FERlug1dxaH829bDcX48yaWOwg0UeFatthihQhqi1s9eWeYDZnjquJRaq8wDE81tZjka
	 uH+Kx6BE2SCYkiE2Ul3WfYTjeoEXkalm3URuqCi0HzydoKl9JjFxmLwGMmeK6GhdcF1iP
	 P+DJI0AADHNad3fURSatzbU/gmop3Esuqmo3KSQ94OA5vCzhcqWCsGJ4YLn2Z3OhdY2VN
	 ePbDcdTed5A018yd8FDs0jB6A8BhewYTMaYxW4Ltf+VYdsARDTtmobVX+i3QAMwxL16Mh
	 qxqHE90pxqd0fLBahTy7ctk7e17wMdXLpNGu/Jwx+VD84lbR6T+Fsl60THpYMsH5HeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730348;
	h=DMARC-Filter:From:X-Lima-ML-UUID:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PkZ3IPyRnvOeikhVnNxHsXn/CiGHa5qR9j67JMScJ0o=;
	b=ePi8WCQo8rYQUCq6AK+/gGHtIRxGu9SQgVk5LkfSR1tJzuxVs24hyX0LEXZrHW3LHiyf
	 lSfUiNmOdIaFcA4oxrD7L0Hgwcs3PmvTDL2T58KoWifFXocffAeMkXJJ4mVOzx6h8s0gq
	 QCRCEUVOMNoN4i+QMQU+uBkjICWMY3q+5WLygKpjbdBB6hdxAfMWh3ZvGqpFkOdLnwpIG
	 iZf5t1UsR83/76HRU9sghHC/KIiRoPWE9eTh1wa6SLsKAqaerHWqFXKE64j5PI4+dweRm
	 ud9lJnKbhJSa89Xlq2PhcZ6lWUUUykKWRMBsP59HaYeat01EIv9reWTL45nyBhutWaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=deq.rocks;
	spf=none smtp.mailfrom=deq.rocks;
	dkim=pass header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=H9cyAwro;
	arc=none smtp.remote-ip=91.216.248.207
Received: from mx5.mail-out.lima-city.de (mx5.mail-out.lima-city.de [91.216.248.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E646F606A6A7
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 11:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E646F606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=deq.rocks
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=deq.rocks
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=H9cyAwro
From: Andre Eikmeyer <dev@deq.rocks>
X-Lima-ML-UUID: 0a731e23-5538-4c8e-a513-f28b6aa2eef1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=deq.rocks;
	s=securedbylima-20251205; t=1796730344;
	bh=Qtook9qq+edBcsQa4B3n4DmO+vDBUmc0TKSp6RRIqvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=H9cyAwroeFxaSjUP2CR3+gAhiKtBYBGucxX78jzGLuYclNRDmDK9bD8a323y11qyq
	 Gew/H9WRTLTA4xeiVnQGCer9uZghb/E/59flQgktQVKn/lyEIZiEhMmNayxNweWtnb
	 OyCjat/dQWYdA5XuV78fs/BLMV3Mpo9WIo5dr5BlY5yrhwoIhxwA/4DO0mZJj74e5t
	 UgDhJHd9xNZsm5OTHYiplc0CQQbDCeliJj12e/mF6lXUTwel05tqHscMz6ILznM2BO
	 u7C8HTI2TSCBw955G1jmg/ifSrhI22vvMK2PfGhNaXLR+3HsOx2IcTL2vVhNRa+L8R
	 GhuV2atESDSEA==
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
Subject: [PATCH v4 3/3] Bluetooth: hci_bcm4377: keep ASPM off only while the firmware boots
Date: Tue,  8 Dec 2026 12:45:37 +0100
Message-ID: <20261208114537.148960-4-dev@deq.rocks>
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

The BCM4377 needs ASPM disabled because of a hardware erratum, and the
driver disables it on the whole link for as long as the device is bound.
On the MacBookAir9,1 this keeps the link to the Wi-Fi and Bluetooth chip
in L0, and the package does not go deeper than PC3.

Disable ASPM only in this function's Link Control register before the
function level reset and the firmware boot, and restore the saved value
once the firmware runs, or when the probe fails before that. A non-ARI
Multi-Function Device enables only the ASPM states enabled in all of its
functions, so the link stays in L0 until then.

Tested on a MacBook Air 9,1, with ASPM L1 enabled, the link returns to L1
after (re-)probe that follows ACPI S3 and the package can reach deeper
states than PC3 at idle.

Acked-by: Sven Peter <sven@kernel.org>
Tested-by: Raymond Berger <ray.berger@archive.org>
Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
---
v4: restore ASPM when the probe fails before the firmware runs (Raymond).
Kept Sven's Acked-by, the change only touches the error path.

 drivers/bluetooth/hci_bcm4377.c | 42 +++++++++++++++++++++++++--------
 1 file changed, 32 insertions(+), 10 deletions(-)

diff --git a/drivers/bluetooth/hci_bcm4377.c b/drivers/bluetooth/hci_bcm4377.c
index f1beb09c9f5..89d4887398d 100644
--- a/drivers/bluetooth/hci_bcm4377.c
+++ b/drivers/bluetooth/hci_bcm4377.c
@@ -497,7 +497,8 @@ struct bcm4377_data;
  * clear_pciecfg_subsystem_ctrl_bit19: Set to true if bit 19 in the
  *                                     vendor-specific subsystem control
  *                                     register has to be cleared
- * disable_aspm: Set to true if ASPM must be disabled due to hardware errata
+ * disable_aspm: Set to true if ASPM must be disabled while the firmware is
+ *               loaded and booted due to hardware errata
  * broken_ext_scan: Set to true if the chip erroneously claims to support
  *                  extended scanning
  * broken_mws_transport_config: Set to true if the chip erroneously claims to
@@ -572,6 +573,9 @@ struct bcm4377_data {
 	/* set when the controller lost its firmware during system sleep */
 	bool fw_lost;
 
+	/* Link Control value saved while ASPM is disabled for the boot */
+	u16 link_ctl;
+
 	void __iomem *bar0;
 	void __iomem *bar2;
 
@@ -2260,20 +2264,29 @@ static int bcm4377_probe_of(struct bcm4377_data *bcm4377)
 	return 0;
 }
 
+/*
+ * ASPM is disabled in this function's Link Control register only. A
+ * non-ARI Multi-Function Device enables only the ASPM states enabled in
+ * all of its functions, so the link stays in L0 until it is restored.
+ */
 static void bcm4377_disable_aspm(struct bcm4377_data *bcm4377)
 {
-	pci_disable_link_state(bcm4377->pdev,
-			       PCIE_LINK_STATE_L0S | PCIE_LINK_STATE_L1);
-
-	/*
-	 * pci_disable_link_state can fail if either CONFIG_PCIEASPM is disabled
-	 * or if the BIOS hasn't handed over control to us. We must *always*
-	 * disable ASPM for this device due to hardware errata though.
-	 */
+	pcie_capability_read_word(bcm4377->pdev, PCI_EXP_LNKCTL,
+				  &bcm4377->link_ctl);
 	pcie_capability_clear_word(bcm4377->pdev, PCI_EXP_LNKCTL,
 				   PCI_EXP_LNKCTL_ASPMC);
 }
 
+static void bcm4377_restore_aspm(void *data)
+{
+	struct bcm4377_data *bcm4377 = data;
+
+	pcie_capability_clear_and_set_word(bcm4377->pdev, PCI_EXP_LNKCTL,
+					   PCI_EXP_LNKCTL_ASPMC,
+					   bcm4377->link_ctl &
+					   PCI_EXP_LNKCTL_ASPMC);
+}
+
 static void bcm4377_pci_free_irq_vectors(void *data)
 {
 	pci_free_irq_vectors(data);
@@ -2326,8 +2339,14 @@ static int bcm4377_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		return -ENODEV;
 	}
 
-	if (bcm4377->hw->disable_aspm)
+	if (bcm4377->hw->disable_aspm) {
 		bcm4377_disable_aspm(bcm4377);
+		/* Also restored when the probe fails before the firmware runs */
+		ret = devm_add_action_or_reset(&pdev->dev, bcm4377_restore_aspm,
+					       bcm4377);
+		if (ret)
+			return ret;
+	}
 
 	ret = pci_reset_function_locked(pdev);
 	if (ret)
@@ -2425,6 +2444,9 @@ static int bcm4377_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (ret)
 		return ret;
 
+	if (bcm4377->hw->disable_aspm)
+		devm_release_action(&pdev->dev, bcm4377_restore_aspm, bcm4377);
+
 	ret = hci_register_dev(hdev);
 	if (ret < 0)
 		return ret;
-- 
2.56.1

