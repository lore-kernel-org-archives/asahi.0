Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169686;
	b=3oPdC1tHlwx57VhVFzdqWkj0gpmv/E+vlKaFVxfwhhDiVC6SsqSIf7r6J/WW64LrzQap
	 aIXR+zsaODsOzQy27OATZsf4NUfh7K2o8DV8CsPvnZnxWj+oZTli5AZU5X6Y7VRUegWV0
	 0u9+3XJCoOWTQnpZVXTOyp55Mfr0ShczXuoHwVmT251jphTBO1OrPecH50XX7XEIcIFHC
	 YqTwD9Pm+6mp5AtktUDMcZ9ZvslZzWn2dm7H/OwUen6l2X97CindKYyRggp0LhYyeOFAy
	 baPknCKWfkOV6sgOw+4qKd3ZOh87O02eb7e9FoY433RGttmFF99K/mS8hlkHKNxlUtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169686;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=;
	b=j1gdpurrZrJ6qolIWDKfekPo3i8KjgbnsbEqaNyeOgu8s1DDW4xESDJEBtmP6lnOuez9
	 ClXRjProe+hDfEKzIbw279Xx2t1VDPCcgsiS3WghFnsR4L/KRiTHYyQVitR+FIg3nbsRs
	 SqZIkv1PlOvbmSwo/VsU5dmzQ5f1yxcjS+MSn8yu1cZxIm7z9sqGaAAFduVQHp0wTB/g1
	 F+TenUCaaRf7c04ptYEmL/mNPAugMXL93Ofw3bU5LlWKW6qtlTj385yasZ5Q0qUT1RebD
	 yDLuK985aOWzhclMqkvzXK9Ds6y/6qDaS4u4AJ3QAyXys7VeMQy8KhiVtEG38vY9wgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SfLcFaUh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YSL7ZBgN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FC5606A329
	for <asahi@lists.linux.dev>; Sun, 13 Dec 2026 13:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FC5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SfLcFaUh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YSL7ZBgN
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaRgR864582
	for <asahi@lists.linux.dev>; Sun, 13 Dec 2026 13:48:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=; b=SfLcFaUhOqFmkwhI
	Od8JL33IMP5UAnO6rXxKaGhEIj6fY0mBmS/du/0L8jE+s9+aF1Jmx9U3p1YfShNY
	eMW2lxgwvyB41xobenXYAymX8NMMrPoi0FicaUjIVArMSjZniEkehjPTp3AAW71k
	BOSu7WnL0FavsnXC1b2CAnDjxwzL1lpAEs+4ht0WTmYIi+F7b1CMkVtyOUh8qD52
	JtS25SOZSIQJUedEjlLyQUIN8x68hioieO3ABR/7HolfDViPzcCX2u+5GDhx6QBT
	oo5cWcfjkZg+3Vk3GMtfbzI080uOVbw9S1AcW9JapsvPFJYja/XPv4bwAdvjAqn1
	T6oFIA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykvartb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <asahi@lists.linux.dev>; Sun, 13 Dec 2026 13:48:05 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so944696a91.2
        for <asahi@lists.linux.dev>; Sun, 13 Dec 2026 05:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797169685; x=1797774485; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=;
        b=YSL7ZBgNsHJACRPPzZMGLCXuf/ge74tJT0gSABsFQeoUmNeXMCRCht0L64pvv7ynPt
         sqBOUq1hIISYLCA43PnwWst5K13fG6j9OSG21JRvlPDCWfKWEhj1ZAj9tiOXy+bfYnbb
         S1Z7YBzq0soVLaouBuOEZj9lWwWN4mFGGBkG8wxor+1wESIJQAqwP7yayPTrO82BxMa7
         W37dh7fy4H29wpvIB+M4Sb7HfdUKVH2Xha6qQ5ZPnhgqoXkJQ+cFsshEzVOVBvJlb1Fo
         DyCySCH6ST7RjtOhyTRF1plL9Ps+YX4jK91pUEvboXQW6PeQw4i08zmoCGoF3YCc3K0C
         OLSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797169685; x=1797774485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=;
        b=ROTQLdW5v6W6AqGbNZjzjjLvfEecGNIx0tYey46a8C7kP/afWzzdjbVtnuwS03QIH7
         QDTX7PtPh06dTL6ZLQEUBAE53Kev3AqByH7crj5d7GIHGyw8TnDqOjyH1jMhXCVFBqWb
         8K8ZFGQsR50AX274qXwAuLSbO0GWzna+PbKkBJYCTXneY4OOyqHf2egP7he163n1U1xh
         F+09UGTcImPbY/Leb/xJMWt2egWhaMHuMqd/XbB3JzTyok5GS6J6CSYW71p8uuNiI5Lp
         u/eLGQOzs+etp8AZg2AcgsmdpbPEwsNUq/KMvyVhRlW0RsEsiqh6Bz0uEtKbJiDmQwyp
         psDQ==
X-Gm-Message-State: AB4q+uFmd60qUq9cN6s2d94266bHJloSDLRQeynS1HUFffhT/TAF6vdn
	LnzDd+VZMM1Xk4Y13XlP0g85K04GpdBfhhx0QmnxgzRM3W8AZgz9g/DDdaAadvnRHOkuHkWAmtz
	OYQTjDZepyHtCZDd6MBIyyVwhNuthU4pv3zWs6lGOY+hKeSom680faiVgoA==
X-Gm-Gg: AZFdTZfsa9Kjp9zH5sfHMnkSsVAt8Bz0KVuM09F9YdvCfCh9T2FO3vBz6ODsPJIf0vs
	HvB1/hQhnsUuKOuIU0c+YVou3WgOLrnk7LkWouwP2+y4MWaeUq/fZEe90qGY5CvIuIrpeL5pAhA
	F+abwZ6jtu0YC4CRtyFTLE6KMr25ThbOezwykJYIwSA1h1VMkcu/++gRE9RSMzyiIScf7itPmil
	T6vq0RFPT2AdKJhfltdum0ybU6wCbZED0p8lKVRRZr6Z7XxmEiZ5cY0lSL97/MMsH//mAmsIi8t
	EjC2IOb2Iar2VPqNSWPuLb1zeG2u0d0jX+ZxF0z6hrI9wXqFwawjS1E1CuD5L1SWreTzrSKrA9w
	dkBWAoC4yRnfMtSwwRmsxzXJS19Ija2twsW7d9LjnmawRHQJv2dO0g1cpNdamJMLDkFyYOmfZ8U
	4Jik03OZS3S8IU2iDrxNt+G7Zny+RzPUw=
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr2527383a91.21.1797169684768;
        Sun, 13 Dec 2026 05:48:04 -0800 (PST)
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr2527361a91.21.1797169684283;
        Sun, 13 Dec 2026 05:48:04 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm12169409a91.15.2026.12.13.05.48.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 05:48:03 -0800 (PST)
Message-ID: <43677024-a156-4aab-a069-0b058302f02f@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 21:47:58 +0800
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cpufreq: apple-soc: release args.np after of_iomap()
To: Junlin Li <junlin_0118@163.com>, Sven Peter <sven@kernel.org>,
        Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261212105501.82997-1-junlin_0118@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261212105501.82997-1-junlin_0118@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfXzgqbo7aokLBl
 0OOXm3d/o3h3+LjS9kJCBFKebWXqejikd949MulMXHeA8r/Ze+OW/e0ZlIw9mDp3IYj8LqbXKdu
 Ag2HrxfGisw+7vveWcWMYqZCRpl0t9M=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1ea215 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=exTuIojHiOOF71P7otcA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: EKcanhoO2YQ_-HxUp7WdkvUNT2kQUokt
X-Proofpoint-GUID: EKcanhoO2YQ_-HxUp7WdkvUNT2kQUokt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfX57wJuJNAsrFL
 i2RHpVwKGrlkT2c+zELP6PQ6yRA6HSv43vUUJLIzvyU5mjLE7g1s4eiFdPT1U8YlGH3P5MPhjrn
 tXluabKz9UFxloVZnnuJ10LMYOJvLUM7cRtCpLIlYgL2YbrT6wj0tsRjE5e0ESspebosf0abdo5
 4KeORBsqONT0DMWpk36qgtsJOCz3mMaoCbGGLSGdHnxeAWBfs3rwBnLtW/orwG0NJr8wx+KxKHF
 ssBR+QngpZHhwysmYGW04DMBqcV8jqXNGKRJAw5LAaDdpgr3jznqTdw8+cE0JifzGPbj5uPhJwt
 L4X4epOuDxtyVD+w0iHj0Xvd+RueLLmRcbi8NNDkfFBSNgQUxkLPeKovYpBei/8znqu/p6JQ2U/
 n2gxK0OF+s50PostKMDujaUkpe0Le8xNgkeoSajgDEFxCkny2sDV4SRo9dPqGi6ML8qrOP8cLc8
 k2oKVxIZK9ABf7+9TTA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1011 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130053

On 12/12/2026 6:55 PM, Junlin Li wrote:
> apple_soc_cpufreq_find_cluster() drops its reference to args.np via
> of_node_put() right after of_match_node(), then passes the same node
> pointer to of_iomap(args.np, 0).
> 
> Keep the reference until after of_iomap() returns, releasing it on both
> the !match error path and after mapping.
> 
> LLM assistance was used for code review.
> Runtime testing was not performed due to lack of the required hardware.
> 
> Fixes: 6286bbb40576 ("cpufreq: apple-soc: Add new driver to control Apple SoC CPU P-states")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>

Looks right to me.

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Just a note:
The node should come from the boot DT and stay in
the live tree, so the early put cannot free it and there is no
user-visible effect today.


> ---
>   drivers/cpufreq/apple-soc-cpufreq.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cpufreq/apple-soc-cpufreq.c b/drivers/cpufreq/apple-soc-cpufreq.c
> index 7c50ce74f..63332f8bf 100644
> --- a/drivers/cpufreq/apple-soc-cpufreq.c
> +++ b/drivers/cpufreq/apple-soc-cpufreq.c
> @@ -220,13 +220,15 @@ static int apple_soc_cpufreq_find_cluster(struct cpufreq_policy *policy,
>   		return ret;
>   
>   	match = of_match_node(apple_soc_cpufreq_of_match, args.np);
> -	of_node_put(args.np);
> -	if (!match)
> +	if (!match) {
> +		of_node_put(args.np);
>   		return -ENODEV;
> +	}
>   
>   	*info = match->data;
>   
>   	*reg_base = of_iomap(args.np, 0);
> +	of_node_put(args.np);
>   	if (!*reg_base)
>   		return -ENOMEM;
>   
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa


-- 
Thx and BRs,
Zhongqiu Han
