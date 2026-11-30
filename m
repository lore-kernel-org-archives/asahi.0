Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053398;
	b=al0rqnrHmnAAkJ2D0Ih0suxVj4DGqcS7Xv/EkS40y8wJtDAW7I87ebrS0VA8gnPLBcPp
	 SK3ML+4BMSl80htd6paRDQfnbTQnMGVa5XrsKzQ5RGC5gpJGcrHZHjXXUpULTuNpeEdMO
	 gXIgaPYMYqdRVCBBEaGuK/mnr2J7431GPxCHUL8GhnA0tNPHAadc1EBxrH87cKsWEiWol
	 TZend8R/TWVqpTZQAN0F4teBfag7O9Q9xW5P9ff0cLATnLPBszfEF0u93RvNG0Up+MPrb
	 ZDBTOyWaRsvEZVCsj5ZmdYqbb9L19qQLxiwH7R+uwzgTVH7Pony0epvhkDGz4tkKOfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053398;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9IZIeeLhQPaY1nEmsk5GrvgQ8awcrEaHaUGmAYT5eRU=;
	b=jwRObiyIF/Vlvm57wT9NTiC3XFevh/3NHJdk1AYIin7Jg5K2t6KcJLmY3FbAF8i+n4Yt
	 YBrGKzc58pRFs9ro3S+FAJ0DYyrMcfBpOi28iuW/+qwR319W4g1YoWP3IbUSPg+SNRDS0
	 IMpOUBfJ9fWXirqr+PNW7OfCpVshnhxyYtyqxsopIzqo1BLPVpEXhmUqH8M7ZHXNbjxd0
	 Ohviy+8zCSW+5/A5r7rKTdz/sTQ6BqiaMbjD6TjdPhPhP+a0df1wJRSU+nMcu/ZrXRud2
	 bYPa8tPXK+7oN9NwDqCvceG16RYAgIwgQvC6lpUdXq/Vnei6b4dV4yM/z3Uno78ZwwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eaz4ivKj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC84D606A335;
	Mon, 30 Nov 2026 15:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eaz4ivKj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796053398;
	b=rck0tIh2bgf+bwYhb3WBknIGrOP1rtfgvsPSMSbeIc0DBmcqVQ1wVcyHkK4KL6QbTg8t
	 sIIpAXPyzSQhpNPlOKk0dn/fk+5AodX5P/WIkiFdOxS3UZPsLKVrYypigt9O7puvHb1x6
	 a7h2SLpkoSqekBbLjog4TfwpktjJPa0ID16J1ADQgRUwIUplg8r4P4mHiSnQ55Ejg86Rh
	 lJEEfoVGzEBxTyDeReoRDywTfcxV7qAyUP81FZZXdBZAjK5aF3mPIE9cxKH9aGBmsFcHE
	 DGih8CPJfhBHMi93mHMN68Dbk8FlJG4lRmJbfczJQ5eNI7HJB3ILk07QiUSXlGD59yQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796053398;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9IZIeeLhQPaY1nEmsk5GrvgQ8awcrEaHaUGmAYT5eRU=;
	b=aGxpGd5ABjEI2TwgPFw+5AfwEuR6AjFdc59pH2vXD3yBRrboZgGfnSi+wCeFm/hgfW4F
	 VQdUEgqvrxauL+ht5ml37xUNw/VMRjH5BwjBmtSazoGH9xWr7dQMGQ7C7wMCFhGON/fk0
	 hgasJIfQdneTjCy6sekcWkneoUQOSPpDIJn6iV1daQI9fxtr42yig0BlUNI237V24zDSV
	 eIdQgL8af1Z7dQ7lQZEbI7dVwiTQUTvZcQs/AhIfl/pVpdCpSw2xukYU1tRMlMdwzw3FC
	 G8CdDk2XrWY01//5Ppz0t+wM4ez0A9kSx5lBEwsC4AO0EgyoV3D/crYNtbC4AKWc9og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 64D0A1F008A0;
	Mon, 30 Nov 2026 15:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053398;
	bh=9IZIeeLhQPaY1nEmsk5GrvgQ8awcrEaHaUGmAYT5eRU=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=Eaz4ivKj48EAse09IF5u1RRdOkXS29Qpc8A46nLpcQWO1n7jf1JimVGZpRbeLXrzy
	 7botQQaSQLnKeT28nZn3vyavB2kJTQHn2osLVS5Ag08QOmUq32G1I6h0KObr5qm1Or
	 y7wgEwrRvghbjOksNzNBj5KZ+vOVdBn5jhKLZp2JYn2AX3oQ3PITlkmcohd/8027xx
	 5hibPOoSMd7x2NnnyKHDJcFMkH2egTB0v4a1Obyai+AlKzQYQybRLlDQsBQEW3LJYa
	 9R6YFIpF3ZstGGLTnQd0SMG9t/iEyGgWWK0qJ6bu+Nhw1fBZgUJRnDYBm0tOItU971
	 Bb2+Xlzr5nyFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD1204E8FA;
	Mon, 30 Nov 2026 15:43:05 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: heikki.krogerus@linux.intel.com, gregkh@linuxfoundation.org
Cc: hdegoede@redhat.com, sven@kernel.org, j@jannau.net, 
 Thinh.Nguyen@synopsys.com, asahi@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] usb: roles: serialize unregister against callbacks
 and fix dwc3-apple lock order
Date: Mon, 30 Nov 2026 15:43:04 +0000
Message-Id: <20261130154304.90482-1-iasnezhkov@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796053384; l=1678;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=d2ZDepTNZmQRkZnxdH4a8NuPvWjareGiWDiBzmhfD7M=;
 b=AmHksLtslT8RY1vRPxc52Jb6s/9TcLSMK2DCxJsy5vYVDHktHYIzzELW5Vt1xQbw2YyBaCqEj
 6Yt9428Oc0JAn2uhwGcBIlZjfRwVwWnkvP8Ul21JTiWgOo1EMWGydJZ
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com

This two-patch v3 series fixes the race between
usb_role_switch_unregister() and concurrent usb_role_switch_{get,set}_role()
callbacks without introducing an ABBA lock-order inversion in callers:

1. Move usb_role_switch_unregister() outside appledwc->lock in
   dwc3_apple_remove(), the only in-tree caller holding a mutex taken by
   its role switch callbacks.
2. Serialize sw->registered checks and teardown under sw->lock in
   drivers/usb/roles/class.c and document the locking contract on
   usb_role_switch_unregister().

Changes in v3:
- Add Cc: stable@vger.kernel.org to both patches (per Heikki Krogerus).
- Move the AI coding assistant note below the --- line in both patches.
- Link to v2: https://lore.kernel.org/r/20261126005318.71705-1-iasnezhkov@gmail.com

Changes in v2:
- Audited all 15 in-tree usb_role_switch_unregister() callers and
  confirmed drivers/usb/dwc3/dwc3-apple.c is the sole caller holding a
  lock also acquired by ->set()/->get().
- Added patch 1/2 fixing dwc3_apple_remove() before patch 2/2 takes
  sw->lock in usb_role_switch_unregister().
- Documented the lock-ordering requirement in the kerneldoc of
  usb_role_switch_unregister().
- Link to v1: https://lore.kernel.org/r/20261125234825.94733-1-iasnezhkov@gmail.com

Found and drafted with an AI coding assistant.

Ilia Snezhkov (2):
  usb: dwc3: apple: unregister role switch outside appledwc->lock
  usb: roles: serialize registered checks and unregister under sw->lock

 drivers/usb/dwc3/dwc3-apple.c |  4 ++--
 drivers/usb/roles/class.c     | 19 ++++++++++++++-----
 2 files changed, 16 insertions(+), 7 deletions(-)

-- 
2.54.0 (Apple Git-157)


