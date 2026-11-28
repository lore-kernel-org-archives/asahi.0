Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.87.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903363;
	b=LkTPxodsoVucuG4j4riqW8GeGZiZbuisxAzf66kMoexbQlsYJIJQIpOGLxPHXD9yjLjE
	 2SF93WLobzgvCOB0CIETwfFeqfxZGvLSu67OXWfP7Fny81hfQzHkwVe40/mqN6Rnyegzy
	 QyCBlxDTrrBIX5wOxIr9KdfJSrWCLFlJNU+P2JgZPcDohQyWjh2Pxm7zkzMwENZeMR06Q
	 g0ybxxAYICDNT1TZjDZl5mccSf0Pgn+AJj76Z3BQq02+c9Jcv9+839mAfk3ZnSwW2mKwk
	 50YKg8YTJaPnmtMrJR0lJbYCe0SujZyjVrzGFu/AFfrgowjU/DqAjrZwvSGzOosRo5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903363;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-JNJ:
	 X-Apple-Category-Label;
	bh=YfSWsiikFMiYQ3OA+O0K/y5dSSQA2XTuxUvoM62ZsVE=;
	b=kLOG6RKQM9Ttlc7+dQZb1xfhFgMrE8sLlPPaN29UcbCaifMwM1y1mOkt//gIEzYAbJyI
	 Or7z7NmvWv4AKYncY+6Zr26ecxXe0V13vR3BZPuWVCUqB1vvfu1APh0HYvQI7aeQurH0F
	 x5rQd5BecQj3XT6yj26TwCo6rQAva1r0ayIvn0abxyt0dyYKWTAjXVWwBigD+jXpvupCL
	 QqywvW7Ofo+ABH/57qwL/Ec3OvXbllMup7IQ4w9xd5lXHrgSR+sFUgl+EzBnBOEVBE9Aw
	 VecAdqSd+0b8jSSKb9iPArEVoavz/3edGWQI3yXWCFt1Py/o6wfh2Y5SWwqsTkEAKiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=ty7nB+FP;
	arc=none smtp.remote-ip=57.103.87.33
Received: from outbound.qs.icloud.com (qs-2001c-snip4-11.eps.apple.com [57.103.87.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A21606A68E
	for <asahi@lists.linux.dev>; Sat, 28 Nov 2026 22:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A21606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=ty7nB+FP
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id 7B94F180029C;
	Sat, 28 Nov 2026 22:02:36 +0000 (UTC)
X-ICL-RepId: 01a2242e-7d8e-7ee1-8e3e-b600fbde1817
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903362; x=1827439362; bh=YfSWsiikFMiYQ3OA+O0K/y5dSSQA2XTuxUvoM62ZsVE=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=ty7nB+FPvGaT2yt3Ia7iozKuUWqgBIN3HPua8PM9xCT0gXShLkibL9J4FbOXtmx+IImzwZaqmiNgwu9jzmRO3jbcZ36k2BYu0qOizDY74jGnSEaX2TLVEhR372mhDPTtQfCEiZIDSKDjuj9rjFoOeskzMG0btjjbj+RfP3ikb1cPpeaxaArkhDRqplSGoVWni1x1iAbcl+4ZeZS2fzU+xjVYk5IwRtGIHvFSmgkT1I4YGiUAXT0qzW1XvsHkuK61JA1MnlB+n4lntecHgzQq7wL+a9KhIZI/dIuSpnBccZYi1nQJD74ZoAJ5i/LTRXAF1tOqitof2svIYPVvn1lZeQ==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id D25071800287;
	Sat, 28 Nov 2026 22:02:33 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:22 +0100
Subject: [PATCH v4 03/17] media: v4l2: Add Apple interchange pixel formats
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
Message-Id: <20261128-avd-v4-3-35ad7d52c842@icloud.com>
References: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
In-Reply-To: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sofus Forstreuter <sofus.c@icloud.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfXyAMK7S6SuLYx
 RnRh3LHGZuIhI0lv2vm9e+SsZZZbMPjWW2Dn9EZBehxdb1wYz8ZpGj7M9NocHez3WRwwcsGF4Js
 65MBfwTR7iUBbbaO2EkHdv0IYJaiRx7jdsUfIwycWOU4Jg7XYRhWpJtUmcHSQuxviKmxfxF6m4J
 QfKiQP2k9Kvp7PnKs5NBST87zxVqJPJdHYWsjYcWN3wNHaiRMqliuNJ13lQQMi8PgXe4DuUgyUz
 MzAZK/LIEiibqfX1ycX7A+TFmpvxWVLLDbntqlomovixWbe12j8Sk8h0GKKMGkL0XefJQLSSiyo
 4rliCLkG1SIl1hxuZ4zEClhi0v0u3A6WAGkLwm0iZwWnQEX/4gXmGWS+CFsznk=
X-Authority-Info-Out: v=2.4 cv=cdFHPXDM c=1 sm=1 tr=0 ts=6b0b4f7f
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=x1C4zziCqCbxjpHT2gcQ:22 a=v3ZZPjhaAAAA:8
 a=sP95FScnSs7eF5LNQV4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: OvKRIFb64D874cbS1HT99o-ddU18P5ui
X-Proofpoint-GUID: OvKRIFb64D874cbS1HT99o-ddU18P5ui
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX04PakIDm61qW
 yETw5N/mYihZBJV0gTnhuF/hF8qVRixQnhvf+0hj5r/vnZgyJDJr1AxfTT5PwltU/yprqkW2MZE
 tD6fYaMK8rueYo1cKKeEQmOt4hna8Ok=
X-JNJ: AAAAAAABaMIDciDDLm87cPGylTO4oVqU5s1ONiQEHzaR6+Czp+dZGgD3V+2TeNAXITw5la
 IOTs3mwtFUjybSYjng4yw2JpZDFYqA2ZH2LzLABJwPVZnL4SsVVgLCnjtznhglyEesL/Cc
 6FC4Z8V1nho9kO3Fl1yDnYUaDiAbwqghLFG3N8lJaw/knnC43YrqXjxVGKEgnKghnNgqDv
 2x8tNFvZmDfNkXNbe+3Lm2XOgwul0YVYGtVeEWH7neLysJoBpUxivS1OQxq3Hgb7GHc/h/
 XoNY+DIliehXuWjyb8ehzRWcEqj6ztUo0ADXIpdZUnX6F6VPt+FPfOOkxTuXgzSnbQTWKF
 XYOpqd9T28MneBV3Ybe0WUAkntPIyOXCdRmo+TsObQccaMYGf1OAVsaie+dNyBd2FlWgAg
 g9AMY44mWCrunHHGqmpSLWuCVXd4pEQ+J9wTxBWVXm2gSrlU4hcXFAoX/YThm1bJbJMqEw
 JeJ0g+qDaXwR+IjQFkQcqFTb4wQvHiaaOlPNQvNFlai3Z9V+7Uj/aTkXY1jB9aoG2AUrh5
 lqoGqkTEKBHgHjVDu5WPmRIIEZ+ocSPI6ELFTLAicVIscOOe8xHfo9ULcZdP5xT1Foxg4A
 3IV//VoR/YIttbf7Ng0NJyrZXT7QhmevJdiw2jn21qC1h1d9jCYRLBdSSAJHWQpMsSi9FE
 RiUZg+AQynRwsX8/3x+KKJ92dZ9muSV3lESPIM07y8H0lrwdDUt0ShqhSxdE1/mjUbjnJL
 0lcFZMyBNU2Dhm67Z1F7Dsg5teVG+i4OwH7Oc7fRIfZ8FOnDo4BOmDgOm99BP7GWi30uNe
 r0yU9wpR23IEVTafc160/jnwor8iMh0Xzy8Ku/Z/xuwlNBrzSaG5eJZb18oCymRatjRhah
 zeICGi
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws

Apple Interchange is a compressed and tiled format modifier.

Its intended use is for sharing buffers between hardware blocks (GPU,
display controller, video codecs) on Apple platforms.

Add it to the v4l2_format_info table to help with calculating sizes.

Reviewed-by: Neal Gompa <neal@gompa.dev>
Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>
---
 .../userspace-api/media/v4l/pixfmt-reserved.rst    | 30 ++++++++++++++++++++++
 drivers/media/v4l2-core/v4l2-common.c              |  7 +++++
 drivers/media/v4l2-core/v4l2-ioctl.c               |  6 +++++
 include/uapi/linux/videodev2.h                     |  8 ++++++
 4 files changed, 51 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/pixfmt-reserved.rst b/Documentation/userspace-api/media/v4l/pixfmt-reserved.rst
index 1cf6c59f4bc4..54995ea35a0e 100644
--- a/Documentation/userspace-api/media/v4l/pixfmt-reserved.rst
+++ b/Documentation/userspace-api/media/v4l/pixfmt-reserved.rst
@@ -283,6 +283,36 @@ please make a proposal on the linux-media mailing list.
       - Compressed format used by Nuvoton NPCM video driver. This format is
         defined in Remote Framebuffer Protocol (RFC 6143, chapter 7.7.4 Hextile
         Encoding).
+    * .. _V4L2-PIX-FMT-APPLE-AX12:
+
+      - ``V4L2_PIX_FMT_APPLE_AX12``
+      - 'AX12'
+      - Apple Interchange NV12
+    * .. _V4L2-PIX-FMT-APPLE-AX16:
+
+      - ``V4L2_PIX_FMT_APPLE_AX16``
+      - 'AX16'
+      - Apple Interchange NV16
+    * .. _V4L2-PIX-FMT-APPLE-AX24:
+
+      - ``V4L2_PIX_FMT_APPLE_AX24``
+      - 'AX24'
+      - Apple Interchange NV24
+    * .. _V4L2-PIX-FMT-APPLE-AX03:
+
+      - ``V4L2_PIX_FMT_APPLE_AX03``
+      - 'AX03'
+      - Apple Interchange P030
+    * .. _V4L2-PIX-FMT-APPLE-AX23:
+
+      - ``V4L2_PIX_FMT_APPLE_AX23``
+      - 'AX23'
+      - Apple Interchange P230
+    * .. _V4L2-PIX-FMT-APPLE-AX43:
+
+      - ``V4L2_PIX_FMT_APPLE_AX43``
+      - 'AX43'
+      - Apple Interchange P430
 .. raw:: latex
 
     \normalsize
diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-core/v4l2-common.c
index 43ef12d073a3..e57819a7fb40 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -336,6 +336,13 @@ const struct v4l2_format_info *v4l2_format_info(u32 format)
 		{ .format = V4L2_PIX_FMT_GREY,    .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 1, .bpp = { 1, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
 		{ .format = V4L2_PIX_FMT_Y12,     .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 1, .bpp = { 2, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
 
+		{ .format = V4L2_PIX_FMT_APPLE_AX12, .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 2, .bpp = { 1, 2, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 2, .vdiv = 2 },
+		{ .format = V4L2_PIX_FMT_APPLE_AX16, .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 2, .bpp = { 1, 2, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 2, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_APPLE_AX24, .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 2, .bpp = { 1, 2, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_APPLE_AX03, .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 2, .bpp = { 4, 8, 0, 0 }, .bpp_div = { 3, 3, 1, 1 }, .hdiv = 2, .vdiv = 2 },
+		{ .format = V4L2_PIX_FMT_APPLE_AX23, .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 2, .bpp = { 4, 8, 0, 0 }, .bpp_div = { 3, 3, 1, 1 }, .hdiv = 2, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_APPLE_AX43, .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 2, .bpp = { 4, 8, 0, 0 }, .bpp_div = { 3, 3, 1, 1 }, .hdiv = 1, .vdiv = 1 },
+
 		/* Tiled YUV formats */
 		{ .format = V4L2_PIX_FMT_NV12_4L4, .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 2, .bpp = { 1, 2, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 2, .vdiv = 2 },
 		{ .format = V4L2_PIX_FMT_NV15_4L4, .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 2, .bpp = { 5, 10, 0, 0 }, .bpp_div = { 4, 4, 1, 1 }, .hdiv = 2, .vdiv = 2,
diff --git a/drivers/media/v4l2-core/v4l2-ioctl.c b/drivers/media/v4l2-core/v4l2-ioctl.c
index f2655c5ea54c..bbf81a89e2c5 100644
--- a/drivers/media/v4l2-core/v4l2-ioctl.c
+++ b/drivers/media/v4l2-core/v4l2-ioctl.c
@@ -1561,6 +1561,12 @@ static void v4l_fill_fmtdesc(struct v4l2_fmtdesc *fmt)
 		case V4L2_PIX_FMT_PISP_COMP2_GBRG: descr = "PiSP 8b GBGB/RGRG mode2 compr"; break;
 		case V4L2_PIX_FMT_PISP_COMP2_BGGR: descr = "PiSP 8b BGBG/GRGR mode2 compr"; break;
 		case V4L2_PIX_FMT_PISP_COMP2_MONO: descr = "PiSP 8b monochrome mode2 compr"; break;
+		case V4L2_PIX_FMT_APPLE_AX12:	descr = "Apple Interchange NV12"; break;
+		case V4L2_PIX_FMT_APPLE_AX16:	descr = "Apple Interchange NV16"; break;
+		case V4L2_PIX_FMT_APPLE_AX24:	descr = "Apple Interchange NV24"; break;
+		case V4L2_PIX_FMT_APPLE_AX03:	descr = "Apple Interchange P030"; break;
+		case V4L2_PIX_FMT_APPLE_AX23:	descr = "Apple Interchange P230"; break;
+		case V4L2_PIX_FMT_APPLE_AX43:	descr = "Apple Interchange P430"; break;
 		default:
 			if (fmt->description[0])
 				return;
diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index 5472e433ed06..f218f4fb26a4 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -842,6 +842,14 @@ struct v4l2_pix_format {
 #define V4L2_PIX_FMT_PISP_COMP2_BGGR	v4l2_fourcc('P', 'C', '2', 'B') /* PiSP 8-bit mode 2 compressed BGGR bayer */
 #define V4L2_PIX_FMT_PISP_COMP2_MONO	v4l2_fourcc('P', 'C', '2', 'M') /* PiSP 8-bit mode 2 compressed monochrome */
 
+/* Apple Interchange, compressed and tiled formats */
+#define V4L2_PIX_FMT_APPLE_AX12	v4l2_fourcc('A', 'X', '1', '2') /* Apple Interchange NV12 */
+#define V4L2_PIX_FMT_APPLE_AX16	v4l2_fourcc('A', 'X', '1', '6') /* Apple Interchange NV16 */
+#define V4L2_PIX_FMT_APPLE_AX24	v4l2_fourcc('A', 'X', '2', '4') /* Apple Interchange NV24 */
+#define V4L2_PIX_FMT_APPLE_AX03	v4l2_fourcc('A', 'X', '0', '3') /* Apple Interchange P030 */
+#define V4L2_PIX_FMT_APPLE_AX23	v4l2_fourcc('A', 'X', '2', '3') /* Apple Interchange P230 */
+#define V4L2_PIX_FMT_APPLE_AX43	v4l2_fourcc('A', 'X', '4', '3') /* Apple Interchange P430 */
+
 /* Renesas RZ/V2H CRU packed formats. 64-bit units with contiguous pixels */
 #define V4L2_PIX_FMT_RAW_CRU10	v4l2_fourcc('C', 'R', '1', '0')
 #define V4L2_PIX_FMT_RAW_CRU12	v4l2_fourcc('C', 'R', '1', '2')

-- 
2.56.0

