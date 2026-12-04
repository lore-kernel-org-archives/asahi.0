Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415843;
	b=fkGDqnG8+ms9cChJehbhXOXWV92I8kVGoHyIcoj5tT63HQgTwLsykL4dWHuf8qw2Qni8
	 0WqxhOQMRZ1UpC3xvkLF90Nnqnj76ARpjBrjZKM1ZpOiQAbyl3jFt8pHytaGZ7VQzL6CJ
	 ddL4+np65jTgeeqmBxCuS1Cdgy7eRaFRY7ywEP4j3jLGnt87LGpos4xQj/nqzbCMnzsco
	 6LHaVUULhTrMBRx/r5BmblvBbhcBgRyFU2J3tkV6LrpRFs98CMOKKH0E/wA5i5TeJb34y
	 6Nuzo39IxBnv1yApKVJsO+6gVH4M38rRNPsunDxR2feiQlYhio2s7QSL7S4G0m7+kzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415843;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=51whCyTa/65KuvCo+uRaLLNlrWKKpqNkIRuCFoT4+G0=;
	b=3DBBR+3hYgUdzvj5dlJm7BhNJJxm/NxKpNiuysgpWo3Ct+nxArQv1UDTW4MJFPLgFGFi
	 7L4JdOi7JMYVPxY5BE3HE2n2hwpFnwZwvHnM3ypL8hm9fBlzI8q8K38qrancZaA3numzU
	 lDOvKw5VWMs5qNRLg1nsVA6hEOaSPwGMIL0SrrHHAUDVz9lAsjNDA9C1QliSE8pt8da2p
	 xIO4bYhKodgrMc9qpv6XJhlqJMRUOvRxQDXR1KS7+Oa5S8b1bH3RkpK0g783lNZrGxRhN
	 ML9B2L7XEfuWjSPDn/0GsqQ9O0DFYS9bDJKEk+RkbNdrZql8wis1JNUj9CjmOWSeC7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h5zH57Xo;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FC9606A322;
	Fri,  4 Dec 2026 20:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52FC9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h5zH57Xo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796415844; x=1827951844;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=51whCyTa/65KuvCo+uRaLLNlrWKKpqNkIRuCFoT4+G0=;
  b=h5zH57XoRzbxe6Cs87YRg3/aoYhQnRLF5oiTkSVrE5D1K9Jy08isEaqM
   Edz7zBjRTLuyB2LPjzzQF5AeFD28H95U1sUnF7W+Icb9FMKzX0roDCFAj
   ExrYbkKwASWJZkYCHRCshoBZX6KDZ3V4mHi4ZbgiOAYbwcSfLbGdSLlmu
   xAmBVfMoMcSc5wdA2bxI3hGrbKHBtlK9SK2NV8v7xBPr15nOJfxLzKu6i
   vnwnuqVowgWSciwC9gtPtAroHkAq0Xa3inlRqS7tXTLHL13lWbPCAx++Y
   YajySLLGApioo7ZRIKgPXxQD9blzemaHKMSmxNxOzqhEYAJtYIMoNcJAq
   w==;
X-CSE-ConnectionGUID: YmcaukLJSJmPXmiTlo2suw==
X-CSE-MsgGUID: I5byNiZPSUKxKao26G9p1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5293515"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5293515"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 12:24:03 -0800
X-CSE-ConnectionGUID: LJUu7G39TUa94pw6NujqVA==
X-CSE-MsgGUID: 85YT5Rq0RW64O/8liq8jbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14421976"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 12:23:51 -0800
Date: Fri, 4 Dec 2026 22:23:49 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: aditya.garg@linux.dev, alexandre.belloni@bootlin.com, andy@kernel.org,
	asahi@lists.linux.dev, bhelgaas@google.com, bp@alien8.de,
	brgl@kernel.org, dave.hansen@linux.intel.com, dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com, eric.snowberg@oracle.com,
	griffin@kroah.com, hansg@kernel.org, hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com, j@jannau.net, jarkko@kernel.org,
	jic23@kernel.org, jmorris@namei.org, keyrings@vger.kernel.org,
	lee@kernel.org, lenb@kernel.org, linusw@kernel.org,
	linux-acpi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org, linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org, linux@roeck-us.net,
	mfd@lists.linux.dev, mingo@redhat.com, neal@gompa.dev,
	nuno.sa@analog.com, paul@paul-moore.com, pavel@kernel.org,
	platform-driver-x86@vger.kernel.org, pv4k@odayny.com,
	rafael@kernel.org, roberto.sassu@huawei.com, serge@hallyn.com,
	sidemantoine@gmail.com, sre@kernel.org, sven@kernel.org,
	tglx@kernel.org, wim@linux-watchdog.org, x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Message-ID: <axMhVQ8seOE1nIVD@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
 <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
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
In-Reply-To: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 02:57:44PM -0500, Atharva Tiwari wrote:

...

> > > +	bool has_interrupt;
> > 
> > Why? Isn't non-positive value means no interrupt?

> > > +	bool interrupt_enabled;
> > 
> > Why? Isn't IRQ core provides something for this?
> 
> Sorry if i was not clear, but basically
> 
> has_interrupt means that there is a interrupt line present in ACPI and
> the driver should write to NTOK key.
> 
> interrupt_enabled means that interrupts are enabled (NTOK written successfully)
> and interrupts can be used for reading and writing, thats why when a interrupt
> is missed, the driver sets interrupt_enabled to 0:

Okay, so this is the state of the communication with the remote side.

> +	if (smc->interrupt_enabled) {
> +		if (wait_for_completion_timeout(&smc->cmd_done,
> +					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
> +			return 0;
> +
> +		smc->interrupt_enabled = 0;
> +		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
> +	}
> 
> interrupt_enabled is not used anywhere else except in the resume code.
> 
> I will remove the has_interrupt variable, because you said non-positive irq
> means no interrupt.

This is usual interpretation of a value in IRQ (that's why in many places in
the code it's signed; where it's unsigned 0 means NOIRQ).

-- 
With Best Regards,
Andy Shevchenko


