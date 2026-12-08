Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746533;
	b=CHqGVK+vlvtyCvYSgAJ4lFdlZMhxLo+6rVpu4abVQLTEw68ZMf5DvOgMC1XdAnXzAVo/
	 2/nnZ7e7J5qMpKsJFf+bq96qAVOfIPnHJbIjRubtVuG6bo0nnnp38f24D4OdZrPGgn2PV
	 UbQy83VVKMtpv4xJNuNMlI9FfWOqs7ugXBON9xHh67gOvo9PF9ykTAfvoJ7a4xvXOcXMa
	 fY4iUf1BFh+xvnN99b5uP0RWqkbDcng8FoMqtO/39OwbrQXpN2wF/AaTryoOHnYTRPEoW
	 d5A+PDiAZE3uGXEOV+7bJG/S4XwIrWcCCS4cNZwslOZDz/aCIooAgmeKeG5ASn4PD5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=7mrgPGTjl36iHVLTROmWsLlbkScvcpiR6x1AuvUEo9k=;
	b=UPI4Zl3l3mTzjyxgUxUFgmSJpAd+HBsgxJVI8KN14N5aPHWI0f8umDmQ63ee0usZfkuo
	 /s1ySoe0LXIck8fZd1FsETJculCzS1MKl14zpT0YIqWYLqAuPgwKK29LQzBcEYQIWJ4Rj
	 Sxomv04os+Nf+PzBEh/wHnFna+LoVLRUZri48kDw8H8z4QGTmMaHQlwZAZ9Hd3dfYFG34
	 HSGP9FMS2AXeeOkJslDD7gLfWtfyWNAyC+vyNCvExx+T/X3QrP9PhLHPg9BqkCqcSHC3E
	 QTYNss5xQMQgbp+tvwNcu2RyLdydbUZnq5kVjyKPUt0tm2smV8nAUUaP3L2L7fN8Itw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEhDZk8k;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C75606A334
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C75606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEhDZk8k
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so706064c88.0
        for <asahi@lists.linux.dev>; Tue, 08 Dec 2026 08:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746532; x=1797351332; darn=lists.linux.dev;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7mrgPGTjl36iHVLTROmWsLlbkScvcpiR6x1AuvUEo9k=;
        b=nEhDZk8kWwzwYpF9heIEKCH8q0WCuu98yQs/fEo3X286RNj3KGNN/O/IFZBT9+1ijx
         lxA1hOrroAs3FR9i4dSFQe6pr4gTLj+x0ALRe9MzB4sCCKQSEGvHqyAky39WW11hW5AW
         F1jKd9eGYrBQAqzg11b1ZPAkTYxFxQ2OA/TZ1oFlOh1MMwnbLX4ammdOI/KbwFTy/DOu
         h/QKTwZAfNLdIZ+2jQlbpUc6Gwj4RPyNpP/a866kIFTWZrAs7hc/37ro1AlPiWHOusxP
         CxXSJMmaqe+KjKOqUAcrCBWD3LOftVgFTSQ31tUNlqMUSs256uNWQcK5rcrGXDLgSHyD
         O2EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746532; x=1797351332;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7mrgPGTjl36iHVLTROmWsLlbkScvcpiR6x1AuvUEo9k=;
        b=ifAGafNwvCqf8DirKOp6XhGMXyG2wsa6O5ekEcf1/Qf9FPM2MzYx3kuJLsWilWfBKO
         S7Po9yB95puDOMo++gpIaluv7SPcumjMm0r1iANgHH7eHiP/HOvrr761k2qUZqb//fsA
         juE8PnpiEtyKqy9NhyaV2ZncM0UeFkNfIro91obpjnZRV3+NfnlIVmflzODt370LLpnZ
         T7UvW0++92gJp1JSak/OGf8Pl2C0Naoe0y4PYQJOY67XKzOFl4JkPP1ClpoGaCJCKA2l
         GHIpOu1GNp/exXyIdFB1Bppy15fezrD0UYq7Xn4HEIbe++sxY5PbkO6XylA3K97TCBIu
         xcmg==
X-Forwarded-Encrypted: i=1; AL+hErEXfYzLRoI76+k/rTCTChTTv/Kx0artmdLb1DlvdiTG3HO/Yn7OIDtuc+fnQkrP9Ot0o+NzLQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8jtG1uXgMsMKN6JVnKhoJFBQEHi0QKmSk3pUHGPEcT/n/NmVMh
	Pj9yYfjOk/NmsZ2smjaNfCkaXJxwgjJhdBwRr3MSHlmSHZCyHgldvFw=
X-Gm-Gg: AZFdTZdsv4PYwLpYL3VqDv088qbb1NfpFjLgmGj3iaDIl1F8JfwVNLWXqe3w8VHN9aK
	N98sbWmksjGn13A2pZWX5GU7NrFXD4d5wvgYuPRySkKFOBNHFMUw+67eCK9vXbwlBLkJ8bIzE5L
	FGu0v+xjJpkOVYoebuEPRFEwaFYu/axQfFQunx6pXUP3uc6uedanRjVXokua6JYxr36mGcPNtoK
	urHbUgtNr8wMCLfnI8fL5TqCcgA8iVqXQOmfW0DeAwvE6M6RCo5Hdxiy69yZP9rULSGyq1CJgiw
	XDjwIC9Am0zCfl7Dasv4TBDO+GXz3Y2H1rVPoJTVoDQzDkaleWen7UdgnXky0BBjoWx/d3cPs7V
	DVjE8ovI1vaR38fAJXH4PELboiG1ld1hWQNLOdbwtvpMKSAz3cinKpb8GNXQfyNMTzyWRJf8/NW
	kcLNZX2DVqNupxg02XpV+L/AEgP1Goe03SMI82t9ZKURrHZF58EfZB09rLalj8CuDTR4xrL17Zg
	/YnWJIU7mekAUlKf/3y9/6Lmy9OP75M62w+SKFE2T7cHTUZJ9WtX4YQIB3y4lnmUHgZQf47xDdm
	k0eG+jGuGLr2Ak2N8FICIXjTvHPQ6qD1bzA2LD7Ecx+iurgPqG1Cx8J00dkvtNsikzNa4pzW8+s
	N84ur3xtr2Ppjxpi6qU8nO9MS
X-Received: by 2002:a05:701b:231b:b0:1b2:67f9:43cb with SMTP id a92af1059eb24-1b5f3859a6cmr2655473c88.17.1796746531845;
        Tue, 08 Dec 2026 08:15:31 -0800 (PST)
Received: from localhost ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm43578189c88.15.2026.12.08.08.15.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:15:31 -0800 (PST)
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 13:15:26 -0300
Message-Id: <DNFHHJ607RXV.155FQVKFOTYCI@gmail.com>
From: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>
To: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Danilo Krummrich" <dakr@kernel.org>
Cc: "Alexandre Courbot" <acourbot@nvidia.com>, "Alice Ryhl"
 <aliceryhl@google.com>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Benno
 Lossin" <lossin@kernel.org>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Boqun Feng" <boqun@kernel.org>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Tamir Duberstein"
 <tamird@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 <k@chaosmail.tech>, <asahi@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
Subject: Re: [RFC PATCH 0/2] add platform device registration abstractions
X-Mailer: aerc 0.20.0
References: <cover.1796745115.git.nico.antinori.7@gmail.com>
In-Reply-To: <cover.1796745115.git.nico.antinori.7@gmail.com>

On Tue Dec 8, 2026 at 1:09 PM -03, Nicol=C3=A1s Antinori wrote:
> The implementation was tested with a mock module and devices an in the
> Asahi tree as well with a M3 MBP. I will reply to this message with the
> code of the mock module and the logs to keep the cover letter concise.

Tested on a Raspberry Pi b3+. Here are the logs (I added some prints in
the Drop implementation of Registration that are not present in the
series, also removed timestamps from dmesg):

$ sudo modprobe ./test_subdevices.ko
rust_platform_subdevice_parent rust_platform_subdevice_parent.2.auto: paren=
t probe
rust_platform_subdevice_child rust_platform_subdevice_child.3.auto: child p=
robe with Some(ChildDeviceData { _channel: 1, _endpoint: 11 })
rust_platform_subdevice_child rust_platform_subdevice_child.4.auto: child p=
robe with Some(ChildDeviceData { _channel: 2, _endpoint: 12 })
rust_platform_subdevice_child rust_platform_subdevice_child.5.auto: child p=
robe with Some(ChildDeviceData { _channel: 3, _endpoint: 13 })
rust_platform_subdevice_parent rust_platform_subdevice_parent.2.auto: finis=
hed parent probe

$ echo -n "rust_platform_subdevice_child.3.auto" | sudo tee /sys/bus/platfo=
rm/devices/rust_platform_subdevice_child.3.auto/driver/unbind
rust_platform_subdevice_child rust_platform_subdevice_child.3.auto: rust_pl=
atform_subdevice_test: child unbind with Some(ChildDeviceData { _channel: 1=
, _endpoint: 11 })

$ sudo rmmod test_subdevices
rust_platform_subdevice_parent rust_platform_subdevice_parent.2.auto: rust_=
platform_subdevice_test: parent unbind
platform rust_platform_subdevice_child.3.auto: Unregistering...
rust_kernel: Unregistered device
rust_platform_subdevice_child rust_platform_subdevice_child.4.auto: Unregis=
tering...
rust_platform_subdevice_child rust_platform_subdevice_child.4.auto: rust_pl=
atform_subdevice_test: child unbind with Some(ChildDeviceData { _channel: 2=
, _endpoint: 12 })
rust_kernel: Unregistered device
rust_platform_subdevice_child rust_platform_subdevice_child.5.auto: Unregis=
tering...
rust_platform_subdevice_child rust_platform_subdevice_child.5.auto: rust_pl=
atform_subdevice_test: child unbind with Some(ChildDeviceData { _channel: 3=
, _endpoint: 13 })
rust_kernel: Unregistered device
platform rust_platform_subdevice_parent.2.auto: Unregistering...
rust_kernel: Unregistered device

And the code:

use kernel::{
    device::Core,
    driver,
    platform::{self, Child, PlatformDeviceId, PlatformDeviceInfo, Registrat=
ion, Root},
    prelude::*,
};

const PARENT_DRIVER_NAME: &CStr =3D c"rust_platform_subdevice_parent";
const CHILD_DRIVER_NAME: &CStr =3D c"rust_platform_subdevice_child";

#[allow(missing_docs)]
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
#[repr(C)]
pub struct ChildDeviceData {
    pub _channel: u32,
    pub _endpoint: u8,
}

struct ChildDriver;

impl platform::Driver for ChildDriver {
    type IdInfo =3D ();
    type Data<'bound> =3D ();

    fn probe<'bound>(
        pdev: &'bound platform::Device<Core<'_>>,
        _id_info: Option<&'bound Self::IdInfo>,
    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
        // SAFETY: Registered as `ChildDeviceData` in the parent
        let data =3D unsafe { pdev.platform_data::<ChildDeviceData>() };
        dev_info!(pdev, "child probe with {data:?}\n");
        Ok(())
    }

    fn unbind<'bound>(pdev: &'bound platform::Device<Core<'_>>, _this: Pin<=
&Self::Data<'bound>>) {
        // SAFETY: Registered as `ChildDeviceData` in the parent
        let data =3D unsafe { pdev.platform_data::<ChildDeviceData>() };
        dev_info!(
            pdev,
            "rust_platform_subdevice_test: child unbind with {data:?}\n"
        );
    }
}

struct ParentDriver {
    _children: KVec<platform::Registration>,
}

impl platform::Driver for ParentDriver {
    type IdInfo =3D ();
    type Data<'bound> =3D Self;

    fn probe<'bound>(
        pdev: &'bound platform::Device<Core<'_>>,
        _id_info: Option<&'bound Self::IdInfo>,
    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
        dev_info!(pdev, "parent probe\n");
        let mut children =3D KVec::new();
        for i in 1..=3D3 {
            let data =3D ChildDeviceData {
                _channel: i,
                _endpoint: (i + 10) as u8,
            };
            let info =3D PlatformDeviceInfo::<'_, Child<'_, _>>::new(
                CHILD_DRIVER_NAME,
                PlatformDeviceId::Auto,
                pdev.as_ref(),
            )
            .set_data(&data);
            children.push(Registration::try_new_full(info)?, GFP_KERNEL)?;
        }
        dev_info!(pdev, "finished parent probe\n");
        Ok(ParentDriver {
            _children: children,
        })
    }
    fn unbind<'bound>(pdev: &'bound platform::Device<Core<'_>>, _this: Pin<=
&Self::Data<'bound>>) {
        dev_info!(pdev, "rust_platform_subdevice_test: parent unbind\n");
    }
}

struct SampleModule {
    _parent_driver: Pin<KBox<driver::Registration<platform::Adapter<ParentD=
river>>>>,
    _child_driver: Pin<KBox<driver::Registration<platform::Adapter<ChildDri=
ver>>>>,
    _parent_device: platform::Registration,
}

impl kernel::Module for SampleModule {
    fn init(module: &'static ThisModule) -> Result<Self> {
        let child_driver =3D KBox::pin_init(
            driver::Registration::<platform::Adapter<ChildDriver>>::new(CHI=
LD_DRIVER_NAME, module),
            GFP_KERNEL,
        )?;

        let parent_driver =3D KBox::pin_init(
            driver::Registration::<platform::Adapter<ParentDriver>>::new(
                PARENT_DRIVER_NAME,
                module,
            ),
            GFP_KERNEL,
        )?;

        let info =3D PlatformDeviceInfo::<'_, Root>::new(PARENT_DRIVER_NAME=
, PlatformDeviceId::Auto);
        let parent_reg =3D platform::Registration::try_new_full(info)?;

        Ok(Self {
            _parent_driver: parent_driver,
            _child_driver: child_driver,
            _parent_device: parent_reg,
        })
    }
}

module! {
    type: SampleModule,
    name: "rust_platform_subdevice_test",
    authors: ["Nicolas Antinori"],
    description: "Rust platform subdevice registration sample",
    license: "GPL",
}

