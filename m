Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053397;
	b=epYZGu4Mtd9f8w1cCFC2nZ+oXDvgE0kxYWYyl1o74hEUpmK2aMsfym1IGH3gGlXfL3/8
	 8JOzTgm7A4G5+oAKZkTZXk8Pfw6K9KVKWM1OLnifxyhIkiEPdyYNrVzm1slMpyPWMalZV
	 MrgosD4wsxxpSn5O3K0uWfLC20k5XE3cpYBmbQZj/qjDsi94ZmIjBMg/Z3n15768PlxZl
	 w36aIhWXS7JuaYtKxarSBJIqFK6yRm5MQETOAaVrfgZj/oo6Ouo8S4SA6q5vqz3XelJMA
	 w+51i0O8ALHXnk01cFGeSL2MJOyZgcVFMdvtLOb0AJJiQxpHNquvAqhfS1TPJ7ydJeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053397;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vMxuEiS8ztFqBiWiWyCLeSXOHLKcsIr0gALOZSgJ98w=;
	b=yHpu+6rHwZl9qI98umTeY/2zDcQU60A0iBiQKKAwlZ4xmZBKpyXJ0SufeureYF+D4uOt
	 +j3BJ846iEx0DnsSJ9/sRu7ajceyM+pxPtTrC8Cd8oo+mtbbXqV0AcuiNebUe/00KvVyI
	 6ibPRj1t6FkIPHZe2aaXQSgjU8GDqhEnEKou0SO3BLOaLsFChB/2pk3qG+Z1R9n+R9dXA
	 N7i3kgYf/I/ur3Wd5qAGD031N25qygRj4vy5F8MLrsp4kf0uc43wU6H3RHSVLxAUkXDAJ
	 2pu77hd2oz7mSHEgyZToWilgz4VsbfRMj61n+GQuhtbbBZaqU4I9oeSi3aUHzFZoBgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TudfQ1iZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99944606A31C;
	Mon, 30 Nov 2026 15:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TudfQ1iZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796053397;
	b=efg5lSwjvPxzUUV4tKjvut3IwgVmNIeiAo1kn7yO62dFjdFbkRFNzKLyTrwXmBqEZahh
	 UDKPHubNa/JbHHzviHmnr13iyP7EzMqxVeFoDqfn7toH1AFfFMGK4aMLzR3g07hz0WDSq
	 Mzm2rzeAb61IKEXIXoOz42HP4ntdtnxQc27DQNGdob9QxSk/3H2ZnWqI99LP5XrYY4R3Z
	 RIiF3bX17KpDL9gm2PENErjeDK7RJ3qIs4l98HhL5v+v1JhYeqePJQfyky7Ajp08hSaHk
	 UrVrBIidcp/K2Ku9yN4yFaQT+jjdiD1Rt+piI6Aknd7kNJd9pVpIc371uIzs13YEeEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796053397;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vMxuEiS8ztFqBiWiWyCLeSXOHLKcsIr0gALOZSgJ98w=;
	b=DjQ7uhxJWzyq55z/pme+TyFe0fCSPr75nERtKreE/meB6FtOMBwpjYak9uoqsjLoHI9W
	 e+M2FmaU/EWMjqFeGNfcjxrguBrjhgpJ8AExf15gaMbe+Yvma9yd4ckrwYSU989372jAa
	 kqGjbGEzniHXUisQafveVHvcO1gha+nB/9ezk3wAsQOFwVzDVL4oULQaTjDSN05VQuguv
	 WzLvDbgxHNsBSSl/dODuHOjXbxjfVTUnzZsdFQW9ZMRpypfz+/AfAnqytpYlGAKewoD6x
	 0g7z9SEymoYKcEJOeVN6lkWaRM6OWjQ+Po+giZafTJu2pZYXgFD/mKiT5ttzp9GFVzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8389C1F00923;
	Mon, 30 Nov 2026 15:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053397;
	bh=vMxuEiS8ztFqBiWiWyCLeSXOHLKcsIr0gALOZSgJ98w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=TudfQ1iZurgdFBSDTNFx4aGWirDIqkzp/1+bwL+9sR3nt2e5oGoMlTMAZLMPlACmz
	 1rwCjwHuLSNVMHdqWMwXCK2W4qJJHWak8T3EX0c2hfFzrOqsVCcfA74We+ELOtf6ta
	 NiWR8l9MOA4Rz6NqNEFG+AlQJxbmr1hIwN3RDfQWryq4oiG5n7ZSUCJlwcpQg2mKQl
	 94aX3w5kBepLYEvCJiwoH8pGyw7h58lArGsZIcI7TxXIK94sv2wLXffXMTlY5tCCIE
	 heVj9no0FKnfBd3bsbh1NPQddJ143PVa7Rrlbw8UDxXIg6biAF7NRLe6Kws5hv4zdq
	 jbqX+tOokzGYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1432C4E934;
	Mon, 30 Nov 2026 15:43:06 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: heikki.krogerus@linux.intel.com, gregkh@linuxfoundation.org
Cc: hdegoede@redhat.com, sven@kernel.org, j@jannau.net, 
 Thinh.Nguyen@synopsys.com, asahi@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] usb: roles: serialize registered checks and
 unregister under sw->lock
Date: Mon, 30 Nov 2026 15:43:06 +0000
Message-Id: <20261130154304.90482-3-iasnezhkov@gmail.com>
In-Reply-To: <20261130154304.90482-1-iasnezhkov@gmail.com>
References: <20261130154304.90482-1-iasnezhkov@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796053384; l=3149;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=qXzjBP76llt9RP0PtElyV4OoBYbjVPNqnTxyLr5UEE0=;
 b=AvrsZ9lSpDiEDOmnAmtoIOVGx1S6aFPX3m7nH+bg/+thjmi7C6tQsA6vR3FlnIxx5xtC9vjX+
 Xpy+hEkyuBQBE8IUmylLHXd4wAtoasoOiR/5NrXpK5PsHNrm/Xi4Ge/
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com
Content-Transfer-Encoding: 7bit

From: Ilia Snezhkov <iasnezhkov@gmail.com>

usb_role_switch_set_role() and usb_role_switch_get_role() check
sw->registered outside sw->lock, while usb_role_switch_unregister()
clears sw->registered without acquiring sw->lock.

A consumer can observe sw->registered == true, be preempted before
acquiring sw->lock, and still invoke sw->set() or sw->get() after
usb_role_switch_unregister() has returned and the provider driver has
torn down its state. Likewise, an in-flight callback already holding
sw->lock is not drained before usb_role_switch_unregister() returns.

Move the sw->registered check inside sw->lock in both
usb_role_switch_set_role() and usb_role_switch_get_role(), clear
sw->registered under sw->lock in usb_role_switch_unregister() so new
callbacks are rejected and in-flight callbacks finish before teardown
proceeds, and document the lock-ordering contract on
usb_role_switch_unregister().

Fixes: b787a3e78175 ("usb: roles: don't get/set_role() when usb_role_switch is unregistered")
Cc: stable@vger.kernel.org
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Changes in v3:
- Add Cc: stable@vger.kernel.org (per Heikki Krogerus).
- Move the AI coding assistant note below ---.

Found and drafted with an AI coding assistant.

 drivers/usb/roles/class.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/roles/class.c b/drivers/usb/roles/class.c
index edec139..ce23e95 100644
--- a/drivers/usb/roles/class.c
+++ b/drivers/usb/roles/class.c
@@ -79,10 +79,11 @@ int usb_role_switch_set_role(struct usb_role_switch *sw, enum usb_role role)
 	if (IS_ERR_OR_NULL(sw))
 		return 0;
 
-	if (!sw->registered)
-		return -EOPNOTSUPP;
-
 	mutex_lock(&sw->lock);
+	if (!sw->registered) {
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
 
 	ret = sw->set(sw, role);
 	if (!ret) {
@@ -90,6 +91,7 @@ int usb_role_switch_set_role(struct usb_role_switch *sw, enum usb_role role)
 		kobject_uevent(&sw->dev.kobj, KOBJ_CHANGE);
 	}
 
+out:
 	mutex_unlock(&sw->lock);
 
 	return ret;
@@ -105,18 +107,21 @@ EXPORT_SYMBOL_GPL(usb_role_switch_set_role);
  */
 enum usb_role usb_role_switch_get_role(struct usb_role_switch *sw)
 {
-	enum usb_role role;
+	enum usb_role role = USB_ROLE_NONE;
 
-	if (IS_ERR_OR_NULL(sw) || !sw->registered)
+	if (IS_ERR_OR_NULL(sw))
 		return USB_ROLE_NONE;
 
 	mutex_lock(&sw->lock);
+	if (!sw->registered)
+		goto out;
 
 	if (sw->get)
 		role = sw->get(sw);
 	else
 		role = sw->role;
 
+out:
 	mutex_unlock(&sw->lock);
 
 	return role;
@@ -418,12 +423,16 @@ EXPORT_SYMBOL_GPL(usb_role_switch_register);
  * @sw: USB Role Switch
  *
  * Unregister switch that was registered with usb_role_switch_register().
+ * Callers must not hold locks acquired by the switch's ->set() or ->get()
+ * callbacks.
  */
 void usb_role_switch_unregister(struct usb_role_switch *sw)
 {
 	if (IS_ERR_OR_NULL(sw))
 		return;
+	mutex_lock(&sw->lock);
 	sw->registered = false;
+	mutex_unlock(&sw->lock);
 	if (dev_fwnode(&sw->dev))
 		component_del(&sw->dev, &connector_ops);
 	device_unregister(&sw->dev);
-- 
2.54.0 (Apple Git-157)



