Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415254;
	b=HskBg+shD8rNsed127j7+0d5FrtyGKqKXdC9cCIchqy5+qykXzky9AaZxGLY6dFudAE0
	 wN+ECSJSfIU5G5m/mMZPpmgKhwzYZhoOcDK16qe1SK/HK5ybMwROYLmccXFtYL6ot5bPy
	 +/Ko/d0ipbJszIvwGtkNOqpJiy98b6NS3icOK+5AflGsy9Sy5F4w0fKVIa04RLWlmtnkc
	 nzK1x+Sz2NaX5zrM/IGd394mzIo2573KGkSFCe2IEO01rVjLzNyxU1N555GpmWBoLSQaZ
	 y7+exS2mWO1Tsv9Xo9hSpIFahRQV1lR076ebI7ZiOC28gzflpEJFy+HRU1ttzJR/m4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415254;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=oLS+N0gVmnHXmGgpC1FLFELTNjblGmslWtiawG9bJgs=;
	b=oFFdsivjNZee6kLEo9u15yO5PZZzfaoasZSK06pSz8qWhESWR112QO228kSPDnrOSN26
	 fySQpIEK3fh3a+2ieP/s/jAkubXhn4lQh6049aRWr9yCeJVlUjovLqfcG/rN6lljSwiH3
	 2ERcSlWYUW9i9nIDPeCfzE1Hu+gdv7M7Ax/s0ZzofzD9UwT6KPfYq34Z8X/Bw20FRc7uK
	 Cz6LBSjn8ki+wA1h2w7UVEPrimn1+uz46BwhIRy6XsodI0S+1UghiFghATs1SGFNaHAnv
	 +8IEM3DT3VuAWUInjn+I1jt1V6DZv9/pHN/ehkWkE2x5Mu56BkdOEAbVrVKuTUHHgEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GScwYSMu;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5E7606A32C;
	Fri,  4 Dec 2026 20:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE5E7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GScwYSMu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796415253; x=1827951253;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=oLS+N0gVmnHXmGgpC1FLFELTNjblGmslWtiawG9bJgs=;
  b=GScwYSMuerwq1UVTdmqdXqk3zZr++wO2ngqpQWdII6DaNxxrHs240fig
   5UBXolVolSWeBWH8E6ASnlTJ85N5y6EX8RlesUlQlttjSVje1TLS8HGEv
   GZPDxHV6nx+wUIAK/2IhyTQtXWtZqzTdYtH/sm+WrkBNsovpk0Awez4WY
   E6gSy6saWwu7xVAPYoYcckYZQke7yhmSa+8lIAqgnpJdCNOXoLtUC3f9O
   9yT8osIx8X1HHm+w/6OIyMrdvcz3IJDfslph5ScUsWkxx8huLqK+HZdkb
   36J75/EY0x2KMv5lJHcozp72iOHLwfW7XQIHGGzwSGEAwfI6Zed75+PjU
   g==;
X-CSE-ConnectionGUID: EPkaogENS/eyqnXCd9HNuw==
X-CSE-MsgGUID: QUTe0PtJSKKn5SytWFqVwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5307060"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5307060"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 12:14:12 -0800
X-CSE-ConnectionGUID: uNYUllRARE6VxRWmDjSADA==
X-CSE-MsgGUID: 8DPlWNA+QrOHzmwnUMF81g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14359523"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 12:14:00 -0800
Date: Fri, 4 Dec 2026 22:13:57 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Aditya Garg <aditya.garg@linux.dev>
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
	Antoine Sidem <sidemantoine@gmail.com>,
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
	Nuno =?utf-8?B?U++/vQ==?= <nuno.sa@analog.com>,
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
Subject: Re: [PATCH 11/14] acpi: disable battery and adapter for x86 apple
 machines
Message-ID: <axMfBTJPg9srUTrW@ashevche-desk.local>
References: <axL1C-mnA4gNJNi6@ashevche-desk.local>
 <B6359248-87E3-41D7-81B0-668D3A7E859E@linux.dev>
 <axMcWBgx--Hh6GZm@ashevche-desk.local>
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axMcWBgx--Hh6GZm@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 10:02:46PM +0200, Andy Shevchenko wrote:
> On Sat, Dec 05, 2026 at 12:21:14AM +0530, Aditya Garg wrote:
> > > On 4 Dec 2026, at 10:45 PM, Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> > > On Fri, Dec 04, 2026 at 08:26:48PM +0530, Aditya Garg wrote:
> > >>> On 04-Dec-26 07:38 PM, Andy Shevchenko wrote:
> > >>> On Fri, Dec 04, 2026 at 08:12:51AM -0500, Atharva Tiwari wrote:

...

> > >>>> +    if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
> > >>>> +            IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
> > >>>> +        return -ENODEV;
> > >>> 
> > >>> This is a hack. And it's even indented wrongly.
> > >> 
> > >> Do you have a better idea to avoid using duplicate devices?
> > > 
> > > The commit message is poorly written to advice anything.
> > > It's unclear why we have duplicate drivers for the same ACPI HID to begin with.
> > > Can MAC case be enumerated differently? When the SMS driver is not compiled
> > > this one is still in use, why is it not a problem? So, there are many unaswered
> > > questions...
> > 
> > On Macs you can get battery and adapter stats using both ACPI and SMC. The
> > SMC reported values are more reliable so we developed a driver for that. But
> > if we use that driver, Linux thinks there are 2 batteries, one from ACPI and
> > other from SMC. So we need to disable it from ACPI.
> > 
> > One way is to simply check is the device is a Mac and disable ACPI
> > permanently. Other way is check if SMC is compiled or not. If not, fall back
> > to ACPI so that we don't loose battery.
> 
> Should we just disable ACPI0002 enumeration via a quirk in somewhere drivers/acpi/ ?
> Like acpi_create_platform_device() blocks the devices in the forbidden_id_list.

Since we have already acpi_quirk_skip_acpi_ac_and_battery() quirk, perhaps the
proper place is to have it only in utils.c and apply in sbs.c via a call to
acpi_quirk_skip_acpi_ac_and_battery(). Would that work?

> > I understand the issue with commit messages. The author's native language
> > isn't English so he is unable to communicate properly and thus is using AI to
> > write the messages. I'll try and help him here.

-- 
With Best Regards,
Andy Shevchenko


