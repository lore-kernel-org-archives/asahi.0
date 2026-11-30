Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044908;
	b=scpiIRQ0OiwsXhL7gO5zGnMKb3U97f0gQw0+0fkCc1n8kZLDMqjkFURBBoHMIqYoIkIE
	 qTOhf6NbNqTpxdDg3q6ONpKXEUXHi4JgL4D4k/oFijmfLP/LIKv+e8fA6YUyp/fBOo22+
	 Jk1yC0h9Y3UF/OwOtJINxtkZ4P08OflrosJDARXv7rfwV8ufTyO05e0kMEKnJXhJUA8ap
	 HDlJW1+kqYYvIFxDG2mM7UMoCJDih/50ibYwXRMeZqStBnoXouAxK1/F0cjt6r3v9AvzO
	 xSVKQyfGtexVla1f+VJp+UpJZOKPezHJHex5eDgrVu9iXqfBZ3Xm1XuFKWCv7snuQ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044908;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=5YQc2anIRgkFYe4PfmHIoUrfJ595OfxozHFJjoF9RyY=;
	b=t2tW5JEOHDctFarAmPgBL21/UE9j4keX1pm5qT2OHCZ7UXYOitaTB93KOwn1pccYKVVk
	 aIW345QediD2U8z324XchGo7NMpbEYP0CtiOyQORCFVZYjWQZf9tG2RrGMSpR0n/xv0uQ
	 3ZGww6/PFSHmORxAqbtu4jG/EdITaUAxh2NHmFKwpubIZVub2MPysVngEaeLGPueX8pqq
	 S6I9klSnTOxWc6m5KtptixgEXF0J84tzKWew2PnPT9SIc+FuNL6mH1N4ToiNR619+ss8E
	 tIhSdT5z6ljfmgXzaHYyfbpZVpHmMmlp/XqUhPDdjrY0nokfdz1E4euIVnAIIkmiV0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VaJt6OXC;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3635606A325
	for <asahi@lists.linux.dev>; Mon, 30 Nov 2026 13:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3635606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VaJt6OXC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796044908; x=1827580908;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=5YQc2anIRgkFYe4PfmHIoUrfJ595OfxozHFJjoF9RyY=;
  b=VaJt6OXCVCpzSLsGkoj5T2T7TFnCJvlVXxzoHRAZQ0rB9AN/MeryrVbU
   lMUIbz79M/jSw7OuX7aqJoVHncq6tvdlTHmujr0AVlwkltMWDXBum7UDE
   x0uazCP52OQryQQZl5b2k2hK/3R2MWXQNa5n7GniRGohJsciE7YoU/VtS
   BkIF+nPArlCAwRQkNTvzdeN6NZetcBXNcyBYco0HAtfzBANpj5gCKNJps
   ZY4vzYOoZu/0bA3ZDTrSf4rbMw0btiN81lsjwXXM6L7gXxr1490QYttLS
   4fRpw2RMo/+z5Xq3VZfswAjoGYOi1WMiBfmWESzWyILgF+b0OqU95ySYW
   Q==;
X-CSE-ConnectionGUID: Lu9rKd8cSSSx8wVJzpEH6w==
X-CSE-MsgGUID: biO18qtbR7CdRP+kySwqHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4837655"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4837655"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:21:46 -0800
X-CSE-ConnectionGUID: HxsFF6aCSPi2rHv1acOpug==
X-CSE-MsgGUID: j89Kp59/SvqtrOO27xFF3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13343862"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa009.fm.intel.com with ESMTP; 30 Nov 2026 05:21:43 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 3445498; Mon, 30 Nov 2026 14:21:43 +0100 (CET)
Date: Mon, 30 Nov 2026 14:21:43 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: iasnezhkov@gmail.com
Cc: gregkh@linuxfoundation.org, hdegoede@redhat.com, sven@kernel.org,
	j@jannau.net, Thinh.Nguyen@synopsys.com, asahi@lists.linux.dev,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] usb: roles: serialize registered checks and
 unregister under sw->lock
Message-ID: <aw14Z87zEOcIUwOT@black.igk.intel.com>
References: <20261126005318.71705-1-iasnezhkov@gmail.com>
 <20261126005318.71705-3-iasnezhkov@gmail.com>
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
In-Reply-To: <20261126005318.71705-3-iasnezhkov@gmail.com>

On Thu, Nov 26, 2026 at 12:53:20AM +0000, Ilia Snezhkov via B4 Relay wrote:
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
> Found and drafted with an AI coding assistant.
> 
> Fixes: b787a3e78175 ("usb: roles: don't get/set_role() when usb_role_switch is unregistered")
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>

Please CC stable:
https://docs.kernel.org/process/5.Posting.html#sending-the-patch

Thanks,

> ---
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
>  
>  	ret = sw->set(sw, role);
>  	if (!ret) {
> @@ -90,6 +91,7 @@ int usb_role_switch_set_role(struct usb_role_switch *sw, enum usb_role role)
>  		kobject_uevent(&sw->dev.kobj, KOBJ_CHANGE);
>  	}
>  
> +out:
>  	mutex_unlock(&sw->lock);
>  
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
> 

-- 
heikki
