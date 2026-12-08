Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746269;
	b=xdwdzV7IjzXUU2ViXqTzatlRbVyC5RgIxb6f/GRIAgvwi7WeuaBVKWD8EsQPBke9x4cq
	 rGE8seHJwFE51cxAMBWMnSJwVSJrovuTdkUEBdOrGAiovJPE1mFh7iBcpDeBracF9eYWt
	 6PeSJ3LIAbp5l9yw2bk6c6A/wNDcpD/P+mIRsZZmaNXRjbWrbhKgBapyeRYz7UzU0JL1z
	 muf9E0j27bQIy4Vf9nRnwqlt0NicD+tbru8tfoJZrdDkYfe4jdXcjv9ip5NKU49en1URj
	 ppAyn8RN4FtWUsEcwHDldQ23p6eUHz7zXEoM50w0wjrG4CQ0VVYYPmgZN8VYPqMb+AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aA42qLR8wN8wwgHhMV/0UgN9EOBEPIqeXxCNEtXHIUI=;
	b=geCunIp9K5mvVirGquymHFTMrdD070ZM48S+lc9hIuwI5Z5vWeZi5Rgke10PQMKf5bew
	 +a/hRS4QZxqE7RYsswlxXJsqjLYkuzxpA9XOhRVsuN5CDgUKmL12uLyes9FqB11Kg1QSP
	 ibRU+CT0Fh/6qX4J6kj36Fp5nXHv2aqgErQpGcjJhLoVcCoXHEkuYWg1EBiElovjQS/uS
	 bomRKv0QeO7mAu11ee7nk7udul7qmmlW2/K+JEACDEU/7X56RkFfSpIiAwd4WyvYHSyrH
	 xHLB0WfSDiiAXV4csjjfTtC/JXmnvDNXrSgMm3krzR+bkLNomV/pJVyLQWCH4c3QUEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSovDg2E;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD24606A31D
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 16:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSovDg2E
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389abda70cbso1416608eec.0
        for <asahi@lists.linux.dev>; Tue, 08 Dec 2026 08:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746268; x=1797351068; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aA42qLR8wN8wwgHhMV/0UgN9EOBEPIqeXxCNEtXHIUI=;
        b=NSovDg2EqG+0DeYBTtoaM1xT6jnPsxMHObucSkZfUWU33bBT4qpIaB6QXVBuCq0M7W
         R0DR123bfP+nvJnOcNZxQdp+D4f55rt9Y0hdUER0NmCXLdbTEcE8f66771hwfmv8aHhL
         5z0hNpby4Rwq0IYISQkMzxxiCIWPg1CElnXD72zAavnwCmCD27dUmsi2JjeunMCKU5ja
         Rk0BwtJP4W+Bjq0x97y1jJdfltd69vXJ4awEw55wWnc+Bq3Ixzlh52Uxopky/yGmRdnK
         xY0yyIM7GE8puTu+XK9aiQZ/rqXmDVA9Q7d22fXOvBMKqQiG2pXuR6CsnbDY2SrLKwPS
         xh1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746268; x=1797351068;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aA42qLR8wN8wwgHhMV/0UgN9EOBEPIqeXxCNEtXHIUI=;
        b=meHvr9+RrxAN6tu8O70yQ6D+qTqClf5tSnoBvUOux8c7ZgrvfWTfJuMv+KDTYPiRRb
         nY1tk/f3VCy9VqQuq51FcUHKX3xGCgBPwajwZKL+Bt8XRHnfNGlhOxaznlaV5Y00BnA8
         pcmhOR3uBcw1iyEW7w/FYbhQVcli1EogUyd0q1ljVLX9tHYsjih6A9PYom2JI7MI7Q9Q
         B3MwaolFV3RCywfCKuWQPZemAUaTFmQ4u9OsNimHrWpSfL7/MYYFKL5AbcrgCDxk5G1j
         SIaJV++fCBgl4UeRcTZv/TACzcdjkoYilMZq9cBu69FAabrGycc7Z1aa94JmeRcdmGGW
         Mnhg==
X-Forwarded-Encrypted: i=1; AL+hErELw30gnTFsdFw92dq+fbes/6cKHN5Q+owJZVte6Z0MynrMTMz/yLZYMBdxTpkeoUpN5awKTg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHP+8p37A4IogGsJJWJAR/UMiyRZUgnqBn9X/5XwwzInlAPcGhs
	KzZij8s0FsbCKrFLvLrAv6vuCMgKxtwGyjZhAHiJwAPxSakiD/LNtr0=
X-Gm-Gg: AZFdTZddO7vY+edgrB/hBaXUIOD22fZ20HEVFvkjSvq40aDAofQ8ZkVMiSZ18M3KzAg
	XGyHo8SfFc/iSvR/WDHULr6oD2Sq/A6qGasRXPjzU61b59oSxPES4D9AjqU1DS8jOgemKYqws12
	4K9FG1Iur8vymiawNkrblDtx028vZoAjsf5WrIHtlWMfLwCW0I7ETcDaE1JFcs3QAZYAldhejsC
	AFROd/TuIuQP3snYIapg3hTHTa8vi0WN2e+Prw3IZ1F52Qa/4VuvwWzoX3ClUiYBiDgK7fNgh+B
	FpIlNLW0G+4nvCbI51N0fFwNXl0IIWQwctLz3IFQur9qboQzQGeeBelPQ2ikveTqdnpdDp/pVk1
	ZGF7N53Nh73d7dB0w+gQP+uaAA9/p1i/7S4jef+8wbvuuFien8ROiqK4ABEyq6jPSAjo0YD9aOW
	Z5L0pTbDlrotFDWf3iDTh4+i1KtpGfc9Zp3JnWNk96JUGHKyx4bOVJ2isfuaRfOECqxqWzIoUYt
	qz0LfancbhBxaj/8u5JKi4vaAFcndIrgEhV2BopWyBUKHuUFi98cEuDcnnKhnTwKfaNWKz/auh6
	VLRA7KbcWMvKwyMidXynuIrjntSaA08N2k0uxzeeos2YgFQvg6LIeqtyqKvgOnSMp0eIpAI/W4J
	hsWQd08iznzTJGzdX8ZMFRCxUEPj0qowM1TAc5KEe
X-Received: by 2002:a05:7300:c397:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-38752155d89mr13816740eec.13.1796746267615;
        Tue, 08 Dec 2026 08:11:07 -0800 (PST)
Received: from localhost.localdomain ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm56757916eec.4.2026.12.08.08.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:11:07 -0800 (PST)
From: =?UTF-8?q?Nicol=C3=A1s=20Antinori?= <nico.antinori.7@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: =?UTF-8?q?Nicol=C3=A1s=20Antinori?= <nico.antinori.7@gmail.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	k@chaosmail.tech,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [RFC PATCH 2/2] rust: platform: add platform_data method to `Device`
Date: Tue,  8 Dec 2026 13:09:24 -0300
Message-ID: <40600681dfa2504a74a364b75b52b5bb873e8830.1796745115.git.nico.antinori.7@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796745115.git.nico.antinori.7@gmail.com>
References: <cover.1796745115.git.nico.antinori.7@gmail.com>
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new `platform_data::<T>` method to `Device` struct to access the
device-specific data.

With this method users would avoid using raw bindings directly making
the access more idiomatic.

Signed-off-by: Nicolás Antinori <nico.antinori.7@gmail.com>
---
 rust/kernel/platform.rs | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/rust/kernel/platform.rs b/rust/kernel/platform.rs
index ffda0a207f50..d0be9bed7cc0 100644
--- a/rust/kernel/platform.rs
+++ b/rust/kernel/platform.rs
@@ -310,6 +310,23 @@ pub fn resource_by_name(&self, name: &CStr) -> Option<&Resource> {
         // returned by `platform_get_resource`.
         Some(unsafe { Resource::from_raw(resource) })
     }
+
+    /// Returns data associated with this platform device.
+    ///
+    /// # Safety
+    ///
+    /// - Callers must ensure that the underlying device data is either null or points to a
+    ///   properly initialized `T`.
+    /// - `T` must correspond to the data the device was created with
+    ///   (for the Rust path, the `D` passed to [`PlatformDeviceInfo::set_data`]).
+    pub unsafe fn platform_data<T>(&self) -> Option<&T> {
+        // SAFETY: `self.as_raw()` returns a valid pointer to a `struct platform_device`.
+        let platform_data = unsafe { (*self.as_raw()).dev.platform_data };
+
+        // SAFETY: Caller ensures that the underlying device data is either null or points to a
+        // properly initialized `T`.
+        unsafe { platform_data.cast::<T>().as_ref() }
+    }
 }

 #[cfg(CONFIG_HAS_IOMEM)]
--
2.47.3

