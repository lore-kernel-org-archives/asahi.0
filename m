Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.70.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073229;
	b=GDLnyV/hX16pG3GQiPmdCUf1leZRN5L51AQdU83SbQ7Ctk3N27XqsJ2FjTrd/sJ0u9nA
	 W+b61HgomtKbPLuSGVtKAEhnuxpKKhRfW6ZPjd8qkSuMhqnhrMgUUUyjexhMy+YGpHpiG
	 ysHpWtWHC1LciQj0m1KINbSDesoxrL6dRymoJlj2GrL0QjA/L1XpH4srmOd5uYaAWDvRR
	 x323EjQ3eRqP/OVvEWcyVfi4Y+UkNDnZ3dLlP0tl4xcKXEAVsHV0/AUl35D0PSj4CS/or
	 pds6LpkkqCkBOzlBVuVNK0UHYQu7LahMPlKEIE2p9fUOQSc4zW+s/8lTrBhVsHeyxtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073229;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-JNJ;
	bh=TPz/SyRTjAwRu69R2k5rZV0uKYqcypmk0RUPWHweQSA=;
	b=4Y2wdI3ImsJsVW7PqP76wW3C/ES8o3Jwrk3orGF6fEahE+uQRJ2vukOIOKTD1jZ2Ad/B
	 YlpCnUXdfoHfTnTkk/K2LKJLjc09wM5lYnhXjyfaDkAFWx4mA6YnIe6vSxbMlBzpjGl2u
	 ZeDFtEW8kAHJX8alNHITWBRauEjCm9QPKNUUZ03WLdROURracamr3ze54eNPP14N0DrLj
	 kQm61qT/ywPfRtv0q1b1zsyB60bXikQkEvZ5ToKZWMEiI1gnkH9XJf31lnU6jyCqpIEeJ
	 EhzsRwTMOoNqbnT8zvqvpCjdicWSdmb6jJXGUvFVVrJ/6oQHOYV+q5rFRjBYSV6ItwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aurorasilicon.org;
	spf=pass smtp.mailfrom=aurorasilicon.org;
	dkim=pass header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=CvoiL0U7;
	arc=none smtp.remote-ip=57.103.70.6
Received: from outbound.mr.icloud.com (mr-2006c-snip4-3.eps.apple.com [57.103.70.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABB5606A327
	for <asahi@lists.linux.dev>; Sat, 12 Dec 2026 11:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CABB5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=CvoiL0U7
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id 78B4E1800303;
	Sat, 12 Dec 2026 11:00:24 +0000 (UTC)
X-ICL-RepId: 01a269e9-42ac-7156-8923-d767f537e1f0
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073228; x=1828609228; bh=TPz/SyRTjAwRu69R2k5rZV0uKYqcypmk0RUPWHweQSA=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=CvoiL0U7Iy/t/LgCSrksZOjOSu/Hnz2j8PqGpEUZ/qFyijYRIAx83NhC1on4ZAxFEwVMBnotHs9E965A0mjxndPm+CIeLWhcRBcTM6yVN39t5yOB3svCnyF9Lu/EbN+QbPiheRK0NAPJ364254q1CS9UY8aXGKqjcnG0407/FHhpF58NNhA03WF/lJn0W0QwVjJ2+wehlnvbnfg26GrDwuzul6KZuT9ntfHs6OgEcMBfC0Sk7ERWBuHaP55dNEH8q1Q6LrDwwNINiO/lV+96AVlbiWf2XO/eMB7wHcVWaYNYxN+3gbGz0LJ1p+Eh7HUf0raj3zDsUZxV4peFogvxFQ==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id 8BCE818002A3;
	Sat, 12 Dec 2026 11:00:21 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:09 +1100
Subject: [PATCH 6/9] arm64: dts: apple: t8140-j700: Describe the
 framebuffer power domain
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
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-6-54315d7a72ec@aurorasilicon.org>
References: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
In-Reply-To: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neal Gompa <neal@gompa.dev>, asahi@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dj@aurorasilicon.org, 
 Ryan Murray <ryan@aurorasilicon.org>
X-Mailer: b4 0.16.0
X-Authority-Info-Out: v=2.4 cv=adH0Dhot c=1 sm=1 tr=0 ts=6b1d294a
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22 a=swJqQDZ2nBgzo9bayqaB:22
 a=CKCxWeCRAAAA:8 a=InFr0s4YJABs1_Or4v0A:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX+dICJZ96qLBe
 Nx1a5sdfhJau0kC2i/pte97StGiI03vB0WYuRvayz9G2CkH7cHxJ5jBNf/kg6LQ8qCtcPcdLuDx
 dJEZ9EIk3zq2fPwCeASZ5X8Esud4G19jG9aG7CW1enlw3pgQ6emu+2CrqDgOERkVqGvALaTmBhS
 9nBzTVIy3a+phBTg3Ddm2o65l/cZ1bL8UiMXLQrtJ7DdkigTgDouZFn0ipc1LPk6uVYEEB4K14U
 udbxb/b3wiwSYS/MwBxyRsXJjMgFdEoNWWJo/SPWI8m8oIJxOf5xW+TRjt+v5VHNcj+l9YqJoW2
 E0y1NpJzLDBAVKrxFfOrBxzwRVmPrKGLJL/SV9asYH+4TwbDekS896sEIZ0cmo=
X-Proofpoint-ORIG-GUID: 94wv3JEPfdMKHRqyjWTdu-022xp26prC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfXyOik6ds6G/0j
 EGxAxdOrDRubK1NvwBF3wPr0nv66t+E+lOEKfehpvR9nfThFfmnWGYZpVaJi2zpHXUY8oANRpWY
 b26Abq6JvLbGm+PsS8eaae06Xe+WTT8=
X-Proofpoint-GUID: 94wv3JEPfdMKHRqyjWTdu-022xp26prC
X-JNJ: AAAAAAABeKk9WcBub+KNmveh8/cBo0Yait17xM47YKuTmcTYaXvHaOoE8EOmtxfbmFG/Ly
 dbPgSAO21Tp6wgGo2WECUaWj15Hdb8Dg0eFpaeIM5ocpU2z8iMxM4H7m+pAtYODwMGN71Z
 9qmjvAJZ7qKM7t54tmi7/VD3YX3FwPSF8+jrHXDjV37cgqRgm1wDYjn5Bh+n/DcwHYXUPF
 l1spFgu4eSXZJivDHTRn8gcdZhDkyLRMC7JtNoB5hfIWijo2cKYKi8n+z5UnBg59E95l6N
 Mksan5VZiWY6C71gAsBWRNYKRoLBrKhDI3UPUKLzGVpiwgNBdptAk7o/NhBy7OWrMq/rLb
 vFpDItUfpvrfJXsaSP5e7ma8nvTTA+QSbS5Br6BAy6FgSXFNUh/jAwukgYFyNDRSYgHaxx
 drsV+zYnBLchLW0rBYHQFKy5MZwFcyFc5oo5J4lV4o0pOepypJSvo/4HyTQnfgLMiLCNAY
 AbSIhAKsaZJOYNt4paxCcofd+1CIFFHSWdL9TGfpI6bQc8LpJ8qbhMQpchRIPHPB47PlEX
 TvDYsXYXk4Uz2vHk6FHxn8mqJTaW/t4SakbKL9OVy0yjr6us707S+AO/fKZOgd+/qw22Hm
 5xui7Xj+SP4ldED92FMQjjr0HNUDJLoUhdWKzES0lvtBX6oMDR+muIHWYwvbRAfQ8uOgDO
 2CLNUh9FKeiWscPjB3WxLPuGbm7XSCFY5SPk4JOF/B4gzG4OKbccL8/p1mdW7mK+ImUMr1
 H6Cf5CRMfQb2mX14gLvWaEvQXkQIX59FYZuy8DUMX9hB+nrBb3R9o25d2hh4+RA2LyeZMi
 ZACFe2iABYp34uw+ERksxG4Q5T46dCrG6vE/b5crjbifp8L0UUw9gIKmq3id5yfr9i+Wyg
 ==

The boot display on J700 uses the internal display front end. Link
the loader-provided framebuffer to its DISP_FE domain as on T8142.
This records the dependency without changing the always-on policy
for the display or taking control of the display coprocessor.

Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8140-j700.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/apple/t8140-j700.dts b/arch/arm64/boot/dts/apple/t8140-j700.dts
index c83c31db9..07a272275 100644
--- a/arch/arm64/boot/dts/apple/t8140-j700.dts
+++ b/arch/arm64/boot/dts/apple/t8140-j700.dts
@@ -30,6 +30,7 @@ framebuffer@0 {
 			compatible = "apple,simple-framebuffer",
 				     "simple-framebuffer";
 			reg = <0 0 0 0>; /* To be filled by loader */
+			power-domains = <&ps_disp_fe>;
 			/* Format properties will be added by loader */
 
 			status = "disabled";

-- 
2.56.1

