Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D237E606A32F
	for <op-tee@archiver.kernel.org>; Thu, 17 Dec 2026 09:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=s4Qi80HN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=R87Rc5P4
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 37BE950364
	for <op-tee@archiver.kernel.org>; Thu, 17 Dec 2026 09:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797500978;
	bh=IrfbeqFnyQpW6nAVveNXcsqVjUCSfjex69vzX/1NvbU=;
	h=Date:Subject:References:In-Reply-To:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=s4Qi80HNn2G4Vp2vwtB4+/kilyadV18xCIrvMXG8HGkRy4RT134Jqna3gX1pd3jDf
	 lvXEDee9e/vEcaq7neu7vjgYv6lOP8nt75I7lZYKbkIk5XlZRSyugmSfuGWrwPqwiP
	 xgHt40bpVGPuu10Ne1j0pd5vLOBxUyzgDU3NCyy/Pyd4wKad5WuwWxVvSnZueuGNUI
	 xuPD3fXSQxKVXGMiAQA+e52q0kHzaH56LfOROADVbUgyTf5SDAMcIjapybWS/DwBeb
	 Y8YwHyRudPJ+rhs1COW7C/3Abe6lGlId/xti7sS/5SzaTMKj5yT9Ahel/DbeJI2uFy
	 YRB9CJ42SaKgw==
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id CB01344FDC
	for <op-tee@lists.trustedfirmware.org>; Thu, 17 Dec 2026 09:48:33 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=R87Rc5P4;
	dkim-atps=neutral
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0A7154E41A04;
	Thu, 17 Dec 2026 09:48:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CE7C4604ED;
	Thu, 17 Dec 2026 09:48:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 98439103C1F92;
	Thu, 17 Dec 2026 10:48:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797500910; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WauxZbXYe10wVbhWLxGuyyvclGeshCpb69gZapM8AZk=;
	b=R87Rc5P4ThR9mOaZrHR8/Yz346xn6Cn+w2aRh9AognWsyspHXcWb+aC29+3Yk7C5vCwv/1
	CVI8c5VkM6Idd7S0Uf+9cL3WCEMfJF8u8GhXBrtRuLr+vVnQlSEZhJ1bJmlhDZtuhX914R
	lK7lNwgdf7ae7f/JoLCt7QCoIx4w5oAOvclx52p70NgVOHqqwOaXBp3N8G+qE6xDynSEgx
	JdMTst+04PocNwFxfXyndsrQKKLZLPJMlaKQ2BXD9evlMMzXnwQ2W/lm6xiF/yP7Y9rkwq
	IOlD0v4ahVDIulN+LHCioGrgARafng7WpxqiaISaYl/tnZaZDqK3N0kgSbLg8w==
Date: Thu, 17 Dec 2026 10:48:14 +0100
Subject: [PATCH 2/2] arm: mach-k3: am62px: provide a way to obtain boot
 device for non SPLs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-bootmode-am62p-v1-2-8e128857f49f@bootlin.com>
References: <20261217-bootmode-am62p-v1-0-8e128857f49f@bootlin.com>
In-Reply-To: <20261217-bootmode-am62p-v1-0-8e128857f49f@bootlin.com>
To: Etienne Carriere <etienne.carriere@st.com>,
 u-boot@lists.u-boot-project.org, op-tee@lists.trustedfirmware.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6958;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=IrfbeqFnyQpW6nAVveNXcsqVjUCSfjex69vzX/1NvbU=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrI6/hkoV/wNUvAB239kJDyCR6OdkKahuQe3hX/
 9ppFMlXunOJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayOv4QAKCRDRgEFAKaOo
 NvewEADN1fTTxNmAA9BKmsKxCaICqwGhsU9avw5X+QwwfFatdUgRuV3IN/FqvNLpiTC5KBGd4/A
 aQP2pW5AtuOXaixuxHRcRcAtqLeD8+Gkb5dVaa0noA+1+fyfP5YTlDhbcgd6FX5k3tui14xsnoo
 Oulh82Q6dEUDycsGqAj6E94nH37AXwa3ZXCeFpZuxNr+R1eicMoVsAB61L1y74W8vuCFZXyMLwn
 l6RQpn/qFVA3vRyZBF5FRnXdDB0KBSItdfjyXbqdqT7HF7bZyu+wE29CQbI54PCQwQmTP+RF7O5
 6kmjZBo/Zm821YORESCa9gIoJ1Q6giZ5s6Y2vHDeya9QQ8Y7ImC9KlDnP/CjJX3lLGGPEmqCwKR
 citWv7BU2zPWaWVx6WTm7a8u8K7FFCiR1+HQse+iF27xfU9kF7F6jSVaTfe4NSHa1lSl02tUd9h
 0AOF3XH1CGpfMewQoeHQNndJNad9Bg4RDbcrB157FPRc2QlCPMeSRvT0Zn4mUdCgaqPMSNHyOaP
 7yobfCemgJJnRZ16vIA9mjCDAFfrCNQE+XDFWoFBzjACL01R4vaeIid3UhjQz/fTqVPCdJRuiVA
 1U5Y8D+p7bKxJ697JQDet+BqxcQI79UpQ/Og/cYmSnONgSxfhnSmr+eqCnocQO60hlo9e/GtIYH
 IzazYYDKDN/PJ5w==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-2.50 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	DMARC_POLICY_ALLOW(-0.50)[bootlin.com,reject];
	R_DKIM_ALLOW(-0.20)[bootlin.com:s=dkim];
	R_SPF_ALLOW(-0.20)[+ip4:185.246.85.4:c];
	MIME_GOOD(-0.10)[text/plain];
	NEURAL_HAM(-0.00)[-0.998];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:21409, ipnet:185.246.84.0/22, country:FR];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[13];
	MIME_TRACE(0.00)[0:+];
	MID_RHS_MATCH_FROM(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[bootlin.com,ti.com,konsulko.com,linaro.org,gmail.com,kernel.org,arm.com,baylibre.com];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	DNSWL_BLOCKED(0.00)[212.83.139.233:received,185.246.85.4:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	DKIM_TRACE(0.00)[bootlin.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: CB01344FDC
X-Spamd-Bar: --
Message-ID-Hash: UKUI3DWPUZSIIKSHYOFFQW3UQ37YBJOB
X-Message-ID-Hash: UKUI3DWPUZSIIKSHYOFFQW3UQ37YBJOB
X-MailFrom: antonin.godard@bootlin.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Vignesh Raghavendra <vigneshr@ti.com>, Bryan Brattlof <bb@ti.com>, Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Joakim Bech <joakim.bech@gmail.com>, Jens Wiklander <jenswi@kernel.org>, Jerome Forissier <jerome.forissier@arm.com>, Markus Schneider-Pargmann <msp@baylibre.com>, Antonin Godard <antonin.godard@bootlin.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/UKUI3DWPUZSIIKSHYOFFQW3UQ37YBJOB/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Antonin Godard via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Antonin Godard <antonin.godard@bootlin.com>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Like 5c54452042ce ("arm: mach-k3: am62a7: Provide a way to obtain boot
device for non SPLs"), introduce get_boot_device() to obtain the
bootmode for non SPL builds, so U-Boot on A53 can know the device it is
booting from.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 arch/arm/mach-k3/am62px/Makefile      |   1 +
 arch/arm/mach-k3/am62px/am62p5_init.c |  99 +------------------------------
 arch/arm/mach-k3/am62px/boot.c        | 106 ++++++++++++++++++++++++++++++++++
 3 files changed, 109 insertions(+), 97 deletions(-)

diff --git a/arch/arm/mach-k3/am62px/Makefile b/arch/arm/mach-k3/am62px/Makefile
index 3165435f265..3536032a877 100644
--- a/arch/arm/mach-k3/am62px/Makefile
+++ b/arch/arm/mach-k3/am62px/Makefile
@@ -5,3 +5,4 @@
 
 obj-$(CONFIG_OF_SYSTEM_SETUP) += am62p5_fdt.o
 obj-$(CONFIG_XPL_BUILD) += am62p5_init.o
+obj-y += boot.o
diff --git a/arch/arm/mach-k3/am62px/am62p5_init.c b/arch/arm/mach-k3/am62px/am62p5_init.c
index 9c154a192b4..eae1a61665e 100644
--- a/arch/arm/mach-k3/am62px/am62p5_init.c
+++ b/arch/arm/mach-k3/am62px/am62p5_init.c
@@ -285,106 +285,11 @@ u32 spl_mmc_boot_mode(struct mmc *mmc, const u32 boot_device)
 	}
 }
 
-static u32 __get_backup_bootmedia(u32 devstat)
-{
-	u32 bkup_bootmode = (devstat & MAIN_DEVSTAT_BACKUP_BOOTMODE_MASK) >>
-				MAIN_DEVSTAT_BACKUP_BOOTMODE_SHIFT;
-	u32 bkup_bootmode_cfg =
-			(devstat & MAIN_DEVSTAT_BACKUP_BOOTMODE_CFG_MASK) >>
-				MAIN_DEVSTAT_BACKUP_BOOTMODE_CFG_SHIFT;
-
-	switch (bkup_bootmode) {
-	case BACKUP_BOOT_DEVICE_UART:
-		return BOOT_DEVICE_UART;
-
-	case BACKUP_BOOT_DEVICE_USB:
-		return BOOT_DEVICE_USB;
-
-	case BACKUP_BOOT_DEVICE_ETHERNET:
-		return BOOT_DEVICE_ETHERNET;
-
-	case BACKUP_BOOT_DEVICE_MMC:
-		if (bkup_bootmode_cfg)
-			return BOOT_DEVICE_MMC2;
-		return BOOT_DEVICE_MMC1;
-
-	case BACKUP_BOOT_DEVICE_SPI:
-		return BOOT_DEVICE_SPI;
-
-	case BACKUP_BOOT_DEVICE_I2C:
-		return BOOT_DEVICE_I2C;
-
-	case BACKUP_BOOT_DEVICE_DFU:
-		if (bkup_bootmode_cfg & MAIN_DEVSTAT_BACKUP_USB_MODE_MASK)
-			return BOOT_DEVICE_USB;
-		return BOOT_DEVICE_DFU;
-	};
-
-	return BOOT_DEVICE_RAM;
-}
-
-static u32 __get_primary_bootmedia(u32 devstat)
-{
-	u32 bootmode = (devstat & MAIN_DEVSTAT_PRIMARY_BOOTMODE_MASK) >>
-				MAIN_DEVSTAT_PRIMARY_BOOTMODE_SHIFT;
-	u32 bootmode_cfg = (devstat & MAIN_DEVSTAT_PRIMARY_BOOTMODE_CFG_MASK) >>
-				MAIN_DEVSTAT_PRIMARY_BOOTMODE_CFG_SHIFT;
-
-	switch (bootmode) {
-	case BOOT_DEVICE_OSPI:
-		fallthrough;
-	case BOOT_DEVICE_QSPI:
-		fallthrough;
-	case BOOT_DEVICE_XSPI:
-		fallthrough;
-	case BOOT_DEVICE_SPI:
-		return BOOT_DEVICE_SPI;
-
-	case BOOT_DEVICE_ETHERNET_RGMII:
-		fallthrough;
-	case BOOT_DEVICE_ETHERNET_RMII:
-		return BOOT_DEVICE_ETHERNET;
-
-	case BOOT_DEVICE_EMMC:
-		return BOOT_DEVICE_MMC1;
-
-	case BOOT_DEVICE_SPI_NAND:
-		return BOOT_DEVICE_SPINAND;
-
-	case BOOT_DEVICE_MMC:
-		if ((bootmode_cfg & MAIN_DEVSTAT_PRIMARY_MMC_PORT_MASK) >>
-				MAIN_DEVSTAT_PRIMARY_MMC_PORT_SHIFT)
-			return BOOT_DEVICE_MMC2;
-		return BOOT_DEVICE_MMC1;
-
-	case BOOT_DEVICE_DFU:
-		if ((bootmode_cfg & MAIN_DEVSTAT_PRIMARY_USB_MODE_MASK) >>
-		    MAIN_DEVSTAT_PRIMARY_USB_MODE_SHIFT)
-			return BOOT_DEVICE_USB;
-		return BOOT_DEVICE_DFU;
-
-	case BOOT_DEVICE_NOBOOT:
-		return BOOT_DEVICE_RAM;
-	}
-
-	return bootmode;
-}
-
 u32 spl_boot_device(void)
 {
-	u32 devstat = readl(CTRLMMR_MAIN_DEVSTAT);
-	u32 bootmedia;
-
 #if IS_ENABLED(CONFIG_SPL_OS_BOOT_SECURE) && !IS_ENABLED(CONFIG_ARM64)
 	return k3_r5_falcon_bootmode();
+#else
+	return get_boot_device();
 #endif
-
-	if (bootindex == K3_PRIMARY_BOOTMODE)
-		bootmedia = __get_primary_bootmedia(devstat);
-	else
-		bootmedia = __get_backup_bootmedia(devstat);
-
-	debug("am62px_init: %s: devstat = 0x%x bootmedia = 0x%x bootindex = %d\n",
-	      __func__, devstat, bootmedia, bootindex);
-	return bootmedia;
 }
diff --git a/arch/arm/mach-k3/am62px/boot.c b/arch/arm/mach-k3/am62px/boot.c
new file mode 100644
index 00000000000..645f36760e7
--- /dev/null
+++ b/arch/arm/mach-k3/am62px/boot.c
@@ -0,0 +1,106 @@
+// SPDX-License-Identifier: GPL-2.0+
+#include <asm/io.h>
+#include <asm/arch/hardware.h>
+#include <asm/arch/am62p_spl.h>
+
+static u32 __get_backup_bootmedia(u32 devstat)
+{
+	u32 bkup_bootmode = (devstat & MAIN_DEVSTAT_BACKUP_BOOTMODE_MASK) >>
+				MAIN_DEVSTAT_BACKUP_BOOTMODE_SHIFT;
+	u32 bkup_bootmode_cfg =
+			(devstat & MAIN_DEVSTAT_BACKUP_BOOTMODE_CFG_MASK) >>
+				MAIN_DEVSTAT_BACKUP_BOOTMODE_CFG_SHIFT;
+
+	switch (bkup_bootmode) {
+	case BACKUP_BOOT_DEVICE_UART:
+		return BOOT_DEVICE_UART;
+
+	case BACKUP_BOOT_DEVICE_USB:
+		return BOOT_DEVICE_USB;
+
+	case BACKUP_BOOT_DEVICE_ETHERNET:
+		return BOOT_DEVICE_ETHERNET;
+
+	case BACKUP_BOOT_DEVICE_MMC:
+		if (bkup_bootmode_cfg)
+			return BOOT_DEVICE_MMC2;
+		return BOOT_DEVICE_MMC1;
+
+	case BACKUP_BOOT_DEVICE_SPI:
+		return BOOT_DEVICE_SPI;
+
+	case BACKUP_BOOT_DEVICE_I2C:
+		return BOOT_DEVICE_I2C;
+
+	case BACKUP_BOOT_DEVICE_DFU:
+		if (bkup_bootmode_cfg & MAIN_DEVSTAT_BACKUP_USB_MODE_MASK)
+			return BOOT_DEVICE_USB;
+		return BOOT_DEVICE_DFU;
+	};
+
+	return BOOT_DEVICE_RAM;
+}
+
+static u32 __get_primary_bootmedia(u32 devstat)
+{
+	u32 bootmode = (devstat & MAIN_DEVSTAT_PRIMARY_BOOTMODE_MASK) >>
+				MAIN_DEVSTAT_PRIMARY_BOOTMODE_SHIFT;
+	u32 bootmode_cfg = (devstat & MAIN_DEVSTAT_PRIMARY_BOOTMODE_CFG_MASK) >>
+				MAIN_DEVSTAT_PRIMARY_BOOTMODE_CFG_SHIFT;
+
+	switch (bootmode) {
+	case BOOT_DEVICE_OSPI:
+		fallthrough;
+	case BOOT_DEVICE_QSPI:
+		fallthrough;
+	case BOOT_DEVICE_XSPI:
+		fallthrough;
+	case BOOT_DEVICE_SPI:
+		return BOOT_DEVICE_SPI;
+
+	case BOOT_DEVICE_ETHERNET_RGMII:
+		fallthrough;
+	case BOOT_DEVICE_ETHERNET_RMII:
+		return BOOT_DEVICE_ETHERNET;
+
+	case BOOT_DEVICE_EMMC:
+		return BOOT_DEVICE_MMC1;
+
+	case BOOT_DEVICE_SPI_NAND:
+		return BOOT_DEVICE_SPINAND;
+
+	case BOOT_DEVICE_MMC:
+		if ((bootmode_cfg & MAIN_DEVSTAT_PRIMARY_MMC_PORT_MASK) >>
+				MAIN_DEVSTAT_PRIMARY_MMC_PORT_SHIFT)
+			return BOOT_DEVICE_MMC2;
+		return BOOT_DEVICE_MMC1;
+
+	case BOOT_DEVICE_DFU:
+		if ((bootmode_cfg & MAIN_DEVSTAT_PRIMARY_USB_MODE_MASK) >>
+		    MAIN_DEVSTAT_PRIMARY_USB_MODE_SHIFT)
+			return BOOT_DEVICE_USB;
+		return BOOT_DEVICE_DFU;
+
+	case BOOT_DEVICE_NOBOOT:
+		return BOOT_DEVICE_RAM;
+	}
+
+	return bootmode;
+}
+
+u32 get_boot_device(void)
+{
+	u32 devstat = readl(CTRLMMR_MAIN_DEVSTAT);
+	u32 bootmode = *(u32 *)(K3_BOOT_PARAM_TABLE_INDEX_OCRAM);
+	u32 bootmedia;
+
+	if (bootmode == K3_PRIMARY_BOOTMODE)
+		bootmedia = __get_primary_bootmedia(devstat);
+	else
+		bootmedia = __get_backup_bootmedia(devstat);
+
+	debug("%s: devstat = 0x%x bootmedia = 0x%x bootmode = %d\n",
+	      __func__, devstat, bootmedia, bootmode);
+
+	return bootmedia;
+}

-- 
2.56.0

