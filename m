Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379004;
	b=0THqKoHdchHtRIDZBlo+1k+bDozLmIVuJ3YnoQGHKhPqRzGwjqrYRq+HE2tQ4XApHGB4
	 ZYqBZ4W4WP4HUeLUNYlpb2h3odeSz/kWIAUvf8r3WLbphmjoHoe2suiaHKBQkGkmmMcWo
	 g827IwhPzyHEYxtYf6tSS30bmh3MTTagU6lzo1NeC6nRRsKgIdbFFMS9GRu2iQI/vZmp+
	 ggyj9uK1WE6mlcpjqwlwZ8uFdFbXkrKBvu9/02NhjmEkHuR4yjjd400iFHtBLGwNbroos
	 M29rMbrh6VzKZUkb4fW/hvANC1rG1Og0aFE1CEX9iEDnTvff7ngIKKaZfYCE67s8Aqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379004;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=U3hKJyZdrARjvX9R8URbfNBSwKrf1tsHww8UENjJu3Q=;
	b=cJMBYjZRIWX6KjJ8r0PETNc9NxuIlcfDd+ZLqYmMfiz82di39vBcqIlSAQ8CEkUvUHUe
	 fMbeVSCiQy9AwhVLyYumYAsW9DryNATUWn5FYHyxnSH+Wz4H/478pbD92qTdmeJ4bt96s
	 hihUd6tMFoFJHvxXOJieaR42fbyHcHhCt2LBX/sdJFe5vuRhdyymHieLYkRgnB0ItTNKe
	 FWKEXSFgqycBnvPLVrsTqKUjwxVxf8xoGExUaz5GiJ9jVlTXvqSigwPz7CLdMSyfT6rDC
	 4jFZnxMbNZBZ4qtJKDS0GtkbtnxqJIe+2EXg9pKl9xomxdn/ig0Er93pqDR2ZaNeH6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EVkUY2at;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F266606A322
	for <asahi@lists.linux.dev>; Fri,  4 Dec 2026 10:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F266606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EVkUY2at
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796379004; x=1827915004;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=U3hKJyZdrARjvX9R8URbfNBSwKrf1tsHww8UENjJu3Q=;
  b=EVkUY2atFYtP6PQbUO35GyykMRo3ggajHFrBz79nvA34Wr49/uNEqZev
   7XH8KZfwVc9vXmX5WtjZkg0UyHFsxmMtszQzaTTg4QVNlil1jo04Thqko
   UiTz3pgoUqKCBADic7t3oKRrFL4EHzwJORDmb/+PdSrX9xjP/FadSXy+f
   6ywSseZhEseO4af3tr2BLNRu2TVReEaUKyoN2X5l4FmjPkfVUQRO7uc93
   axPYpV0CVtQNUFM4M286lMsRJ3RY5Zon/5bdlEl9pS/U821/DbjpYXyef
   UlsyNoldqhRjTieeCh3O9xuKog3fJfftrqItUF/wqM4cBC6kdtQUbygtp
   Q==;
X-CSE-ConnectionGUID: X9Js1bEnSJ+bSHbEwEBDgg==
X-CSE-MsgGUID: /m4auVYaRnaekK5Gjt2YtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5374460"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5374460"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 02:10:03 -0800
X-CSE-ConnectionGUID: uDXNhtHOTxi8/xP041Ed6Q==
X-CSE-MsgGUID: fbuOnoc0RGOFKYaW6QTJPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14620088"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa010.fm.intel.com with ESMTP; 04 Dec 2026 02:10:01 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 55BDF98; Fri, 04 Dec 2026 11:09:59 +0100 (CET)
Date: Fri, 4 Dec 2026 11:09:59 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: iasnezhkov@gmail.com
Cc: gregkh@linuxfoundation.org, hdegoede@redhat.com, sven@kernel.org,
	j@jannau.net, Thinh.Nguyen@synopsys.com, asahi@lists.linux.dev,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] usb: roles: serialize registered checks and
 unregister under sw->lock
Message-ID: <axKRdxbxbLXY5ytH@black.igk.intel.com>
References: <20261130154304.90482-1-iasnezhkov@gmail.com>
 <20261130154304.90482-3-iasnezhkov@gmail.com>
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130154304.90482-3-iasnezhkov@gmail.com>

On Mon, Nov 30, 2026 at 03:43:06PM +0000, Ilia Snezhkov via B4 Relay wrote:
> From: Ilia Snezhkov <iasnezhkov@gmail.com>
> 
> usb_role_switch_set_role() and usb_role_switch_get_role() check
> sw->registered outside sw->lock, while usb_role_switch_unregister()
> clears sw->registered without acquiring sw->lock.
> 
> A consumer can observe sw->registered == true, be preempted before
> acquiring sw->lock, and still invoke sw->set() or sw->get() after
> usb_role_switch_unregister() has returned and the provider driver has
> torn down its state. Likewise, an in-flight callback already holding
> sw->lock is not drained before usb_role_switch_unregister() returns.
> 
> Move the sw->registered check inside sw->lock in both
> usb_role_switch_set_role() and usb_role_switch_get_role(), clear
> sw->registered under sw->lock in usb_role_switch_unregister() so new
> callbacks are rejected and in-flight callbacks finish before teardown
> proceeds, and document the lock-ordering contract on
> usb_role_switch_unregister().
> 
> Fixes: b787a3e78175 ("usb: roles: don't get/set_role() when usb_role_switch is unregistered")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
> ---
> Changes in v3:
> - Add Cc: stable@vger.kernel.org (per Heikki Krogerus).
> - Move the AI coding assistant note below ---.
> 
> Found and drafted with an AI coding assistant.
> 
>  drivers/usb/roles/class.c | 19 ++++++++++++++-----
>  1 file changed, 14 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/usb/roles/class.c b/drivers/usb/roles/class.c
> index edec139..ce23e95 100644
> --- a/drivers/usb/roles/class.c
> +++ b/drivers/usb/roles/class.c
> @@ -79,10 +79,11 @@ int usb_role_switch_set_role(struct usb_role_switch *sw, enum usb_role role)
>  	if (IS_ERR_OR_NULL(sw))
>  		return 0;
>  
> -	if (!sw->registered)
> -		return -EOPNOTSUPP;
> -
>  	mutex_lock(&sw->lock);
> +	if (!sw->registered) {
> +		ret = -EOPNOTSUPP;
> +		goto out;
> +	}

Sorry, I failed to notice this before, but with guard(mutex) you can
avoid adding the label.

        guard(mutex)(&sw->lock);

	if (!sw->registered)
		return -EOPNOTSUPP;

>  	ret = sw->set(sw, role);
>  	if (!ret) {
> @@ -90,6 +91,7 @@ int usb_role_switch_set_role(struct usb_role_switch *sw, enum usb_role role)
>  		kobject_uevent(&sw->dev.kobj, KOBJ_CHANGE);
>  	}
>  
> +out:
>  	mutex_unlock(&sw->lock);

Then just drop that mutex_unlock().

>  	return ret;
> @@ -105,18 +107,21 @@ EXPORT_SYMBOL_GPL(usb_role_switch_set_role);
>   */
>  enum usb_role usb_role_switch_get_role(struct usb_role_switch *sw)
>  {
> -	enum usb_role role;
> +	enum usb_role role = USB_ROLE_NONE;
>  
> -	if (IS_ERR_OR_NULL(sw) || !sw->registered)
> +	if (IS_ERR_OR_NULL(sw))
>  		return USB_ROLE_NONE;
>  
>  	mutex_lock(&sw->lock);
> +	if (!sw->registered)
> +		goto out;
>  
>  	if (sw->get)
>  		role = sw->get(sw);
>  	else
>  		role = sw->role;
>  
> +out:

The same here.

Thanks,

>  	mutex_unlock(&sw->lock);
>  
>  	return role;
> @@ -418,12 +423,16 @@ EXPORT_SYMBOL_GPL(usb_role_switch_register);
>   * @sw: USB Role Switch
>   *
>   * Unregister switch that was registered with usb_role_switch_register().
> + * Callers must not hold locks acquired by the switch's ->set() or ->get()
> + * callbacks.
>   */
>  void usb_role_switch_unregister(struct usb_role_switch *sw)
>  {
>  	if (IS_ERR_OR_NULL(sw))
>  		return;
> +	mutex_lock(&sw->lock);
>  	sw->registered = false;
> +	mutex_unlock(&sw->lock);
>  	if (dev_fwnode(&sw->dev))
>  		component_del(&sw->dev, &connector_ops);
>  	device_unregister(&sw->dev);
> -- 
> 2.54.0 (Apple Git-157)
> 
> 

-- 
heikki
