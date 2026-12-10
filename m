Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932423;
	b=krvyChtKNYgSmi8ZGpTyitHc0cOwdW2foFMA+TAZbFhcf1kGtcU/elnEGRdJCBbJpnO1
	 Nt1mcKl2IpaL2MWN9h8qL93ujkWgfouHu3yrWwv5BK1GKlD6ekPm6aOSkNF3OuJLMUhaA
	 7B8A5pd5SHsdMJKI4Wo+bvdsUangMyUkP/mOugCsm7B+jtysKpwKQnEny0YHvMDMK1B0F
	 y/HF37yzsBnkeXVVzGfurOr2VPeNWlLFDfpYVB/ISMaDSzN1RBo7B/TQWS4DJb2SQcdKm
	 bu/h4/vCDC1Gbs7IPdNgs9bXCDsadKUbhjOgte1ZPpkivnWMMqGoePAn6+rpDbXMXxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SOWwBosD45B6Lwai/Q3g9JBf1ajP2SIUuhlX7BHTOZI=;
	b=vX3+7BWufE7xHbzugh2hKVqUrr0tqUcWGM8bO4tu3NByncXvFaVC0+ULyG+YUig2N0rk
	 3CliPa7hNfCMyGColHKL4h+AuncW3Km4MlZymZU14waJtHBUrwc1d/dpDk/v8PfRgCM/j
	 Rq/c7T8brYqkEqq0b5vzK6pNKlMJB1R7pA73Wjv4TK6iBDXyPJYGRZMWbXpj7h3PpMajC
	 jnCy8j0q074hdB0V/dhrGCHfT4ec5E9qQ8IEQ3IfCsSMn84hWkJ1EKhUDjlV4G8dr4vm0
	 n+14aV4EA5gaO/SZWWvXFPA6MZ5WelgKF6PJXuSI/1m75rQwLGXi4CdYf6mfs3bvN+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fU8U3PS/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9352606A31A;
	Thu, 10 Dec 2026 19:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fU8U3PS/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A971F0092B;
	Thu, 10 Dec 2026 19:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932423;
	bh=SOWwBosD45B6Lwai/Q3g9JBf1ajP2SIUuhlX7BHTOZI=;
	h=From:To:Cc:Subject:Date;
	b=fU8U3PS/Th/AghHeieZqUIVV6uzvnj2f5abZ94Re24/ODP1cVL9vJzPbw8takofF5
	 8ZLUHDHP7RWpH9/1VX1ueiJUHUX02lwspii9dIkcNTTQVX6wBbjIZTHrcYjYMw6qoe
	 DV5u366DaMNeOfYcbg6yo3f7Di1sljlA7hmyNI5yHQ0K7slDcEnLtT149bmoQxaO+6
	 hSRjFL1vhxqz8VtBs4L5B9jQOc6B/qz4lv2Sy9gF9DUzikBLgK/+xuJynO0cp417rU
	 N/wqvMbYB+/4oHPcjLbobQCdnagIhQqcGylDbbC7RNHUj8Bz4aJ1T9CYirZxj/1NPV
	 zPKZHOohuKyXg==
From: Sven Peter <sven@kernel.org>
To: soc@lists.linux.dev
Cc: asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Sven Peter <sven@kernel.org>
Subject: [GIT PULL] Apple SoC DTS changes for v7.5
Date: Thu, 10 Dec 2026 20:53:26 +0100
Message-ID: <20261210195327.44010-1-sven@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: asahi@lists.linux.dev
List-Id: <asahi.lists.linux.dev>
List-Post: <mailto:asahi@lists.linux.dev>
List-Help: <mailto:asahi+help@lists.linux.dev>
List-Subscribe: <mailto:asahi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:asahi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:asahi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi SoC team,

please pull these DTS changes for Apple SoC for 7.5, details are in the
signed tag and the commits have been in -next for at least a few days as
usual.

Sorry if this PR arrives twice, I thought I already sent it out a few days
ago but don't see it on any lists.

Best,


Sven


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/sven/linux.git apple-soc-dt-7.5

for you to fetch changes up to ec881cf8b4bbf8b82d08cd8417e5657ed5bf8ee7:

  dt-bindings: spmi: apple,spmi: Add t8122-spmi compatible (2026-12-07 22:04:49 +0100)

----------------------------------------------------------------
Apple SoC DTS changes for 7.5

- Initial device trees for M4 Pro/Max and M5 MacBook Air/Pro, as usual
  the PMGR nodes make up most of the diffstat
- NVMe, PCIe and CPU frequency scaling nodes and bindings for M3
- Add SMC (which includes hardware sensors, RTC, and reboot support), SPMI
  and PMIC nodes for the base M3
- Add pinctrl and I2C nodes for the A18 Pro
- Add USB4/Thunderbolt reset controller nodes for M1/M2
- Fixes for various dt-check-style issues

Signed-off-by: Sven Peter <sven@kernel.org>

----------------------------------------------------------------
Alyssa Milburn (1):
      arm64: dts: apple: t8122: Add PCIe device nodes

Janne Grunau (11):
      dt-bindings: mailbox: Add Apple M3 compatibles
      dt-bindings: nvme: apple,nvme-ans: Add Apple M3 compatibles
      arm64: dts: apple: t6030: Add NVMe device nodes
      arm64: dts: apple: t6031: Add NVMe device nodes
      arm64: dts: apple: t8122: Add NUB SPMI controller and PMIC
      arm64: dts: apple: t8122: Add CPU frequency scaling and OPPs
      arm64: dts: apple: t6030: Add CPU frequency scaling and OPPs
      arm64: dts: apple: t8122: Keep ps_apcie_phy_sw always-on
      dt-bindings: PCI: apple,pcie: Add M3 generation compatibles
      arm64: dts: apple: t6030: Add PCIe nodes
      arm64: dts: apple: t6032-j575d: Add PCIe device nodes

Krzysztof Kozlowski (2):
      arm64: dts: apple: Correct white-space style
      arm64: dts: apple: Remove undocumented, unapproved aliases

Michael Reeves (6):
      dt-bindings: iommu: apple,sart: Add Apple M3 compatibles
      arm64: dts: apple: t8122: Add NVMe device nodes
      dt-bindings: iommu: apple,dart: Add M3 compatibles
      arm64: dts: apple: t8122: Add SMC and its mailbox
      dt-bindings: cpufreq: apple,cluster-cpufreq: Add M3 family compatibles
      arm64: dts: apple: t6032: Add CPU frequency scaling and OPPs

Sasha Finkelstein (1):
      dt-bindings: spmi: apple,spmi: Add t8122-spmi compatible

Sven Peter (4):
      arm64: dts: apple: Add CIO reset controllers
      Merge patch series "Initial Apple Silicon M5 device trees and dt-bindings"
      arm64: dts: apple: Fix property-order dt-check-style warnings for PMGR
      arm64: dts: apple: Lowercase hwmon node names

Yureka Lilian (29):
      dt-bindings: interrupt-controller: apple,aic2: Add t6041 compatible
      dt-bindings: arm: cpus: Add Apple M4 Pro/Max CPU core compatibles
      dt-bindings: arm: power: apple,pmgr-pwrstate: Add t6041 compatible
      dt-bindings: arm: apple: apple,pmgr: Add t6041 compatible
      dt-bindings: pwm: apple,s5l-fpwm: Add t6041 compatible
      dt-bindings: pinctrl: apple,pinctrl: Add t6041 compatible
      dt-bindings: i2c: apple,i2c: Add t6041 compatible
      dt-bindings: arm: apple: Add M4 Pro/Max based devices
      arm64: dts: apple: Add minimal t604x (M4 Pro/Max) device trees
      arm64: dts: apple: t8140-j700: Fix property ordering
      arm64: dts: apple: t8140: Group cache-related properties of cpus
      dt-bindings: i2c: apple,i2c: Add t8140-i2c compatible
      arm64: dts: apple: t8140: Add pinctrl nodes
      arm64: dts: apple: t8140: Add i2c nodes
      arm64: dts: apple: t8132: Fix indentation-related dt-check-style issues
      arm64: dts: apple: t8132: Fix blank-lines-related dt-check-style issues
      arm64: dts: apple: t8132: Fix line-length-related dt-check-style issues
      arm64: dts: apple: t8132: Fix ordering-related dt-check-style issues
      dt-bindings: interrupt-controller: apple,aic2: Add t8142 compatible
      dt-bindings: arm: cpus: Add Apple M5 CPU core compatibles
      dt-bindings: arm: power: apple,pmgr-pwrstate: Add t8142 compatible
      dt-bindings: arm: apple: apple,pmgr: Add t8142 compatible
      dt-bindings: pwm: apple,s5l-fpwm: Add t8142 compatible
      dt-bindings: i2c: apple,i2c: Add t8142 compatible
      dt-bindings: arm: apple: Add M5 based devices
      arm64: dts: apple: Add minimal t8142 (M5) device trees
      arm64: dts: apple: t6031: Add CPU frequency scaling and OPPs
      arm64: dts: apple: t6031: Add PCIe nodes
      arm64: dts: apple: t603x-j514-j516: Add PCIe device nodes

 Documentation/devicetree/bindings/arm/apple.yaml   |   42 +
 .../devicetree/bindings/arm/apple/apple,pmgr.yaml  |    2 +
 Documentation/devicetree/bindings/arm/cpus.yaml    |    4 +
 .../bindings/cpufreq/apple,cluster-cpufreq.yaml    |    6 +-
 .../devicetree/bindings/i2c/apple,i2c.yaml         |    3 +
 .../bindings/interrupt-controller/apple,aic2.yaml  |    3 +
 .../devicetree/bindings/iommu/apple,dart.yaml      |    6 +-
 .../devicetree/bindings/iommu/apple,sart.yaml      |    3 +
 .../devicetree/bindings/mailbox/apple,mailbox.yaml |    3 +
 .../devicetree/bindings/nvme/apple,nvme-ans.yaml   |    7 +-
 .../devicetree/bindings/pci/apple,pcie.yaml        |    6 +
 .../devicetree/bindings/pinctrl/apple,pinctrl.yaml |    1 +
 .../bindings/power/apple,pmgr-pwrstate.yaml        |    2 +
 .../devicetree/bindings/pwm/apple,s5l-fpwm.yaml    |    2 +
 .../devicetree/bindings/spmi/apple,spmi.yaml       |    1 +
 arch/arm64/boot/dts/apple/Makefile                 |    9 +
 arch/arm64/boot/dts/apple/hwmon-common.dtsi        |   12 +-
 arch/arm64/boot/dts/apple/hwmon-fan-dual.dtsi      |    4 +-
 arch/arm64/boot/dts/apple/hwmon-fan.dtsi           |    2 +-
 arch/arm64/boot/dts/apple/hwmon-laptop.dtsi        |   12 +-
 arch/arm64/boot/dts/apple/hwmon-mini.dtsi          |    2 +-
 arch/arm64/boot/dts/apple/t6002-j375d.dts          |    4 -
 arch/arm64/boot/dts/apple/t600x-dieX.dtsi          |    8 +-
 arch/arm64/boot/dts/apple/t600x-j314-j316.dtsi     |    4 -
 arch/arm64/boot/dts/apple/t600x-j375.dtsi          |    4 -
 arch/arm64/boot/dts/apple/t600x-pmgr.dtsi          |   46 +-
 arch/arm64/boot/dts/apple/t6022-j180d.dts          |    8 -
 arch/arm64/boot/dts/apple/t6022-j475d.dts          |    4 -
 arch/arm64/boot/dts/apple/t6022.dtsi               |    8 +-
 arch/arm64/boot/dts/apple/t602x-dieX.dtsi          |    8 +-
 arch/arm64/boot/dts/apple/t602x-pmgr.dtsi          |   74 +-
 arch/arm64/boot/dts/apple/t6030-j514s.dts          |    8 +
 arch/arm64/boot/dts/apple/t6030-j516s.dts          |    8 +
 arch/arm64/boot/dts/apple/t6030-pmgr.dtsi          |   20 +-
 arch/arm64/boot/dts/apple/t6030.dtsi               |  435 ++++
 arch/arm64/boot/dts/apple/t6031-base.dtsi          |  215 ++
 arch/arm64/boot/dts/apple/t6031-die0.dtsi          |  157 ++
 arch/arm64/boot/dts/apple/t6031-dieX.dtsi          |   21 +
 arch/arm64/boot/dts/apple/t6031-gpio-pins.dtsi     |    9 +
 arch/arm64/boot/dts/apple/t6031-j514c.dts          |    8 +
 arch/arm64/boot/dts/apple/t6031-j516c.dts          |    8 +
 arch/arm64/boot/dts/apple/t6031-nvme.dtsi          |   46 +
 arch/arm64/boot/dts/apple/t6031-pmgr.dtsi          |  156 +-
 arch/arm64/boot/dts/apple/t6031.dtsi               |    2 +
 arch/arm64/boot/dts/apple/t6032-j575d.dts          |   72 +
 arch/arm64/boot/dts/apple/t6032.dtsi               |   51 +-
 arch/arm64/boot/dts/apple/t6034-j514m.dts          |    8 +
 arch/arm64/boot/dts/apple/t6034-j516m.dts          |    8 +
 arch/arm64/boot/dts/apple/t603x-j514-j516.dtsi     |   41 +
 arch/arm64/boot/dts/apple/t6040-j614s.dts          |   24 +
 arch/arm64/boot/dts/apple/t6040-j616s.dts          |   24 +
 arch/arm64/boot/dts/apple/t6040-j773s.dts          |   28 +
 arch/arm64/boot/dts/apple/t6040.dtsi               |   65 +
 arch/arm64/boot/dts/apple/t6041-j575c.dts          |   22 +
 arch/arm64/boot/dts/apple/t6041-j614c.dts          |   18 +
 arch/arm64/boot/dts/apple/t6041-j616c.dts          |   18 +
 arch/arm64/boot/dts/apple/t6041-pmgr.dtsi          | 2297 ++++++++++++++++++++
 arch/arm64/boot/dts/apple/t6041.dtsi               |  713 ++++++
 arch/arm64/boot/dts/apple/t604x-j575-j773.dtsi     |   47 +
 arch/arm64/boot/dts/apple/t604x-j614-j616.dtsi     |   65 +
 arch/arm64/boot/dts/apple/t8103-j293.dts           |    8 -
 arch/arm64/boot/dts/apple/t8103-jxxx.dtsi          |    2 -
 arch/arm64/boot/dts/apple/t8103-pmgr.dtsi          |    4 +-
 arch/arm64/boot/dts/apple/t8103.dtsi               |    6 +
 arch/arm64/boot/dts/apple/t8112-j493.dts           |    1 -
 arch/arm64/boot/dts/apple/t8112-jxxx.dtsi          |    2 -
 arch/arm64/boot/dts/apple/t8112-pmgr.dtsi          |    2 +-
 arch/arm64/boot/dts/apple/t8112.dtsi               |    6 +
 arch/arm64/boot/dts/apple/t8122-j433.dts           |   28 +
 arch/arm64/boot/dts/apple/t8122-j434.dts           |   38 +
 arch/arm64/boot/dts/apple/t8122-j504.dts           |   26 +
 arch/arm64/boot/dts/apple/t8122-j613.dts           |    8 +
 arch/arm64/boot/dts/apple/t8122-j615.dts           |    8 +
 arch/arm64/boot/dts/apple/t8122-jxxx.dtsi          |   29 +-
 arch/arm64/boot/dts/apple/t8122-pmgr.dtsi          |    2 +-
 arch/arm64/boot/dts/apple/t8122.dtsi               |  527 +++++
 arch/arm64/boot/dts/apple/t8132-j604.dts           |    3 +-
 arch/arm64/boot/dts/apple/t8132-j623.dts           |    2 +-
 arch/arm64/boot/dts/apple/t8132-j624.dts           |    2 +-
 arch/arm64/boot/dts/apple/t8132-j713.dts           |    3 +-
 arch/arm64/boot/dts/apple/t8132-j715.dts           |    3 +-
 arch/arm64/boot/dts/apple/t8132-j773g.dts          |    2 +-
 arch/arm64/boot/dts/apple/t8132-jxxx.dtsi          |   21 +-
 arch/arm64/boot/dts/apple/t8132.dtsi               |  157 +-
 arch/arm64/boot/dts/apple/t8140-j700.dts           |    4 +-
 arch/arm64/boot/dts/apple/t8140.dtsi               |  182 +-
 arch/arm64/boot/dts/apple/t8142-j704.dts           |   36 +
 arch/arm64/boot/dts/apple/t8142-j813.dts           |   36 +
 arch/arm64/boot/dts/apple/t8142-j815.dts           |   36 +
 arch/arm64/boot/dts/apple/t8142-jxxx.dtsi          |   50 +
 arch/arm64/boot/dts/apple/t8142-pmgr.dtsi          | 1131 ++++++++++
 arch/arm64/boot/dts/apple/t8142.dtsi               |  512 +++++
 92 files changed, 7459 insertions(+), 312 deletions(-)
 create mode 100644 arch/arm64/boot/dts/apple/t6031-nvme.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t6040-j614s.dts
 create mode 100644 arch/arm64/boot/dts/apple/t6040-j616s.dts
 create mode 100644 arch/arm64/boot/dts/apple/t6040-j773s.dts
 create mode 100644 arch/arm64/boot/dts/apple/t6040.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t6041-j575c.dts
 create mode 100644 arch/arm64/boot/dts/apple/t6041-j614c.dts
 create mode 100644 arch/arm64/boot/dts/apple/t6041-j616c.dts
 create mode 100644 arch/arm64/boot/dts/apple/t6041-pmgr.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t6041.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t604x-j575-j773.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t604x-j614-j616.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t8142-j704.dts
 create mode 100644 arch/arm64/boot/dts/apple/t8142-j813.dts
 create mode 100644 arch/arm64/boot/dts/apple/t8142-j815.dts
 create mode 100644 arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t8142-pmgr.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t8142.dtsi
