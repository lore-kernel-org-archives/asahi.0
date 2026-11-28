Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.87.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903361;
	b=QRrknCyPWMBcUaRRWUSltMquSZJZYeYb0MLAdeLGE3kgrWVfqJ5PE8XbehVuSqzssl6f
	 aAMCi2ReQdO6/9SKkdRuVoWSJywy2yH6+gDecsqnIHLVqYyG6MoYwFu7bReE7w1qbNhBP
	 lvMBzd01WTqiXfN+GxHN1hcXTAfZ1JCsgEnLYQ/muhCcVOl7k1koygSCvZBnvKkwN2pPz
	 nswy30EVB8qK2teVD71UiTCzqmCnWS8AVnjLTi95XQ+nV8z7scKWhxb2CvoDWaWdhBkmC
	 eHfkWYZUEvgBSeId4ETwsV3pSKOn9chz0TDZ9s8orwK+F19WB/sHYS/whzZ6GEeNM1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903361;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:X-JNJ:
	 X-Apple-Category-Label;
	bh=Etc/iwOv+fMLeCFCdoy7XHALjGghrEnzFgNuv5uxP8M=;
	b=NMaMYcN5t7o9jZDzdG00x5bZ6SWf5nREOZZjaYUaWjC+upqdV1Dzf24HG9wEJF9mpAZF
	 kb4nNaBl6IPk1yLOZv+lQCs3B6NCT5lS8jqHe7EM6t9Dvv3pF8lPOKkPV7pMz6iK2z4xd
	 gxJXHezrnqT7dmAQxSIBt4NDH1hlS4Bete1n4VUSM3vvJIos1/Eq+sTtxkeiWbOjrxuYJ
	 cW/5CrTgxcFtdMz4iVHQbvaG9OQc9TC2esVEMsVla24Z7RG51XORzICi7NL00NLOiVmS3
	 CTcmBTNzh2/PkPHKRtiLecrB4mg2Lmjgr3mvOqYZ22yN9J78JudfBzUDfFkIXqOTorw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=k77S0PBW;
	arc=none smtp.remote-ip=57.103.87.112
Received: from outbound.qs.icloud.com (qs-2001k-snip4-10.eps.apple.com [57.103.87.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64210606A325
	for <asahi@lists.linux.dev>; Sat, 28 Nov 2026 22:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64210606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=k77S0PBW
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id A8F971800282;
	Sat, 28 Nov 2026 22:02:34 +0000 (UTC)
X-ICL-RepId: 01a2242e-76a9-7833-b507-7987473d3667
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903360; x=1827439360; bh=Etc/iwOv+fMLeCFCdoy7XHALjGghrEnzFgNuv5uxP8M=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=k77S0PBWFq7N9b9SUUgWFrctTB1cXhPuCfy/gqJ3p98EFtFmO6xbU7xAtmQ6uugrFYDh+BnvgCixxa6WQHC7sEdweEIf/oLMorJR7mY8/o4otKIErM8cdIJawKPlYNz+D3xlharjY5s14Wt5BDG1HSQnYYxPApyZBJrMSfr/FioUKon7LfOmvO24oNV3iGV4biELJa4o3ATjMke9KxrUZeR4hqRvMJB1Gf1mIm7djE0friLX38gstRcdGyHukMd8nQdXEKpgVNBxbIXJwpxMgJj17uadZZq7BDkcbk86WQkZdN8yRb4i8PDx77b0o1SECBfx12QiTQLkGAdmMNLlcA==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id 0B67B1800202;
	Sat, 28 Nov 2026 22:02:31 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:21 +0100
Subject: [PATCH v4 02/17] media: v4l2: Add P210 pixel format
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
Message-Id: <20261128-avd-v4-2-35ad7d52c842@icloud.com>
References: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
In-Reply-To: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sofus Forstreuter <sofus.c@icloud.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>
X-Mailer: b4 0.16.0
X-Authority-Info-Out: v=2.4 cv=fMisTpae c=1 sm=1 tr=0 ts=6b0b4f7d
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=D0kUTowvKtqSzddxsic5:22 a=QX4gbG5DAAAA:8
 a=v3ZZPjhaAAAA:8 a=SpoKuckLgBGHDaJ8CcoA:9 a=QEXdDO2ut3YA:10
 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfXxEPzHVvLf4yn
 WaAjOTiO3aFE/+dvBu/MSd50xrHuUE2sGBWvtvAgOBQBkFRrzVL3DiLR/JOJPdHt/82900OaNp6
 CUijyww5OeqwvowUFSirOq1h0boC5U4=
X-Proofpoint-GUID: SConI-p8seoM9LkHzHe210RWDhmpn9rV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX61VVSXabkyZ5
 nakLeSIvcD6KznrgR356xFV8mwbyQfd7F7//hg3W9+uYs3mSMlmiJRxTc6fI7YHbqM2pNKDxQL0
 O6DOSs6gRgQbeKSz0yYFQcMJW1YeGyFo5j/9DDWGfySNoP/5Xlh7p6fmMlIaF/FyD1w3V4x+fjb
 zqqDBm/Uxk/kfIDmYGq6aGObtKdlCjx288DV2h02jsshFyRRE7ftpKVk33U+ccEzwZfR1CPBsTU
 dmE1pu8V5Z8GaElNclu7XaHT4irKvkXyZ97P/8ybv4sr8mAcQag4hxX4W5R+6rUKrzY8x4c+9e7
 E+4Us6xEaM5KBJMGv9vwmDhDN7YGvdWU4laQ6l8b/AXvqPYqa/wRLQyetlFeBE=
X-Proofpoint-ORIG-GUID: SConI-p8seoM9LkHzHe210RWDhmpn9rV
X-JNJ: AAAAAAAB4SMN4bmgbkvXnbPatuxpbj9cEvdligrmQ1rmq3adkml5+F/OGAFQCgn3MVcpat
 QJb+x1UOpaiVniasWYLFeeZlC+BtYJtY84RTfKAg7uIvBPntfRbiVYHCu0xnc5QebmO09k
 44w7yWdv37tT1AlICg7nOKLLsKS5/fMlNNO5OaBWdVtlw0FciF58Y8+ThL9Opy/6r+dw5U
 c13JkthYxgG1fJUDbKdIj3qWoZq2bC/FCRpMUa+bNBUOB5WOM4hEDsWNazihbwLgK2nyIj
 atTICzZozQqKFkQYXSw4uhAgQVfSznCxY9TEjUfaw+OyAhpybvBG+VAeWHnCAxvcyeWIUy
 6SqKz7+O+ZE0mAAaQpgwXJ7tw++u8Zbtafaw0oRHCzipd3lkAQI1lTT/G3boYuDvAdpFSJ
 mrfAy77lXO0Xi2SFpeziUstQE6vtZQHwR7bJqgQmkbDHkEScUAtmskToNYp7a8cmm75hMc
 ossT7wb2BG3q4sSKbKckiIf1bszUrtrS6dUlv1G8FabDhUDgJT3+MkfXNEzI/otja/gxnx
 V5rioPLC0UXImAp7308x0BQfJAeFfM5TOHpW+x+L6/uLPSyWcfrzzQV4+yXmfYlpcjVRAE
 wd6sFnTmgoWI58j3JI80PBezBNHOp2m+lMT4MlCjKFwp7mKQ3NwDTBrST/JkQhi5Uaxcuq
 7MsXr8TvNDhkPOueyFB/I/7wkK3dd/4lgRZpYips7qAjlJXrPMwrwWCHcnAviiFt1/9ojB
 aRmUkqUJwb1mgsr9IbNCQYTwG8oDKIGXdEqCRiqXiBUtL2QJY5wEImWUgqm2k35imyTzrA
 ZYMIUCxfwv/xxScSG29C+slDPviDjLv2J2Wp01Qu6Qg1yrZgNgSU8mAx+b4p52laAxy6mp
 moAWANBucRrSQ+lUrUQtV6aOb/fIaPuSxMuw==
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws

P210 is a YUV format with 10-bits per component with interleaved UV.

Reviewed-by: Neal Gompa <neal@gompa.dev>
Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>
---
 .../userspace-api/media/v4l/pixfmt-yuv-planar.rst          | 14 ++++++++++++--
 drivers/media/v4l2-core/v4l2-common.c                      |  1 +
 drivers/media/v4l2-core/v4l2-ioctl.c                       |  1 +
 include/uapi/linux/videodev2.h                             |  1 +
 4 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/Documentation/userspace-api/media/v4l/pixfmt-yuv-planar.rst b/Documentation/userspace-api/media/v4l/pixfmt-yuv-planar.rst
index 0631919bd667..f2d2e79698fa 100644
--- a/Documentation/userspace-api/media/v4l/pixfmt-yuv-planar.rst
+++ b/Documentation/userspace-api/media/v4l/pixfmt-yuv-planar.rst
@@ -138,6 +138,13 @@ All components are stored with the same number of bits per component.
       - Cb, Cr
       - No
       - Linear
+    * - V4L2_PIX_FMT_P210
+      - 'P210'
+      - 10
+      - 4:2:2
+      - Cb, Cr
+      - Yes
+      - Linear
     * - V4L2_PIX_FMT_NV15
       - 'NV15'
       - 10
@@ -834,12 +841,15 @@ number of lines as the luma plane.
 
 .. _V4L2_PIX_FMT_P010:
 .. _V4L2-PIX-FMT-P010-4L4:
+.. _V4L2-PIX-FMT-P210:
 
-P010 and tiled P010
--------------------
+P010, tiled P010 and P210
+-------------------------
 
 P010 is like NV12 with 10 bits per component, expanded to 16 bits.
 Data in the 10 high bits, zeros in the 6 low bits, arranged in little endian order.
+P210 is the same as P010 but the chroma plane is only subsampled by 2 in the
+horizontal direction.
 
 .. flat-table:: Sample 4x4 P010 Image
     :header-rows:  0
diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-core/v4l2-common.c
index 11ab684024c5..43ef12d073a3 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -325,6 +325,7 @@ const struct v4l2_format_info *v4l2_format_info(u32 format)
 		{ .format = V4L2_PIX_FMT_NV42,    .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 2, .bpp = { 1, 2, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
 		{ .format = V4L2_PIX_FMT_P010,    .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 2, .bpp = { 2, 4, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 2, .vdiv = 2 },
 		{ .format = V4L2_PIX_FMT_P012,    .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 2, .bpp = { 2, 4, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 2, .vdiv = 2 },
+		{ .format = V4L2_PIX_FMT_P210,    .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 2, .bpp = { 2, 4, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 2, .vdiv = 1 },
 
 		{ .format = V4L2_PIX_FMT_YUV410,  .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 3, .bpp = { 1, 1, 1, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 4, .vdiv = 4 },
 		{ .format = V4L2_PIX_FMT_YVU410,  .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 3, .bpp = { 1, 1, 1, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 4, .vdiv = 4 },
diff --git a/drivers/media/v4l2-core/v4l2-ioctl.c b/drivers/media/v4l2-core/v4l2-ioctl.c
index b7d248ab7db2..f2655c5ea54c 100644
--- a/drivers/media/v4l2-core/v4l2-ioctl.c
+++ b/drivers/media/v4l2-core/v4l2-ioctl.c
@@ -1369,6 +1369,7 @@ static void v4l_fill_fmtdesc(struct v4l2_fmtdesc *fmt)
 	case V4L2_PIX_FMT_NV42:		descr = "Y/VU 4:4:4"; break;
 	case V4L2_PIX_FMT_P010:		descr = "10-bit Y/UV 4:2:0"; break;
 	case V4L2_PIX_FMT_P012:		descr = "12-bit Y/UV 4:2:0"; break;
+	case V4L2_PIX_FMT_P210:		descr = "10-bit Y/UV 4:2:2"; break;
 	case V4L2_PIX_FMT_NV12_4L4:	descr = "Y/UV 4:2:0 (4x4 Linear)"; break;
 	case V4L2_PIX_FMT_NV12_16L16:	descr = "Y/UV 4:2:0 (16x16 Linear)"; break;
 	case V4L2_PIX_FMT_NV12_32L32:   descr = "Y/UV 4:2:0 (32x32 Linear)"; break;
diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index 5373dba640fa..5472e433ed06 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -659,6 +659,7 @@ struct v4l2_pix_format {
 #define V4L2_PIX_FMT_NV42    v4l2_fourcc('N', 'V', '4', '2') /* 24  Y/CrCb 4:4:4  */
 #define V4L2_PIX_FMT_P010    v4l2_fourcc('P', '0', '1', '0') /* 24  Y/CbCr 4:2:0 10-bit per component */
 #define V4L2_PIX_FMT_P012    v4l2_fourcc('P', '0', '1', '2') /* 24  Y/CbCr 4:2:0 12-bit per component */
+#define V4L2_PIX_FMT_P210    v4l2_fourcc('P', '2', '1', '0') /* 32  Y/CbCr 4:2:2 10-bit per component */
 
 /* two non contiguous planes - one Y, one Cr + Cb interleaved  */
 #define V4L2_PIX_FMT_NV12M   v4l2_fourcc('N', 'M', '1', '2') /* 12  Y/CbCr 4:2:0  */

-- 
2.56.0

