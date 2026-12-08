Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746264;
	b=Ggg7qq+lUanbrxdNHiylrhLUhyf5uHxaEbOat9P3DRXqowb09W9P1tV1fKOHXsjiDL1M
	 Vc0OOb7VGUL3W2N0fpBHDYEhArVMvShXFMK6AC/kRgQRne+ob0h0IJPkhkT7Y8zWx8QTk
	 iTt/MQkjjwrdEpJFF1k85Gp7enGtA3d7/fRMUqIlNtKEvWZKhPPuCVLKyKhh1DcJXXOyv
	 gOCVmYCfbnJef4vyPAgB0Ma39AUxFVWxD1rNw6SI6OIlquEo/P+jEnDpnurS4VtSlUL8d
	 Ym5vbu+S+Hff+5f4B/R0zwHhb6UyfB3lKUeADwM/FcA6e2yC1AlTeKdm15FLhx5pNaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TxfC1v5XFEw+oAflK/dInKXS79ZZWNb1T8GX1x/Xmvs=;
	b=cVmjjO+dGagGoUseks+Cszk8NyWMaBYw2cGfZyDZnphW8nDuvHy0ucK1fTFIsaBl5pMg
	 VSFyFgwoEopYQJOwxXAkHM+iNBa/mptk7FiHavtvFGXhIFB4gOryA2ssdSo048aP1qgd4
	 UGbMREDV9vda+GOQbFx6qD6JtKYCjtqxH+6Cb2+RXeruyhf2mgAUF+ZIegIdD3n3HYD8o
	 C2VBIfIj/aR3gvnFUQr/Aq67g/6M5x1WdKSn2fELLXZgyIKV1BULDQkRn0Lk/GtV8Rjop
	 fNbVoCXwxJEcVumo9g3Ea2LC1MiM0g0kDorth2y5D3UPFUxnLivgtDXASOtzwVOpb1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyrU9Di9;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB0C606A330
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 16:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CB0C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyrU9Di9
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so115642eec.1
        for <asahi@lists.linux.dev>; Tue, 08 Dec 2026 08:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746263; x=1797351063; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TxfC1v5XFEw+oAflK/dInKXS79ZZWNb1T8GX1x/Xmvs=;
        b=zyrU9Di9WjtY6tE5w7CEWxB1340c9/Qvrii2ZQ9q1qnSPgpUC2IcPWHU1q4wCuY8gK
         RFrfuLGV+Fj6s8oIoi92FCpHvuYIzLjWzSxg6TcgehIsKiGAtt0aGGhuyHr1UnSK5oSm
         4DDnrxCQ/4W0E+1608Z2l/DIuwg2gePzzYUq7sejFoIGrxqCavmM3ZUwPzONJg4J8SH+
         5JDtZi7gc+kxlnPdTvKbKfQgoUGplzu/rF49pYu3NBiEYxKt8I08D6tWpcsdwDndlSqa
         v58N0AZKkTa0Bq5kwAT+7ZggvPLP94jXUPt9Esv/GWVYbAfh3cmJ2+i+yGlFkb7lduRr
         7ozg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746263; x=1797351063;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TxfC1v5XFEw+oAflK/dInKXS79ZZWNb1T8GX1x/Xmvs=;
        b=op7K77myNm4ldiELzzDQXRW1XncP+atvgLMNjwgGrmdPY5Uu4n3jBTR3dG5xTNhePU
         xXDGwlw+gO0vLwGIKoulEKTwRVMG+GRgnK5Tum22m4Kyu+MWCiW9tlg/Ek84epaGpfpA
         wzaIsXwpbOnBOQhDVTUhKn6ls54z+RT0PdwWQPBw9Yez8MzWfSmixc5QnN6jlNDnXV3B
         Ccg8Kqij/rJH/gxexwhzCnYwXz4xx4KjDNxZ+0k8ZVbOMdep9G/4wBiGkUluK96XfVDU
         tNZKIgwD0uyaj3wIuXfx1oywffS0ifbuc8wC6HBhNAsbFkvlylc6UZ85QJJCxIPPs+FK
         +Xug==
X-Forwarded-Encrypted: i=1; AL+hErEwKxTS4UW/CBP7xHsXUVZq1mxOaiBlVvaIERa+9het09aY76P+MfYAKJFvCZ1mobYhkFlGtA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHCvshXu1BU1ZWrJejisnnlYuyhiWK5velrVwQT8Q7/6yIWeF5B
	alnlmwZFHCj17DCBRViP8pS4o/OI8iYw92Rm8+VSnDiWwOFmOqLlG0s=
X-Gm-Gg: AZFdTZfXSNdsrU8rgWtEJBxu37nlrM29gytK/yEAP0wzBKaJXat/G3b8ua1zhf7kjah
	5xim6xV5MTGLn2VfmwnCL0QcIvntF4JQ4ZnozY56/9J9UuVoCJ9peNN5OMNj+iRjGYeHomE8/9N
	pRcnuzlpYnfRAFBCchggq6Tt4nKVXMUJCN7M66KkKckraYc817nI68PFVkPowFwQxrTod5vrlh/
	ztyp/ikVAXmGd0pJWPxZDMMWoiS39Qd3UZ1fypwgNYquXnFY6gVGWnZcKUAVbqndZ8LVkD8fnE9
	cSB8uDNuV4ytmItG0SSdsVhssWn2jp+Vh2Zproy5hgEcqX6RWpVSO5yahZ36+4+XKm/vpZGM+l/
	vAi4rvCWStSLEuZz2h9XRtCeRcPZzyFoglt/BbBU8DGpCHDlPgCvq/2PA70ILu4KmaTGpwUR+sS
	qui1ZvHnu2irSh9FEB4GUCoqU7NhpKyXf+ymW/9B6VqvA5juB/MpuxEs88zjfh41ZYkl8/bUhKr
	ReP7SQwcuzrHNl5aQJrQY8KFmge8HLtiqc0PrLzt298g65gJvj61Mep/gz5DPFFyUy5RPtqezfh
	C8qNoJn8y6E1/NGRuwx5GXyHNjJ/vqHdyx845Yfrgb2aI0pJKDcOS0fJzfpI8nnGMG0/CGu1AWy
	J/6XlcUKpBBYXqpBNkPHHJ3ILn0Q4KrYdBCAup8Iw
X-Received: by 2002:a05:693c:415a:20b0:386:a0cc:b97d with SMTP id 5a478bee46e88-389bc2085famr48059eec.4.1796746263054;
        Tue, 08 Dec 2026 08:11:03 -0800 (PST)
Received: from localhost.localdomain ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm56757916eec.4.2026.12.08.08.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:11:02 -0800 (PST)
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
Subject: [RFC PATCH 1/2] rust: platform: add device registration abstraction
Date: Tue,  8 Dec 2026 13:09:23 -0300
Message-ID: <8337ed03fe779a6a17d170416b1b4331aac8cc99.1796745115.git.nico.antinori.7@gmail.com>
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

Add a Rust abstraction for `platform_device_register_full()`, allowing
to register platform devices from Rust.

The device hierarchy is encoded in the type system, so mistakes such as
registering a child without a parent are not possible.

Signed-off-by: Nicolás Antinori <nico.antinori.7@gmail.com>
---
 rust/kernel/platform.rs | 198 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 196 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/platform.rs b/rust/kernel/platform.rs
index ac0a012ae1bb..ffda0a207f50 100644
--- a/rust/kernel/platform.rs
+++ b/rust/kernel/platform.rs
@@ -7,13 +7,15 @@
 use crate::{
     acpi,
     bindings,
-    container_of,
+    container_of, //
     device::{
         self,
+        property::FwNode,
         Bound, //
     },
     driver,
     error::{
+        from_err_ptr,
         from_result,
         to_result, //
     },
@@ -33,9 +35,13 @@

 use core::{
     marker::PhantomData,
-    mem::offset_of,
+    mem::{
+        self,
+        offset_of, //
+    },
     ptr::{
         addr_of_mut,
+        from_ref,
         NonNull, //
     },
 };
@@ -587,3 +593,191 @@ unsafe impl Sync for Device {}
 // SAFETY: Same as `Device<Normal>` -- the underlying `struct platform_device` is the same;
 // `Bound` is a zero-sized type-state marker that does not affect thread safety.
 unsafe impl Sync for Device<device::Bound> {}
+
+mod private {
+    use crate::device;
+
+    pub trait Sealed {}
+    impl Sealed for super::Root {}
+    impl<Ctx: device::DeviceContext> Sealed for super::Child<'_, Ctx> {}
+}
+
+/// Trait to indicate if the device that will be registered with [`PlatformDeviceInfo`] is a child
+/// of another device.
+///
+/// The `struct platform_device_info` contains a `parent` field that points to the parent device of
+/// the platform device to be registered.
+pub trait DeviceHierarchy: private::Sealed {
+    /// Platform device parent device.
+    type Parent;
+}
+
+/// The [`Root`] device hierarchy is used to represent a platform device information with no
+/// parent device.
+pub struct Root;
+impl DeviceHierarchy for Root {
+    type Parent = ();
+}
+
+/// The [`Child`] device hierarchy is used to represent a platform device with a parent device.
+pub struct Child<'a, Ctx: device::DeviceContext>(PhantomData<&'a Ctx>);
+impl<'a, Ctx: device::DeviceContext> DeviceHierarchy for Child<'a, Ctx> {
+    type Parent = &'a device::Device<Ctx>;
+}
+
+/// Enum representation of platform device instance ID.
+pub enum PlatformDeviceId {
+    /// Use this variant if there is only one instance of the device.
+    None,
+    /// Use this variant to let the kernel automatically assign a unique instance ID.
+    Auto,
+    /// Use this variant to assign a custom ID.
+    Custom(i32),
+}
+
+impl PlatformDeviceId {
+    /// Gets the numerical representation of the ID.
+    pub fn id(&self) -> i32 {
+        match self {
+            Self::None => bindings::PLATFORM_DEVID_NONE,
+            Self::Auto => bindings::PLATFORM_DEVID_AUTO,
+            Self::Custom(id) => *id,
+        }
+    }
+}
+
+/// Abstraction for the platform device info structure ([`struct platform_device_info`]).
+///
+/// In the C API, the `struct platform_device_info` is used to hold information needed to create
+/// and register a platform device using `platform_device_register_full()`.
+pub struct PlatformDeviceInfo<'a, H: DeviceHierarchy = Root> {
+    device_info: bindings::platform_device_info,
+    _p: PhantomData<&'a FwNode>,
+    _parent: H::Parent,
+}
+
+impl<'a, T: DeviceHierarchy> PlatformDeviceInfo<'a, T> {
+    /// Sets device-specific data for this platform device.
+    pub fn set_data<D: Copy + 'static>(mut self, data: &'a D) -> Self {
+        self.device_info.data = from_ref(data).cast();
+        self.device_info.size_data = mem::size_of::<D>();
+        self
+    }
+
+    /// Sets the firmware node associated with the device.
+    pub fn set_fwnode(mut self, fwnode: &'a FwNode) -> Self {
+        let fwnode_ptr: *mut bindings::fwnode_handle = from_ref(fwnode).cast_mut().cast();
+        self.device_info.fwnode = fwnode_ptr;
+        self
+    }
+}
+
+impl<'a> PlatformDeviceInfo<'a, Root> {
+    /// Creates a new [`PlatformDeviceInfo`] struct containing the minimum information needed for
+    /// the creation of a [`Root`] platform device.
+    pub fn new(name: &'a CStr, id: PlatformDeviceId) -> PlatformDeviceInfo<'a, Root> {
+        let mut platform_device_info: bindings::platform_device_info = pin_init::zeroed();
+        platform_device_info.name = name.as_char_ptr();
+        platform_device_info.id = id.id();
+
+        PlatformDeviceInfo {
+            device_info: platform_device_info,
+            _parent: (),
+            _p: PhantomData,
+        }
+    }
+}
+
+impl<'a, 'b, Ctx: device::DeviceContext> PlatformDeviceInfo<'a, Child<'b, Ctx>> {
+    /// Creates a new [`PlatformDeviceInfo`] struct containing the minimum information needed for
+    /// the creation of a [`Child`] platform device.
+    pub fn new(
+        name: &'a CStr,
+        id: PlatformDeviceId,
+        parent: &'b device::Device<Ctx>,
+    ) -> PlatformDeviceInfo<'a, Child<'b, Ctx>> {
+        let mut platform_device_info: bindings::platform_device_info = pin_init::zeroed();
+        platform_device_info.name = name.as_char_ptr();
+        platform_device_info.id = id.id();
+        platform_device_info.parent = parent.as_raw();
+
+        PlatformDeviceInfo {
+            device_info: platform_device_info,
+            _parent: parent,
+            _p: PhantomData,
+        }
+    }
+}
+
+/// The registration of a platform device.
+///
+/// This type represents the registration of a [`struct platform_device`]. When an instance of this
+/// type is dropped, its respective platform device will be unregistered from the system.
+///
+/// To register the device, the `try_new_full` method can be used. This method will return a
+/// [`Registration`] struct.
+/// ```
+/// # use kernel::{
+/// #    device::Core,
+/// #    platform::{
+/// #        self,
+/// #        Child,
+/// #        PlatformDeviceId,
+/// #        PlatformDeviceInfo,
+/// #        Registration, //
+/// #    },
+/// # };
+/// struct ParentDriver {
+///     _children: KVec<platform::Registration>,
+/// }
+///
+/// impl platform::Driver for ParentDriver {
+///     type IdInfo = ();
+///     type Data<'bound> = Self;
+///
+///     fn probe<'bound>(
+///         pdev: &'bound platform::Device<Core<'_>>,
+///         _id_info: Option<&'bound Self::IdInfo>,
+///     ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
+///         let mut children = KVec::new();
+///         let info = PlatformDeviceInfo::<'_, Child<'_, _>>::new(
+///             c"child_subdevice",
+///             PlatformDeviceId::Auto,
+///             pdev.as_ref(),
+///         );
+///         children.push(Registration::try_new_full(info)?, GFP_KERNEL)?;
+///         Ok(ParentDriver { _children: children })
+///     }
+/// }
+/// ```
+#[repr(transparent)]
+pub struct Registration(NonNull<bindings::platform_device>);
+
+impl Registration {
+    /// Registers a platform device.
+    pub fn try_new_full<H: DeviceHierarchy>(pdev_info: PlatformDeviceInfo<'_, H>) -> Result<Self> {
+        // SAFETY: `pdev_info.device_info` is a fully initialized
+        // `bindings::platform_device_info` struct.
+        let pdev_ptr = from_err_ptr(unsafe {
+            bindings::platform_device_register_full(from_ref(&pdev_info.device_info))
+        })?;
+
+        Ok(Self(NonNull::new(pdev_ptr).ok_or(ENODEV)?))
+    }
+}
+
+impl Drop for Registration {
+    #[inline]
+    fn drop(&mut self) {
+        // SAFETY: `self.0` contains a valid pointer that comes from
+        // `platform_device_register_full` in the creation of the `Registration` struct instance.
+        unsafe { bindings::platform_device_unregister(self.0.as_ptr()) }
+    }
+}
+
+// SAFETY: A `Registration` of a `struct platform_device` can be released from any thread.
+unsafe impl Send for Registration {}
+
+// SAFETY: `Registration` offers no interior mutability (no mutation through &self
+// and no mutable access is exposed).
+unsafe impl Sync for Registration {}
--
2.47.3

