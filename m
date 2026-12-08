Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720176;
	b=eDdSCtLZPe0xxsVU5L0p2pRPMBRvBKw1te681Jh+f/vnHOF/RNbxrvLV0zmOrEl4e8lg
	 qAsNF/cvZFmYLywAndezbvzmU6eXNWOIjRISPl6/xsPzWjf/TSKOFG9q+bLpBmjP6B2I0
	 eK8s7Hk9wyVCojh7LcALyeM+bGhn93INh48eJ1a7/yZw/IQTsb15xsnk/Zzzr0HeX/ZX0
	 HkVnWGvdgke3GDAYjx7nGUfDZ6viyKHgHOItYfq6pF7ogPT8hdnRbM+Ctcg83MqYdukYS
	 EXFQDYCFDfAiFryHZqJApBDUDiwhrDCy+7vlid7wFwWHECeNWi+SwA++czIF/gn6Erw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0CmYbIdQXl4SyM/QSWoirArHpU7I8Ggs6r949iXHqLg=;
	b=l70aSPkp76KevGwu8wuFSKWuntqPuxrj38XO01hFHlAVp1ndFXWpt8TE+zme9Wlu3+sr
	 zi8knkCALs3CA2Kea1t+B8/n7zNYP3d5HuPKthjM8ZjM1dal9rsiJ8dcjw+tBtUQOsU01
	 X/1ejOkI1Froxx22ceCrrse60APqKfnPkAvrqZ+JO9a5DQS6iYUZ7AHao3u9qjGwkMxPK
	 LxbIyjZr5TQ9tchTHelwU2xWrglQkkksjQMU2B6ZIDnZ+e9y6/iGLknM2kPq4EsouQWKZ
	 4Oe3Pw8q9cvmtPLqqkpaXQY/NOli3QUwyLxod2/CUUNTaxiPw7f1E5sbxyfXTd0MHOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBGl5aA4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865E4606A32F
	for <asahi@lists.linux.dev>; Tue,  8 Dec 2026 08:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 865E4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBGl5aA4
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86408192288so593025a34.0
        for <asahi@lists.linux.dev>; Tue, 08 Dec 2026 00:56:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796720175; cv=none;
        d=google.com; s=arc-20260327;
        b=Vic2dITIbhQYbKZyLg3liq/GabavXX7VkZwMN7ibLYxETggZMmqcAjEKhb36QIU5+9
         5sBYdkUiA1On/4xyzD2mSMsFkg9C5w3NLtSpIMgpN/a2WaL43cvao+jCA4Z21Lo5AQct
         P9QvOZm2bGTBxy79UbUWQbG491Oqv0FutFirUKua+cdPdj00HcnLt6+ff7OyscCeoGZS
         EJxpgRWt0AJZN0RI/hSLZ25XPsyzHANfk6f+ejGXjVpP/CB0weDIhrwVGgxnVgqaQ5UV
         tR9iYfiAp64hGaG1RQYlXBgW7uzVkmOpzCXExtWcAf7aEx3RQrj8pENOcZF3GUbQuOwL
         TpjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0CmYbIdQXl4SyM/QSWoirArHpU7I8Ggs6r949iXHqLg=;
        fh=veuuX19sJp3VUhiYuql3T7mC+gsk3VLg3t33Memsnio=;
        b=QM8ZnN7BYntwM84DiIjKuLnkDn0cWBIvxcMVeuNIEL7GJSWGHaOB2S4lisLkST6uju
         0Nionni1gAQ9UFb6nDd7cjSF19i0EM/UJ7OagzASJ9oexWf5bCwGNTk4VKrDRk+52cPi
         PoM7MkGQYIZm5dcyk8DfsqUf0lGRbaYL+d/j1JVcr71sMLZ5HhW/tS0XYVbBq1ofAgJm
         3wx0f94AHFz8buqF6hTiUiTDkzutf9GCDsb8TqhFqq3FMQMbsklerh+zZUBKRul3AuiL
         +/nb9FqOrmoEzSChVpcTk+tZIhkb1qNUErepRSlb/OHpAmF/YfgF9sViDB4qmniSKMjL
         NsfQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720175; x=1797324975; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0CmYbIdQXl4SyM/QSWoirArHpU7I8Ggs6r949iXHqLg=;
        b=JBGl5aA4L7EXWKNYz0UNqZTl5+pnGgylP33S1M1OzS+39+W3QG1v+MXlvPdegTFNv2
         5XaMclcxyFoju+Xihjg3akLOyCmYfD480zm2AxMJZfmHhmpPAYYk0vQO5lk4jvtQccnF
         1RJHheN/4zgkL9dgEtB5WzNnXeIsVQcaC5d6mqFy/GjlppCfHCPjEDPhBzLnFww6n3Bt
         Q20V6CyJn+59NyQg0cq0bgq3ez39oGcOYzVJ2Tj/qEm+xTfMRYbhBBKuMI/wpjO0SYKG
         brdIDQk/GWx8fkoUfbmB2cANHRZQ7LalfjkZW8K7S+GpUX3Dd2M+aWKMUEj3S9N2410W
         +xGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720175; x=1797324975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0CmYbIdQXl4SyM/QSWoirArHpU7I8Ggs6r949iXHqLg=;
        b=BZHtcM36FsLbPthe6rMXzDfbIAygZzhar9vO3zVsO3BBEsEo2K6LfG5ousuNEGN8kX
         P+1TDtUwASYZj7soMjiANw05jsW4zciARF3mkjK0S0TkSTb0xXdV4PxXyRdf9U+2gKRK
         +XwpgBglZf54ueAtiKTiZLWQfc//UhjOVAChy9cO3De2mg1++ZQD0py48COJ6THWh7S8
         LkOhJNIAtFrKiz8OtTiN2ArhN1Kg1c+XXa9TVr5Es0PQ3p49uaauTkexfFAy/5jnjJLw
         rsIuQp7Dx4Sp1LNXpu8fXyIeQ8u3okguMOfDYkxesR3cQE8cCaeoUFjdxCJ/dCl1saAy
         vosA==
X-Forwarded-Encrypted: i=1; AL+hErFwnr7dSt6KUvqq5nRDeaNd9udck4aMQKxcJzGF6416qzaicWo7MhWUm/IABuKMYkgBKGR//A==@lists.linux.dev
X-Gm-Message-State: APuU4Z8LO+S3I4cWwgpaV4nujVVXoct9hBbubu1Hl/GF6S8uMB6xH9h0
	tqdz5kdlWFllMIGi7Khb0YFDwxPO7fVSoA2tVYM2IbUMj1u9NIU+wZ5s4Pdj7tGfMTrVf9poU3n
	jXC8xEgH69RsjiijAtLkSR+mNQax1J3U=
X-Gm-Gg: AZFdTZdNGBOQ9fjd/rvkXwHJkLb1O/U7NTMBpDEP4qX6mnvqCfDeIYNRzPaYo5vEv9d
	5RURR9MpPQuZnppMZlEfXzOMbOTfd1Ia8sKVByu1++Pu8OpZDBmiwPvGFPoGRyFcMkc+O30gfDc
	VR2N9jUDklxy59U9TxZdFcwh5Gfb0VWIHmRkNJAMe7kOlJe14PYrAPamNzDxdvLuH6GNnhBPAoI
	K6Y3tHcuNArnmQFgKqgg2rmHB1awIin/l6sBSGSKJ9et7haCbbuAKu7yAbi4fDjBL2DFyrfAyTb
	9hPTU3DPifR4XCjMFANux+a4lzOjg2c6ivfObQenhXcHqa9f4lemsj9ipziExrp3SBKPo6+cw4v
	uyecbToF16rF6nWPyErk7PoPEjKrewFizF1h/vanCzR7IogLc8nX1+6+AKaJHHEb+KlDRem4Vv2
	qkImkLU+qFJxNS8HsIroyt2mQ=
X-Received: by 2002:a05:6830:7199:b0:862:a5be:a6a4 with SMTP id
 46e09a7af769-8642a29de36mr1775900a34.13.1796720175424; Tue, 08 Dec 2026
 00:56:15 -0800 (PST)
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261027221301.296198-1-mikhail.v.gavrilov@gmail.com>
In-Reply-To: <20261027221301.296198-1-mikhail.v.gavrilov@gmail.com>
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
Date: Tue, 8 Dec 2026 13:56:04 +0500
X-Gm-Features: Aa3M54pv4HrF6B-JOLBIIzNGMt8IUKs1aDXjLAmiVMBFpt7hss8IIQMkOcp8Hww
Message-ID: <CABXGCsOGUkQy5X_jk=8ee_fhhV6BVRt=SOSXhxThNxrm5g1HvQ@mail.gmail.com>
Subject: Re: [PATCH] HID: apple: Map Fn+Esc to SysRq
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Oct 28, 2026 at 3:13=E2=80=AFAM Mikhail Gavrilov
<mikhail.v.gavrilov@gmail.com> wrote:
>
> Apple keyboards have no SysRq/Print Screen key, so nothing on them
> reports KEY_SYSRQ and the magic SysRq key cannot be used from them
> without a keymap change.
>
> The documented way for keyboards without SysRq is to remap another key
> to KEY_SYSRQ through the keymap (setkeycodes, EVIOCSKEYCODE, a udev
> hwdb entry). Compact Apple keyboards have no unused key for that, so
> the remap gives up a key. The free combinations are in the Fn layer,
> which the keymap cannot reach: it is indexed by scancode, and Fn does
> not change the scancode of the key pressed with it. Esc reports usage
> 0x70029 with and without Fn, so a keymap entry cannot tell Fn+Esc from
> Esc.
>
> hid-apple already implements the Fn layer and uses it to provide PC
> keys that Apple keyboards lack: Fn+Backspace is Delete, Fn+Enter is
> Insert, and Fn+arrow keys are Page Up, Page Down, Home and End. Add
> SysRq to it as Fn+Esc, in the table used by the Magic Keyboard 2021 and
> 2024 models. No table in hid-apple translates Esc, so today Fn+Esc is
> just a second Esc key.
>
> The new entry has no flags, so like Fn+Enter it is translated only
> while Fn is held, whether the top row defaults to media keys or to
> function keys. Fn+Esc then reports KEY_SYSRQ, and the magic SysRq key
> is Alt + Fn+Esc + command key.
>
> Signed-off-by: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
> ---
> Tested on the internal keyboard of a MacBook Pro 16" (M1 Max) with the
> Fedora Asahi Remix 7.1.13 kernel, where hid-apple handles that keyboard
> with the same magic_keyboard_2021_and_2024_fn_keys table; the table is
> identical to the one in mainline. In evtest, Esc alone still reports
> KEY_ESC, and Fn+Esc reports KEY_SYSRQ on press and release, with the
> Esc scancode 0x70029. Alt + Fn+Esc + H prints the SysRq help to the
> kernel log. In mainline this table serves the Magic Keyboard 2021 and
> 2024 models over USB and Bluetooth; that path has not been tested on
> hardware.
>
> Background: this came up on linux-input in 2007 for an Apple USB
> keyboard. A configurable SysRq keycode was proposed, and the advice was
> to remap a key of that keyboard to KEY_SYSRQ instead, so that SysRq
> keeps working with other keyboards [1]; that keyboard had a spare F13.
> A generic alternative SysRq key was proposed again in 2021 and was not
> merged; the objection was to adding a new SysRq key regardless of the
> keyboard [2]. This patch leaves the sysrq code alone and makes the
> keyboard itself report KEY_SYSRQ, on a Fn combination that has no other
> function; Apple's list of macOS Fn shortcuts has none with Esc either
> [3].
>
> The same entry could also go into the other Apple tables for keyboards
> with a physical Esc, for example older Magic Keyboards and the T2
> MacBook Pro models with a dedicated Esc key. I kept this patch to the
> table I could test.
>
> If this is accepted, I will follow up with a line in
> Documentation/admin-guide/sysrq.rst describing the combination.
>
> [1] https://lore.kernel.org/linux-input/d120d5000707160541k64c40d0dgf6612=
26806fd98c8@mail.gmail.com/
> [2] https://lore.kernel.org/lkml/YYUxNaDG0DquQvke@kroah.com/T/
> [3] https://support.apple.com/en-us/102650
>
>  drivers/hid/hid-apple.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/hid/hid-apple.c b/drivers/hid/hid-apple.c
> index 5b32fb8c77f3..b37964451a43 100644
> --- a/drivers/hid/hid-apple.c
> +++ b/drivers/hid/hid-apple.c
> @@ -173,6 +173,7 @@ static const struct apple_key_translation magic_keybo=
ard_2015_fn_keys[] =3D {
>  static const struct apple_key_translation magic_keyboard_2021_and_2024_f=
n_keys[] =3D {
>         { KEY_BACKSPACE, KEY_DELETE },
>         { KEY_ENTER,    KEY_INSERT },
> +       { KEY_ESC,      KEY_SYSRQ },
>         { KEY_F1,       KEY_BRIGHTNESSDOWN, APPLE_FLAG_FKEY },
>         { KEY_F2,       KEY_BRIGHTNESSUP,   APPLE_FLAG_FKEY },
>         { KEY_F3,       KEY_SCALE,          APPLE_FLAG_FKEY },
> --
> 2.56.0
>

Hi Jiri, Benjamin,

Gentle ping on this one. Apple keyboards have no SysRq key, so using
the magic SysRq key on them means giving up another key; the patch
adds it as Fn+Esc, which today is just a second Esc. Is there
anything you would like me to change?

--=20
Thanks,
Mikhail.
