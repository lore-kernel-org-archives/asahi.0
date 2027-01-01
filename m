Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.39.247.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815682;
	b=Z8nmOciWCHg55Scp3yuSU9BthGH8OB7Fh9TB1/OXby4PyfPgdtc1AnguW5rEIMjvq/S9
	 t2gRXwMGoceffeLqkXZD/SPOfphhVuKNUtZIlxQ80/es5ts6F5qkg5f519/SDp0SCfa8F
	 PqXsO/zRMmW8aw8TgNyGnLtSCNte88EZzUniaDtEpNJEJFZQhK4PXWxa8k8FFtcm2oGBd
	 W/YZ8uJfQ7JS7S6UefA4+/QMo18YMId7xHD4pmrOCUH/2i+OJOBPour0xQCI8M9HzUomk
	 5RDcLTWF5jnECM/zuZoLPSHxnG0PU23eQaBa9CTHP0tJcUsoN4ZJKAfhu3nr/R8//cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815682;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Date:MIME-Version:Subject:To:
	 Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=p7MmcV7N2GqxZS/zlFcSHCoRM3owAy0qTYn7rhxOurs=;
	b=LY82H38Gu7WMdD6DuhlldokdIa3ViDWmoFjzpSB1sHc0DdYdt+hfW3wJHZDxiNMJytb2
	 q0rbsitE/oNgLcQs7lIdeXuNTZQIziEJvQ2FwzLWzrSOSzwdM572iqps3pda2eBMCBHZc
	 ktS2M/GJolFQx4AHELMJz83ESkcoI+8CDUKoUlDTyLpqvwMuAPeZuMtzAqo5yPU1GBtF4
	 rDhisIDrz993J1RMwPHsT3vvY25QxvqTSndxPifwAk95fg/tHiENvUOj7n9uaBmmT2UEs
	 +Pf9vRJn3NFygRgFvyck4QYBkXaW0HZZ1o9b6FCOoz9V2bg2uI+0TgeEOtLvZqsI33A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cyberchaos.dev;
	spf=pass smtp.mailfrom=cyberchaos.dev;
	dkim=pass header.d=cyberchaos.dev header.i=@cyberchaos.dev header.a=rsa-sha256 header.s=mail header.b=HlNB59g1;
	arc=none smtp.remote-ip=195.39.247.168
Received: from mail.cyberchaos.dev (mail.cyberchaos.dev [195.39.247.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE83D606A31F
	for <asahi@lists.linux.dev>; Fri,  1 Jan 2027 15:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE83D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cyberchaos.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cyberchaos.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cyberchaos.dev header.i=@cyberchaos.dev header.a=rsa-sha256 header.s=mail header.b=HlNB59g1
Message-ID: <9da96e0b-e46f-4009-91d4-ecfbed934157@cyberchaos.dev>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cyberchaos.dev;
	s=mail; t=1798815673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p7MmcV7N2GqxZS/zlFcSHCoRM3owAy0qTYn7rhxOurs=;
	b=HlNB59g1ECHc55i+c/KUJREIBAJtkcOWjenCUw6CJUxaHlv/BGTQzrFsHrdBJu4PXkHgAG
	jb5Tc5fIE7gOhxsTWpaGDGYssyWIfKwzSWUN59hbyOSlNw/ec8q3rVNAsqgU7kNFzNhF3b
	bpf7a/ccTgKm95mqVDGGyX/QzahUo7A=
Date: Fri, 1 Jan 2027 16:01:12 +0100
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] nvme: do not reset controllers in NVME_CTRL_NEW state
To: Maurizio Lombardi <mlombard@arkamax.eu>,
 Yureka Lilian <yureka@cyberchaos.dev>,
 Maurizio Lombardi <mlombard@redhat.com>, kbusch@kernel.org
Cc: linux-nvme@lists.infradead.org, hch@lst.de, hare@suse.de,
 dwagner@suse.de, asahi@lists.linux.dev, Sven Peter <sven@kernel.org>
References: <20260915095827.698928-1-mlombard@redhat.com>
 <94912d46-381d-4988-800a-6ef3b595233f@cyberchaos.dev>
 <DLV7F9W5HSFS.1D5WQW59ZEHEL@arkamax.eu> <DLV87HMYWE6U.BG10862VYDK@arkamax.eu>
 <a8975c9a-b0c8-41cf-90e4-a770666e975a@cyberchaos.dev>
 <DNMA24ZL4L1W.3V00E2FYM0P2S@arkamax.eu>
Content-Language: en-US
From: Yureka <yureka@cyberchaos.dev>
In-Reply-To: <DNMA24ZL4L1W.3V00E2FYM0P2S@arkamax.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 16:54, Maurizio Lombardi wrote:
> On Sat Oct 3, 2026 at 4:22 PM CEST, Yureka Lilian wrote:
>> On 10/3/26 15:09, Maurizio Lombardi wrote:
>>> On Sat Oct 3, 2026 at 2:33 PM CEST, Maurizio Lombardi wrote:
>>>> Thanks for reporting this,
>>>> it seems that nvme-apple is the only driver that still initializes the
>>>> controller by performing a reset directly from a NEW state.
>>>>
>>>> This should be easy to fix by moving the state to CONNECTING in
>>>> apple_nvme_probe, just before nvme_reset_ctrl() is called.
>>> Ops, this won't work, as we can enter the resetting state only when the
>>> controller is live.
>>>
>>> Keith, I think we have no other option but revert this patch to unbreak
>>> apple-nvme until I find a proper fix.
>>>
>>> Maurizio
>>
>> When you eventually propose a new variant of this, I can certainly test
>> it with nvme-apple.
> Hello,
>
> would you be able to test this patch?
> It must be applied on top of the "nvme: do not reset controllers in
> NVME_CTRL_NEW state" patch.
>
>
>
> nvme-apple: align initial probe state machine with nvme-pci
>
> Currently, the nvme-apple driver relies on nvme_reset_ctrl() for its
> initial probe, using a NEW -> RESETTING -> CONNECTING -> LIVE state
> transition.
>
> Refactor the initial probe to initialize the controller to match the
> standard NVMe host pattern established by nvme-pci, so it directly
> uses the correct NEW -> CONNECTING -> LIVE sequence.
>
> - Extract the controller bring-up from apple_nvme_reset_work() into the
>    reusable apple_nvme_boot(), apple_nvme_setup_io_queues() and
>    apple_nvme_setup_ctrl() helpers, so that the initial probe and the
>    reset path run the exact same sequence and only the parts that are
>    specific to them are left in the two callers.
>
> - Execute the controller bring-up synchronously in apple_nvme_probe().
>
> - Drop the legacy async probe machinery, which only existed to wait for
>    reset_work to complete, and set .probe_type =
>    PROBE_PREFER_ASYNCHRONOUS like nvme-pci.
>
> The controller becomes visible in sysfs as soon as nvme_add_ctrl()
> returns, but a reset can no longer be started in the NEW state, and
> reset requests are rejected while a controller is CONNECTING as well,
> so reset_work() cannot run concurrently with the bring-up in probe()
> up to the point where the controller is marked LIVE.
>
> Since probe() now reports the failure to the driver core instead of
> letting reset_work() tear the controller down asynchronously,
> apple_nvme_remove() is no longer called on that path and probe() has
> to do the full teardown itself:
>
> As a result, apple_nvme_reset_work() is now exclusively invoked for
> real resets, mirroring the behavior of nvme-pci.
>
> Signed-off-by: Maurizio Lombardi <mlombard@redhat.com>
> ---
>   drivers/nvme/host/apple.c | 134 ++++++++++++++++++++++++++------------
>   1 file changed, 94 insertions(+), 40 deletions(-)
>
> diff --git a/drivers/nvme/host/apple.c b/drivers/nvme/host/apple.c
> index 7e104f43ecc9..4dd74b96c95c 100644
> --- a/drivers/nvme/host/apple.c
> +++ b/drivers/nvme/host/apple.c
> @@ -9,7 +9,6 @@
>    * Copyright (c) 2015-2016 HGST, a Western Digital Company.
>    */
>   
> -#include <linux/async.h>
>   #include <linux/blkdev.h>
>   #include <linux/blk-mq.h>
>   #include <linux/device.h>
> @@ -1040,20 +1039,10 @@ static void apple_nvme_init_queue(struct apple_nvme_queue *q)
>   	apple_nvme_enable_queue(q);
>   }
>   
> -static void apple_nvme_reset_work(struct work_struct *work)
> +static int apple_nvme_boot(struct apple_nvme *anv)
>   {
> -	unsigned int nr_io_queues = 1;
> -	int ret;
>   	u32 boot_status, aqa;
> -	struct apple_nvme *anv =
> -		container_of(work, struct apple_nvme, ctrl.reset_work);
> -	enum nvme_ctrl_state state = nvme_ctrl_state(&anv->ctrl);
> -
> -	if (state != NVME_CTRL_RESETTING) {
> -		dev_warn(anv->dev, "ctrl state %d is not RESETTING\n", state);
> -		ret = -ENODEV;
> -		goto out;
> -	}
> +	int ret;
>   
>   	/* there's unfortunately no known way to recover if RTKit crashed :( */
>   	if (apple_rtkit_is_crashed(anv->rtk)) {
> @@ -1181,22 +1170,19 @@ static void apple_nvme_reset_work(struct work_struct *work)
>   	dev_dbg(anv->dev, "Starting admin queue");
>   	apple_nvme_init_queue(&anv->adminq);
>   	nvme_unquiesce_admin_queue(&anv->ctrl);
> +out:
> +	return ret;
> +}
>   
> -	if (!nvme_change_ctrl_state(&anv->ctrl, NVME_CTRL_CONNECTING)) {
> -		dev_warn(anv->ctrl.device,
> -			 "failed to mark controller CONNECTING\n");
> -		ret = -ENODEV;
> -		goto out;
> -	}
> -
> -	ret = nvme_init_ctrl_finish(&anv->ctrl, false);
> -	if (ret)
> -		goto out;
> +static int apple_nvme_setup_io_queues(struct apple_nvme *anv)
> +{
> +	unsigned int nr_io_queues;
> +	int ret;
>   
>   	dev_dbg(anv->dev, "Creating IOCQ");
>   	ret = apple_nvme_create_cq(anv);
>   	if (ret)
> -		goto out;
> +		return ret;
>   	dev_dbg(anv->dev, "Creating IOSQ");
>   	ret = apple_nvme_create_sq(anv);
>   	if (ret)
> @@ -1229,11 +1215,65 @@ static void apple_nvme_reset_work(struct work_struct *work)
>   	blk_mq_update_nr_hw_queues(&anv->tagset, 1);
>   	nvme_unfreeze(&anv->ctrl);
>   
> +	return 0;
> +
> +out_remove_sq:
> +	apple_nvme_remove_sq(anv);
> +out_remove_cq:
> +	apple_nvme_remove_cq(anv);
> +	return ret;
> +}
> +
> +/*
> + * Bring the controller up to the point where it is ready to be marked LIVE:
> + * boot the ANS firmware, mark the controller CONNECTING and run the NVMe
> + * initialization until the I/O queue is usable.
> + *
> + * Shared by the initial probe and by apple_nvme_reset_work().
> + */
> +static int apple_nvme_setup_ctrl(struct apple_nvme *anv)
> +{
> +	int ret;
> +
> +	ret = apple_nvme_boot(anv);
> +	if (ret)
> +		return ret;
> +
> +	if (!nvme_change_ctrl_state(&anv->ctrl, NVME_CTRL_CONNECTING)) {
> +		dev_warn(anv->ctrl.device,
> +			 "failed to mark controller CONNECTING\n");
> +		return -ENODEV;
> +	}
> +
> +	ret = nvme_init_ctrl_finish(&anv->ctrl, false);
> +	if (ret)
> +		return ret;
> +
> +	return apple_nvme_setup_io_queues(anv);
> +}
> +
> +static void apple_nvme_reset_work(struct work_struct *work)
> +{
> +	struct apple_nvme *anv =
> +		container_of(work, struct apple_nvme, ctrl.reset_work);
> +	enum nvme_ctrl_state state = nvme_ctrl_state(&anv->ctrl);
> +	int ret;
> +
> +	if (state != NVME_CTRL_RESETTING) {
> +		dev_warn(anv->dev, "ctrl state %d is not RESETTING\n", state);
> +		ret = -ENODEV;
> +		goto out;
> +	}
> +
> +	ret = apple_nvme_setup_ctrl(anv);
> +	if (ret)
> +		goto out;
> +
>   	if (!nvme_change_ctrl_state(&anv->ctrl, NVME_CTRL_LIVE)) {
>   		dev_warn(anv->ctrl.device,
>   			 "failed to mark controller live state\n");
>   		ret = -ENODEV;
> -		goto out_remove_sq;
> +		goto out;
>   	}
>   
>   	nvme_start_ctrl(&anv->ctrl);
> @@ -1241,10 +1281,6 @@ static void apple_nvme_reset_work(struct work_struct *work)
>   	dev_dbg(anv->dev, "ANS boot and NVMe init completed.");
>   	return;
>   
> -out_remove_sq:
> -	apple_nvme_remove_sq(anv);
> -out_remove_cq:
> -	apple_nvme_remove_cq(anv);
>   out:
>   	dev_warn(anv->ctrl.device, "Reset failure status: %d\n", ret);
>   	nvme_change_ctrl_state(&anv->ctrl, NVME_CTRL_DELETING);
> @@ -1306,15 +1342,6 @@ static const struct nvme_ctrl_ops nvme_ctrl_ops = {
>   	.get_virt_boundary = nvme_get_virt_boundary,
>   };
>   
> -static void apple_nvme_async_probe(void *data, async_cookie_t cookie)
> -{
> -	struct apple_nvme *anv = data;
> -
> -	flush_work(&anv->ctrl.reset_work);
> -	flush_work(&anv->ctrl.scan_work);
> -	nvme_put_ctrl(&anv->ctrl);
> -}
> -
>   static void devm_apple_nvme_put_tag_set(void *data)
>   {
>   	blk_mq_free_tag_set(data);
> @@ -1637,16 +1664,42 @@ static int apple_nvme_probe(struct platform_device *pdev)
>   		goto out_uninit_ctrl;
>   	}
>   
> -	nvme_reset_ctrl(&anv->ctrl);
> -	async_schedule(apple_nvme_async_probe, anv);
> +	ret = apple_nvme_setup_ctrl(anv);
> +	if (ret)
> +		goto out_disable;
> +
> +	if (!nvme_change_ctrl_state(&anv->ctrl, NVME_CTRL_LIVE)) {
> +		dev_warn(anv->ctrl.device,
> +			 "failed to mark controller live state\n");
> +		ret = -ENODEV;
> +		goto out_disable;
> +	}
> +
> +	nvme_start_ctrl(&anv->ctrl);
> +
> +	flush_work(&anv->ctrl.scan_work);
> +	nvme_put_ctrl(&anv->ctrl);
>   
>   	return 0;
>   
> +out_disable:
> +	nvme_change_ctrl_state(&anv->ctrl, NVME_CTRL_DELETING);
> +	apple_nvme_disable(anv, true);
> +	if (anv->ctrl.admin_q && !blk_queue_dying(anv->ctrl.admin_q)) {
> +		nvme_unquiesce_admin_queue(&anv->ctrl);
> +		blk_mq_destroy_queue(anv->ctrl.admin_q);
> +	}
>   out_uninit_ctrl:
>   	nvme_uninit_ctrl(&anv->ctrl);
> +
> +	if (apple_rtkit_is_running(anv->rtk)) {
> +		apple_rtkit_shutdown(anv->rtk);
> +		writel(0, anv->mmio_coproc + APPLE_ANS_COPROC_CPU_CONTROL);
> +	}
>   out_put_ctrl:
>   	nvme_put_ctrl(&anv->ctrl);
>   	apple_nvme_detach_genpd(anv);
> +	dev_err_probe(&pdev->dev, ret, "probe failed");
>   	return ret;
>   }
>   
> @@ -1749,6 +1802,7 @@ static struct platform_driver apple_nvme_driver = {
>   		.name = "nvme-apple",
>   		.of_match_table = apple_nvme_of_match,
>   		.pm = pm_sleep_ptr(&apple_nvme_pm_ops),
> +		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
>   	},
>   	.probe = apple_nvme_probe,
>   	.remove = apple_nvme_remove,


Hi Maurizio,

sorry for the long wait. Applying this on top of the original "nvme: do 
not reset controllers in NVME_CTRL_NEW state" patch seems to work on my 
Apple M4 / T8132 box (the /dev/nvme0n*p* devices appear and are usable).

So:

Tested-by: Yureka <yureka@cyberchaos.dev>

Thank you!

