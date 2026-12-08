Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746260;
	b=JHusfetTypz5rIYtQCtXZyaXUFjuOa/uJimh7x5jR2sZRqs6IGyaZKUM7r8w9/icN9OL
	 w6JAJjB8yOt+6nUtjd/J4mnSuf5yDK15SQ5MwriVDPeOlBg0QP/8jBgXnVgVJoESJLdr2
	 VH3F77PGvO2JeG/1s/8+Qe96dyTkWbv0dYRuwIOt2QV94zlNGXz2xbo0LLt4i2nDvhVck
	 UlFkhNpManzXAYNQ3gW67CRAQ4VvUMA5I+lshTFIKME+SswU+4kp6VOoahs8iA9GUIcIb
	 ec1SULs0e4R65B2HywNZR1rCFnbrzsxPlJwWh2y1P9KxMzLtXBitl0Ie+kcp6SUzu/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Inox2cICgl0cX2Uv8iRAJJz1e7vNLHeUZGYMOIEVkbY=;
	b=fKnjLfTU+COwUBi8ccYqmi2EHYu8eU91DzgKp5HxfJ0ID5cWLtRHkQW5h261bgd9CNWT
	 sh3+cDtQU2unGlsgNOlTdBtXdQdg7pXp9MoUF+Epy92zZZp5zEfLjkz3sectQBfOzdJ0L
	 +GrlLhx08GUI7aCyKrMPwy/Ptrc3lFKv2u3Q5jhj5sUlGgkZqE+ZBha202ZL/LE87sV3a
	 Qr8OLvTFCz2YwiPLP6dM0rTViu/SCX0e92N9YCVM3SD12VpYYKMOY4kwOO2LKyWPBntTH
	 1Y6OQdneVLUiAQ9gmwuvkcoF+8+pTnW54EgbslWSLHY0fN2Q5LeEKmtrkfCRe1zrc+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+wldqb3;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998E1606A333
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 16:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998E1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+wldqb3
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385c497bf94so5212136eec.1
        for <asahi@lists.linux.dev>; Tue, 08 Dec 2026 08:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746259; x=1797351059; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Inox2cICgl0cX2Uv8iRAJJz1e7vNLHeUZGYMOIEVkbY=;
        b=y+wldqb38AWq2MVHgvVCQ6+clKeZor6YRO+UNT6Gp/5fdelexZuaSHfyGnDl22K78/
         DNI1f5V9d84wYd9s8luqhIwejqGSDrAuC8MKTX7Q3RVl56psNP8MN3xAb1SyHwhUxiuT
         +Fs4YPBObSWPUsJKF1jgfsydQE2meil6EeigOHSJmCAGSS3G2UfnBjQQeYhCk9x1WpN9
         TemtfbreqFmsVGSmPLIeyDvWJQ0CMCAowDMGkgVW4dAtkF/95uXGxcHMFgjhekBLDXGW
         oJdb2OxjuoSDf1G3FwykIi9qthsIWR1tmJPXtWdxNn7XFz6EsCo1FfiTuDT4TRKpjTg4
         R53w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746259; x=1797351059;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Inox2cICgl0cX2Uv8iRAJJz1e7vNLHeUZGYMOIEVkbY=;
        b=wjIfu5JwhUPtgbaCHqeS4/Lrp5FxMsfr/2q1pH4vnt7NeJ9xobUKKTdf77HFwVRFoA
         r0vE+agFhL81lnmZI1XwV0fRYlHlhT2Pw3bKVJdtNOZ1Q3djccLQ2W5sxnmd8+0t6j7G
         GGKaX/CLwPi9ROQjDaYfRqyxAM9KFWnQE2AoklLvdz+taA7wjQ41amgscjZ6DsCsDGzl
         WIFESdh6HmWgLtADWmWv847mgSyT71cnlB0274glf+ek/DAMZf/22uV2N36sCU0AzWno
         tiWd4HiQEiwQoy8VBfWbW1/ninKCxxRmfYdjPXU2JwcUWtVrjzV/+cKIHExkIdrCortt
         MxoA==
X-Forwarded-Encrypted: i=1; AL+hErEeUr2GQuMkYIKvS8xBQRUYlaIRY1M/7QfqWdxuf3d2Jw97aT2EWPI+zphwKi5Lv4SezMpCXQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9bPYqTN03+M9AMGS5I/L4VrsVyeUfQ/+qVMAhZTsVzD0h6goiM
	rmOsA919qUdvr+6mi8GR0cWNumw7X/b1ZNb+Nx2FjJGzVrt2ZsHYKfw=
X-Gm-Gg: AZFdTZfRKbBZAXr1CMiyyMecB4iW4y+WidLm0qLJm46tozuWoeqSUNJeOO0TnxXxFbK
	X0avBFYb8l5Nx33kTG7o6iXcDk42kSQ58MUJxOWNyclvLBMv1PRYJT+86AVL7qrVDoUdD8kQwAc
	kCQNN1f1I5zFQ1TSt3iSJhTMZd57TR5bBCY1yfPujYd9Pq1CCc0Jf5MotTVMhYa83yhQ/ubH/HE
	PTpSqnLS3ol+vO8vjGeMIloyKQOMVBPScDU1L2JbgG6dLh4LmfO3a/kCN05+O83D8fTpS/Fb3Wb
	WbGG92G6NsWLmELzB8ionPtmiD6RhKexAZTjJCcyCG9t+9IOHDER4mjPMzwaDJBI2ZjcS1a3KhH
	XYKnZPSFmI365s2LBB3M7Ut8dBZ2pIQehzfd0ksRCnslAUqIyw8X652QJpwZdrx96O2SK2I7OkH
	mLGWeB2UoYieloPBPqlxRbVVXHz/IsGoY2H+MVsTBvWPCNQe0FLN/LgBWfVcHP/+ulAij9XwMYa
	xOgjgUsV7Qqci1l35/wIufl67tgqV3cE898yoMTpWFENr/Gn2++XE5WodLzze2JVVFtfPg8+FMy
	bp/lxOvXK9J0YhfgeonRsf0Q0bwiYGz7WmrwGOeGbBM1STA5gKj93i6K93k3nnY+tZxYS1Iv8Yb
	IcBRjpa3rX2pg2B0pUpfK2yv3U4+YmYkRoyqDXMan
X-Received: by 2002:a05:7301:279f:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-387521de23amr14873273eec.30.1796746258379;
        Tue, 08 Dec 2026 08:10:58 -0800 (PST)
Received: from localhost.localdomain ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm56757916eec.4.2026.12.08.08.10.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:10:57 -0800 (PST)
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
Subject: [RFC PATCH 0/2] add platform device registration abstractions
Date: Tue,  8 Dec 2026 13:09:22 -0300
Message-ID: <cover.1796745115.git.nico.antinori.7@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Hello!

This patch series implements a safe abstraction for platform device
registration (with `platform_device_register_full()`), following the
`Registration` pattern used elsewhere where dropping the guard
unregisters the device.

This would be used by the Asahi Linux AOP (at the moment downstream)
driver [1] to register subdevices. The series consists of two patches:

1. Implementation of the registration interface.

I tried to keep the interface as minimal as possible, implementing only
the elements needed by the AOP driver. There are a few design choices
that may need review:

- `DeviceHierarchy` trait: Indicates via the type system whether the
  device we are trying to register is a `Root` or `Child` device. I
  believe doing things this way has some advantages:

  - It is made explicit in the code whether the device we are
    registering is a child or root.

  - Requires a parent when registering a `Child` device via
    `PlatformDeviceInfo::new()`, using the type system to avoid
    registering a child device without declaring a parent.

  - This would allow expanding the implementation to use `Devres` (as
    done in pwm [2] and cpufreq [3]) along with manually handled
    `Registration` structs if needed and using the type system to
    require a `Bound` device. For example:

    pub fn try_new_full_foreign_owned(
        pdev_info: PlatformDeviceInfo<'_, Child<'_, device::Bound>>,
    ) -> Result<()> {
        let parent_dev = pdev_info.parent;
        let registration = Self::try_new_full(pdev_info)?;
        devres::register(parent_dev, registration, GFP_KERNEL)
    }

  - `Copy + 'static` bound on `PlatformDeviceInfo::set_data()`: Chosen
    to keep the interface safe and because those bounds are sufficient
    for AOP's current use case.
    When creating a new device with `platform_device_register_full()`,
    the C code makes a `kmemdup()` of the data passed to `set_data()`. I
    ask for `Copy` to avoid structs that, for example contain a `KBox`,
    and `'static` to avoid structs that contain borrowed data that may
    outlive the platform device registration.

That being said:

- Is the `DeviceHierarchy` trait an overkill? would asking for a
  `parent: Option<...>` be enough?
- Are `Root` and `Child` the right names?

2. `platform_data` accessor for `platform::Device`.

Adds `platform::Device::platform_data::<T>()` to retrieve device data
without using raw bindings directly. It is `unsafe` (the caller must
guarantee that the data is `T` or is null) and is used by AOP subdevice
drivers [3][4].

The implementation was tested with a mock module and devices an in the
Asahi tree as well with a M3 MBP. I will reply to this message with the
code of the mock module and the logs to keep the cover letter concise.

Regards,
Nicolás

[1] https://github.com/AsahiLinux/linux/blob/201be96df5654336bdcbe1da2103f193d7a0b940/drivers/soc/apple/aop.rs#L686-L700
[2] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/rust/kernel/pwm.rs#n684
[3] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/rust/kernel/cpufreq.rs#n1075
[4] https://github.com/AsahiLinux/linux/blob/201be96df5654336bdcbe1da2103f193d7a0b940/drivers/iio/common/aop_sensors/aop_als.rs#L124
[5] https://github.com/AsahiLinux/linux/blob/201be96df5654336bdcbe1da2103f193d7a0b940/drivers/iio/common/aop_sensors/aop_las.rs#L51

Nicolás Antinori (2):
  rust: platform: add device registration abstraction
  rust: platform: add platform_data method to `Device`

 rust/kernel/platform.rs | 215 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 213 insertions(+), 2 deletions(-)

--
2.47.3

