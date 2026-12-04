Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393585;
	b=d4z2ru8nOf6i7qtbje408E7YEozyqFX9wBNnVG6Nmsl5tayvrO36jQAb3YKOXcGCRyOY
	 Jjfeq2zkTLBjU0j4u/f6+hNKYQrb9hp4ombPZqPk6a7BGPRvKCSBXaFV6/AaHuULBDGo+
	 tVWauhBuZta0d+Yy5uxKqNX6/kCPEopaz1prIsqWsfbELrbzoFMiR2Mv1yT/VbGRwoWzN
	 Xk/SRneOBeaZESAI2q17Iz1gBl5hb7DSWbWPi4J/OHJZikHCTNCHmAVNkzalFhjuNL1Yv
	 D3OlOoMa4Sv9pHVCNkgh97IK5HmCEXyy6j/6nBGm5ZcY6vLnqlsVryGt615nEIPnelA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393585;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=DtCfjAt0M2LXPZxmQiDjRQJ3cNi5imdILpWawbew3tQ=;
	b=ZGKWFjFEqP2W27pNYa89cJw600U7MwQjIbstPfDArBKF2hT0+BR46CkdsenwlTqbIWvR
	 ZwhErnG9WIleCUIavMAlQ5g6/IDX/0cYTOVTHD7bKqxeQoQjIdb/Aj/kifOetQDK+5iRC
	 CnhSl8LkIlEjTGE4Qpvf2xI2vpfheBGS/tlq785XFNlEW6hZ6vgROGJnFMa/ts+zf9Im7
	 whrnVOoqmK+gXTZ/h3JFlnByYui9an1JM1HQ6I0/zJCGE7aJeogH+OhN2BW0rfsFIT0/2
	 TkRfE7Meiyh4fgctcyBG7kvo7dtoKG8Xf11hKiR/tGC8Wf8p2Y3ibPX3thCh2LNUC2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mKV12Hqh;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A48606A322;
	Fri,  4 Dec 2026 14:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A48606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mKV12Hqh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796393586; x=1827929586;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=DtCfjAt0M2LXPZxmQiDjRQJ3cNi5imdILpWawbew3tQ=;
  b=mKV12Hqh9faPCUWDngj/zAwKldmw14Jln08GLfAHoSWCjl9Kiwwaoc3h
   DebLgpGP68RddI24BAx81ySvJb04kyN1eruEavtEcnAf15WT5GBSlIh5F
   RHJw2+MTzQRKmRCJn2uYK3lqzdFz4PViGay8EsELp6tRsYvcrKbs52h80
   GGQH3xNqzgwEBhFk8b11EtntZqAGPkKiAQT7KcBCDTJki3aUxXdjTZp3f
   qMjNTn61HS7d58UwdonFf80ulXhuv3aUKGUMg3d86NixXoGzgyqg4yPhp
   2G9+Qsj0GHl8NNgUXcew7cKVNfV/EcPt+t8fsKRzMQtl+3bvEmFL6I1KH
   g==;
X-CSE-ConnectionGUID: LwNqVQ5iRdupJnFEMISLBQ==
X-CSE-MsgGUID: anmO2bhcRHqeiYN+/s3dIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5393343"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5393343"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:13:05 -0800
X-CSE-ConnectionGUID: 05K2PdLZT4GEB+xRSYZy8g==
X-CSE-MsgGUID: Jnc9HB3ER0+xB/GWgTndcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15848120"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:12:53 -0800
Date: Fri, 4 Dec 2026 16:12:50 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: Aditya Garg <aditya.garg@linux.dev>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>, linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org, asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org, linux-leds@vger.kernel.org,
	mfd@lists.linux.dev, platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org, linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH 07/14] rtc: add support for x86 macs in macsmc-rtc
Message-ID: <axLKYu1AxH7NJF1Z@ashevche-desk.local>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-8-atharvatiwarilinuxdev@gmail.com>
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
In-Reply-To: <20261204131619.5059-8-atharvatiwarilinuxdev@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 08:12:47AM -0500, Atharva Tiwari wrote:
> Make macsmc-rtc work on Intel Macs. The ACPI RTC doesn't
> work correctly on T2 Macs, so the clock from the SMC is
> used instead.
> 
> On these machines the time offset is kept in the SMC instead
> of NVMEM, and the clock rate is read from the SMC too.

...

> +static bool force_clkm;
> +module_param(force_clkm, bool, 0644);
> +MODULE_PARM_DESC(force_clkm, "Force CLKM Key, instead of trying to use CLKL");

No, why?!

...

>  struct macsmc_rtc {
>  	struct device *dev;
>  	struct apple_smc *smc;
>  	struct rtc_device *rtc_dev;
>  	struct nvmem_cell *rtc_offset;
> +	uint8_t shift;

No, use kernel types.

> +	bool async_rtc;
>  };

...

> +static int macsmc_rtc_read_clkl(struct macsmc_rtc *rtc, u64 *ctr)
> +{
> +	u64 request = 0xffffffffffffULL;
> +	u64 response = 0;
> +	int i, j, ret;
> +
> +	for (i = 0; i < 4; i++) {
> +		for (j = 0; j < 40; j++) {
> +			ret = apple_smc_write(rtc->smc, SMC_KEY(CLKL), &request, RTC_BYTES);
> +			if (ret == RTC_BYTES)
> +				break;
> +		}
> +		if (ret != RTC_BYTES)
> +			continue;
> +
> +		msleep(20);
> +
> +		for (j = 0; j < 20; j++) {
> +			ret = apple_smc_read(rtc->smc, SMC_KEY(CLKL), &response, RTC_BYTES);
> +			if (ret == RTC_BYTES) {
> +				if ((response & 0x7fff) == 5 || (response & 0x7fff) == 6)
> +					return -EAGAIN;
> +
> +				if (response != 0xffffffffffffULL) {
> +					*ctr = response;
> +					return RTC_BYTES;
> +				}
> +			}
> +			fsleep(1000);
> +		}
> +	}
> +
> +	return -EIO;
> +}

Really, folks, read the last a year code or so to understand why the above is
no go (style-wise). It's your homework, you can find all of the typical issues
in the mailing list archives.

...

> +MODULE_ALIAS("platform:macsmc-rtc");

Are you sure it's a best approach?

...

Overall impression that you copied'n'pasted AI slop without much effort made on
editing and understanding. Also looks like each patch requires a logical split
to a mini-series.

-- 
With Best Regards,
Andy Shevchenko


