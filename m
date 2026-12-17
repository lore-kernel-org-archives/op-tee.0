Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22644606A31D
	for <op-tee@archiver.kernel.org>; Thu, 17 Dec 2026 09:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=uwnOOAeE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TYv0N6F+
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 83F7150385
	for <op-tee@archiver.kernel.org>; Thu, 17 Dec 2026 09:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797500947;
	bh=7CTOzchUnF8TMH7y9EiM7xGv9DR52Uzho+Vwu8D0bS0=;
	h=Date:Subject:References:In-Reply-To:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=uwnOOAeE1dxuvmKZt5FqlN16TJ7Rxe1k4kpKwYOfDQoT+l/yNOZKLVLKeNaMLuDi3
	 StxZlyI7YQ8IeCp5fIHMHFEtgHOr9ZeSadTXTa2FZ3tNz34k7klw+59Fk9jkRuBu0h
	 ET/jhkp9DvyXxe/A9j+jx5p6ADZjCSmpQdAFYb0xDvzw/vZ2kEp36K6sww0NWJE/27
	 b3C0TEsGrM3jpKYnbJPrTWnL/VBVwgEhq6SKAflxndtJxi//PGqQPses4vmOQkROUV
	 /lUvyklGS2sazyE8pVFJ524y7MgvjJOT03iLOylBdXqg6/SfJLjvAUKXOkBu4yLsHw
	 XDjloTX9s4gaw==
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 6840944F30
	for <op-tee@lists.trustedfirmware.org>; Thu, 17 Dec 2026 09:48:32 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TYv0N6F+;
	dkim-atps=neutral
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 20A094E41A01;
	Thu, 17 Dec 2026 09:48:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E28D2604ED;
	Thu, 17 Dec 2026 09:48:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C0A19103C1F44;
	Thu, 17 Dec 2026 10:48:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797500909; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WUxMqn4Jbl9a5B/0tr6cUYX9F3LEBVkynwk5lgqTzFk=;
	b=TYv0N6F+WOJa8XFVEtavJ3ui/VnsWSx1f7tglTk3Yg02QquPtni7d6WJPJVVoZYcwHibLU
	p9WWEu+G/zVR8tX5y6/eG9U7cQ5ezadDOdccTf7/1b8o7FQXrp/9D7774f5USh0VkTJp6u
	hoEzCVLBZe9AHfbmYjw/wtBWIcMO2jUZEQxDIfrZk9/k2zHTcMJ+dFAG+q1WpAfqNK3ePg
	0L/uBmiQh53uJKfelS3xTBr1gtsHebvKsLO4WhVSLZCs0mEbwHbfHEstbPB7lwdmWIZKk4
	4Y91G3P29m9y8nzXfw9YMxQ7yRM4BTUXuvHOfHAa8SvyI+C1wSyvQdgNIGj8fQ==
Date: Thu, 17 Dec 2026 10:48:13 +0100
Subject: [PATCH 1/2] arm: mach-k3: am62px: copy bootindex to OCRAM for main
 domain SPL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-bootmode-am62p-v1-1-8e128857f49f@bootlin.com>
References: <20261217-bootmode-am62p-v1-0-8e128857f49f@bootlin.com>
In-Reply-To: <20261217-bootmode-am62p-v1-0-8e128857f49f@bootlin.com>
To: Etienne Carriere <etienne.carriere@st.com>,
 u-boot@lists.u-boot-project.org, op-tee@lists.trustedfirmware.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1040;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=7CTOzchUnF8TMH7y9EiM7xGv9DR52Uzho+Vwu8D0bS0=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrI6/gDyoLjKTPkTyua0i9afkXvH+NBNEXtkoxa
 PXOnR2IIKOJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayOv4AAKCRDRgEFAKaOo
 NjrmEAC8tdK5Fiis4wfARQrigboZe1Vh06Rn8RJiK3X4q96SfG3e5ufFQFBuSsjfte+Tj/wmrlH
 0GE+Zx2Lcja0EPROK25zPnbVk1pnsQKzuWGUpO3gpsQa5x4F1mxSmd3eHDsTyobP73LogX6h/8Y
 jRlHi+wy1stU2jD/A8blUwBVEoOSNtz978OKQzREd9hnduc52sESzDAhe82KEGmoxRqvi40Qj4I
 JRDMF+wmiR49QLkkLGvPm2Old8qdjQhYaJOBPB5DMcMEGJi8kBlDvCKgeFxRHAfRUcOmY36LABt
 jS9Ei3FM1LN/oFCRG0uzEKbPeb0SSF4+ZOMqr3kWMQZw6LYm1X1bo979PxUV4qpvJ/vFN+TQ3Ws
 Ym02/sItBlkqycddOMaiSZMqa4vSgZT7XztvmIdJSB77GDUD8StQhQWjdxuzD+hNAZQgMw2Gstj
 EG5WPRixp1QcbYkSG517MMYif5nv7Q4p0ZIc5Vo1ik30gEHalLghpawbWCr+RdGWPPT8TL+01Zm
 Y/UgKJeEEJKMWo6LeAF+oEGfSdg9u4bh0pGWYzBrKBNTzdB2we1pfUWEA+U6Aut2Ce1LSgdtuAX
 TDpqhbYCB4NL43+iZgrnu+Etb3RBNP3ve86WPbxxU0ijy06uRzwQByB3zLuZd0ZiytSGKjhDpE4
 LddkUXN2PJkj7BA==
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
X-Rspamd-Queue-Id: 6840944F30
X-Spamd-Bar: --
Message-ID-Hash: Q4QMATLNBQQVOF6T62A6HVEBUIZFWHTH
X-Message-ID-Hash: Q4QMATLNBQQVOF6T62A6HVEBUIZFWHTH
X-MailFrom: antonin.godard@bootlin.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Vignesh Raghavendra <vigneshr@ti.com>, Bryan Brattlof <bb@ti.com>, Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Joakim Bech <joakim.bech@gmail.com>, Jens Wiklander <jenswi@kernel.org>, Jerome Forissier <jerome.forissier@arm.com>, Markus Schneider-Pargmann <msp@baylibre.com>, Antonin Godard <antonin.godard@bootlin.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/Q4QMATLNBQQVOF6T62A6HVEBUIZFWHTH/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Antonin Godard via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Antonin Godard <antonin.godard@bootlin.com>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Similarly to the AM62 and AM62A SoCs, relocate boot information to OCRAM
so the next bootloader stages can access primary/backup boot mode
information.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 arch/arm/mach-k3/am62px/am62p5_init.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm/mach-k3/am62px/am62p5_init.c b/arch/arm/mach-k3/am62px/am62p5_init.c
index e78b62657bb..9c154a192b4 100644
--- a/arch/arm/mach-k3/am62px/am62p5_init.c
+++ b/arch/arm/mach-k3/am62px/am62p5_init.c
@@ -188,6 +188,14 @@ void board_init_f(ulong dummy)
 				   ARRAY_SIZE(cbass_main_fwls));
 	}
 
+	/*
+	 * Relocate boot information to OCRAM (after TIFS has opened this
+	 * region for us) so the next bootloader stages can keep access to
+	 * primary vs backup bootmodes.
+	 */
+	if (IS_ENABLED(CONFIG_CPU_V7R))
+		writel(bootindex, K3_BOOT_PARAM_TABLE_INDEX_OCRAM);
+
 	/*
 	 * Force probe of clk_k3 driver here to ensure basic default clock
 	 * configuration is always done.

-- 
2.56.0

