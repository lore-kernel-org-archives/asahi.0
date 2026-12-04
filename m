Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.81.229.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380449;
	b=CxKdNbf1YOtELGPgJ+tm7guNPpT6Fw0Vo4alz98N/gzVW6UpxVaknAec8YzMbKc3uxfs
	 YaDxuXscd1RBb4ivGmMeuF8pZBb33KNSKZzXQQgfbLMDYTPNVZhYzuMXGb289HVPH1UNH
	 /MtB4+rLqGsKzbu53m6RQ2vdOBT9UBCacP4uTggRHgicL6JIZjn8GwnSPjqQkV0ePJ7Rn
	 zMLmPR4wxxN7ZB8WXdCiiWdJXistIepVEmYw02pDfAmXEdfNq4nSKHsuzdq+AP/dU4Ga2
	 qFXAV7yGw4TeiJ7HgF2JeW446MD25cKjNLf6oDyEX9TjKxm++VjtoBYNoO4xru2HVlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380449;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=HG+nTxsGGOlGVg96usBWZq0WgJmFaB3hahGnCY3Ci6E=;
	b=mtGutaaOTEdh9mCnXnNU+wXfRnElIpLJp1JRK9R2ETv2BLtSoVHom7fei9pgKt78DPKG
	 ulQur43InEWtUOPB7iwnjZIzwkOPCD+PNBWFCL2Nbrv1sCEUl/sfaEkOeV9cbQzUcg3Ac
	 G3YHeZj/ivnDlcYHaDW48z800a4PJ5IbRky3XjGDXTT87rQsumGpKuptUxEdNEA7x1LCE
	 NSa8IPV1xywFGnoxrtYqr1qQFzr+lNsqD7KstcWhOS0vkOeMDSnQtrTQgL+RaKM/p83ve
	 Hbnf/ZCYheQI80uKfht84JpswMF1VhW4OtaxOUgroI3cTAbKTSY3YAJSr1gnA3f57pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chaosmail.tech;
	spf=pass smtp.mailfrom=chaosmail.tech;
	dkim=pass header.d=chaosmail.tech header.i=@chaosmail.tech header.a=rsa-sha256 header.s=mail header.b=TwoL9BdY;
	arc=none smtp.remote-ip=77.81.229.115
Received: from chaosmail.tech (chaosmail.tech [77.81.229.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B12606A692
	for <asahi@lists.linux.dev>; Fri,  4 Dec 2026 10:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B12606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chaosmail.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chaosmail.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chaosmail.tech header.i=@chaosmail.tech header.a=rsa-sha256 header.s=mail header.b=TwoL9BdY
Received: by chaosmail.tech (Postfix) id 230281C312E;
	Fri, 04 Dec 2026 10:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chaosmail.tech;
	s=mail; t=1796380438;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=HG+nTxsGGOlGVg96usBWZq0WgJmFaB3hahGnCY3Ci6E=;
	b=TwoL9BdYW9CVZIgXHAgKtH5ocfG2QBKD/EuTJ28sDF5PEaOAa3QwIVDBlpXNsyIZLm1xRP
	KM+Nj7nG4jNV8eNc2RKEyA5cOXUQKrhWDrtai+A9Z5i7DbH2o4XcyEgR6dPZtoT9VlXv3w
	JmEFByk9Ihg8oXYRLBY1E7Z631vDZ9A=
From: Sasha Finkelstein <k@chaosmail.tech>
Subject: [PATCH v10 0/2] usb: typec: tipd: Add sn201202x (ACE3) support
Date: Fri, 04 Dec 2026 11:33:56 +0100
Message-Id: <20261204-tipd-ace3-v10-0-1b85a2c8501d@chaosmail.tech>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23PzU7DMAwH8FdBOVMU2/moOfEeiEOaOiwItqktF
 Wjau5MOiWUiRyf+/W2f1CxTllk93p3UJGue82FfCtD3dyruwv5VujyWB4UanfZouyUfxy5EoU6
 zHpL1WpJlVfqPk6T8dQl7fvmt58/hTeKyBWwduzwvh+n7Mm2Fra+Vu0KnO0/lZyQH1Iensslh/
 gj5/WGRuFNb+Io19zXHwoGMZeuH0ZFtcrryXkPNy2FdT4QJJQaTYpObmruam2157q0dwGoG0+S
 24ngz3RZOaIyMNIyRUpO7mt9Md4ULAyfiwBSwyf2VM+ia+8JddDIIAlNq8/6PA2iqeb/d7nUya
 BC8pSbnit/ezoVzwASEPhDpf/x8Pv8AsTmgWrICAAA=
X-Change-ID: 20260725-tipd-ace3-090bf570ef59
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-usb@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sasha Finkelstein <k@chaosmail.tech>, 
 Alyssa Milburn <amilburn@zall.org>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796380438; l=2757;
 i=k@chaosmail.tech; s=20241124; h=from:subject:message-id;
 bh=eosTcE6rdqKjLPDMhz/my6K7YaAJ2G5i3+8c6oYLy7M=;
 b=HljTdX4Fduo5xN2owJkboL/hqmp/3k7nxjpSfoXrKjyDKU3++sIFKTlYY2qKYSow+3uov9//+
 jNzXA3RZX1zCp6rOZ3zxSSF7H+cbbTyWvSBazoRVq8bY53hHilQz6sH
X-Developer-Key: i=k@chaosmail.tech; a=ed25519;
 pk=aSkp1PdZ+eF4jpMO6oLvz/YfT5XkBUneWwyhQrOgmsU=

Add support for sn201202x (a.k.a ACE3), an Apple-specific tps6598x
variant that wraps the tps6598x core register set with a SPMI based
regmap-like protocol, first appearing in Apple M3 devices. This series
first makes the core parts bus-agnostic, and then adds the new SPMI
interface as a custom regmap implementation.

To simplify the merge strategy, the device tree entries will be sent
in a future patch series.

Signed-off-by: Sasha Finkelstein <k@chaosmail.tech>
---
Changes in v10:
- Rebase on usb-testing
- Link to v9: https://patch.msgid.link/20261121-tipd-ace3-v9-0-9a2f1327a330@chaosmail.tech

Changes in v9:
- Add the new no_mode_control = true
- Improve some error handling
- Link to v8: https://patch.msgid.link/20261103-tipd-ace3-v8-0-770f42421753@chaosmail.tech

Changes in v8:
- Rebase on latest
- Link to v7: https://patch.msgid.link/20260910-tipd-ace3-v7-0-6c6ebe2193f2@chaosmail.tech

Changes in v7:
- Rebase on usb-testing
- Link to v6: https://patch.msgid.link/20260826-tipd-ace3-v6-0-e919f39a93a2@chaosmail.tech

Changes in v6:
- Fix rebase issues
- Link to v5: https://patch.msgid.link/20260821-tipd-ace3-v5-0-3244ed3bdc3f@chaosmail.tech

Changes in v5:
- Rebase on usb-next
- Link to v4: https://patch.msgid.link/20260806-tipd-ace3-v4-0-79855b150914@chaosmail.tech

Changes in v4:
- Unexport variant data
- One more debugfs-safety fix
- Link to v3: https://patch.msgid.link/20260801-tipd-ace3-v3-0-8332f2eca4fc@chaosmail.tech

Changes in v3:
- Restore accidentally deleted static
- Fix building with tracepoints
- Sleep the device on failed probe
- Link to v2: https://patch.msgid.link/20260727-tipd-ace3-v2-0-1345957bd635@chaosmail.tech

Changes in v2:
- Use a -core module instead of building everything twice
- Fix completion handling
- Make regmaps debugfs-safe
- Link to v1: https://patch.msgid.link/20260725-tipd-ace3-v1-0-73202d36138a@chaosmail.tech

---
Alyssa Milburn (1):
      usb: typec: tipd: Factor out i2c specifics

Sasha Finkelstein (1):
      usb: typec: tipd: Add sn201202x support

 MAINTAINERS                       |   1 +
 drivers/usb/typec/Makefile        |   1 +
 drivers/usb/typec/tipd/Kconfig    |  21 ++-
 drivers/usb/typec/tipd/Makefile   |  14 +-
 drivers/usb/typec/tipd/core.c     | 252 ++++++++-----------------------
 drivers/usb/typec/tipd/i2c.c      | 107 ++++++++++++++
 drivers/usb/typec/tipd/spmi.c     | 303 ++++++++++++++++++++++++++++++++++++++
 drivers/usb/typec/tipd/tps6598x.h | 132 +++++++++++++++++
 8 files changed, 633 insertions(+), 198 deletions(-)
---
base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
change-id: 20260725-tipd-ace3-090bf570ef59

Best regards,
--  
Sasha Finkelstein <k@chaosmail.tech>

