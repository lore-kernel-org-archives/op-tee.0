Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139CF606A31D
	for <op-tee@archiver.kernel.org>; Thu, 17 Dec 2026 09:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=SNqFTur8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GBHs325E
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 654A350387
	for <op-tee@archiver.kernel.org>; Thu, 17 Dec 2026 09:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797500916;
	bh=BgFCTBuwseUKFk8bCrreqIQOrJsgNcJeYw+49qovvCM=;
	h=Subject:Date:To:CC:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From:Reply-To:From;
	b=SNqFTur8BFpIh2Z/QYlfMu+zhdxS7qP7K2isNqhqS/qUFF6AXS7/n17rdDK3j1L+E
	 t2KCTm5oWgJKiAvmNo2/AcoOKmDKzw3hKEJ0zQbfrcz8bxd+mlhpYTaa/nQxhlsqBf
	 peQlza+FZppMEmyqAwfTqkSlxVIXUCZ/KI7BL/f0TAQQSOjD1Y9viWRZhsw6CrRJx7
	 qBvlPp7xtgmuwQ3ODHhgb0vsoiW1IUEGfFMbcBcu/ba3Tku6NHN9ycuXBEjEn8hKyq
	 3Rnm1qXrBoJKcHyRb0CWiAMyvxcn3f18xkmPo43+YtEq6r25mIx0N64AyGzDIAy48Y
	 5t5AngwnLEzvQ==
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id E1D8643160
	for <op-tee@lists.trustedfirmware.org>; Thu, 17 Dec 2026 09:48:29 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GBHs325E;
	dkim-atps=neutral
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id EB47AC072A0;
	Thu, 17 Dec 2026 09:48:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 70D8A604ED;
	Thu, 17 Dec 2026 09:48:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 600A9103C1C52;
	Thu, 17 Dec 2026 10:48:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797500907; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=I9aGSGin+IT+OR0OMtPuLH53AUtav5y83RAPMAhGZrw=;
	b=GBHs325Eg7hBDi05iAgBIVul9NesuYbRwHysOSWZkPpLVFYkX9gtURvdzO1T76zxJnJIwn
	USaWN4Vh5G0+e5nMMphQflnln2eA7bAI3gPbYTdNXuIOqjVocUjHK/iSCXg3pRngcf+5ze
	oVWc7biBDIMIq45vr56fo4OkWqYDYErgXZ/lDn1YkLyEKgxm8Hi6mYto0u42reFkmxHOG5
	wjihzJLEno1I/8O7rSHqeWZDx1PW6HzRgGNZ3qaFCHx+JWzXpRUbzVOz/QGg5jvo96P5Z+
	mcOZOBZXaxhdlKWIIF/WDwBp5B4gYCz5DIN1MxW6Vr1ukbVsJZdRaZFXBvIAsA==
Subject: [PATCH 0/2] arm: mach-k3: am62px: support reading bootmode for non
 SPL
Date: Thu, 17 Dec 2026 10:48:12 +0100
Message-Id: <20261217-bootmode-am62p-v1-0-8e128857f49f@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDXRRqpxFbEY7WAkVFpEIu6uW
 L7F/xdECkwR6uyCQAdH9kuCzDOwIy4DCXbJoAqlpZKV6LzfZu9I4KzVKqwz0qAr+xIRUrQG6vn
 8hk37O+7dRHZ7L3DfDw3aGZlyAAAA
X-Change-ID: 20261217-bootmode-am62p-cd818ad4f4aa
To: Etienne Carriere <etienne.carriere@st.com>,
 u-boot@lists.u-boot-project.org, op-tee@lists.trustedfirmware.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=946;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=BgFCTBuwseUKFk8bCrreqIQOrJsgNcJeYw+49qovvCM=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrI6/g+Bj2SkR+ofLMVgR+iWk7N2G1LvjULqRUc
 Ep3HDux+/6JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayOv4AAKCRDRgEFAKaOo
 NjK2EACpmb68rXAkY2so0iomLAdNDS03mV4XTAyTWsOXJPW0q30ApbKcLwVHSXiM+UjIa6Ebs/O
 2Ckv+MYop7NghSnibnv9uqxw9mUgEc2XzAuxvp7pAPdFcSKhlMt6gp0PA9iYtp2313yHA7z1HVa
 rx3yAaBS1makI96ht0sZVrdbYE5bETFI0Qke0bdZ27X9wv3agQ61ekCtcEa81SREKBcglOnY9oU
 dAkDhtarA6JUyTMjX4ZGmokCW/HQqU3dTI9iMPWr0qJ94YyQwbOHw18M1TqED9uZD2vRY6v9MBO
 qZSa6HlB82lxZ1ABwNaCafA+7UR9e9W/IqWsXUex+/AvQOlc1sTKF58Z5i4RZpFPL4h4rWEEL3s
 zxMe4medI7DzCSFPrfsKu8BcCFbewq15fJuVg91TfVAor66+2EszuoYP0eyPYyIvYZO+2YLBTTv
 TilXnE9tDdhukpy5+Lzad1SasgXaXpmuS8wXi7Txvvl07LpwAOP3OozYVzwVS4GGgYL3drr2ND2
 LjNTkikqM3KiXcfpzWMmEHpjDV+Ithd5AxZ5Ik6u8PYHyXNBT6eJsTYSwRh6mb/nHWk4sb77OJ0
 nbhxLs22bp9XGD314/0N1aorbupeQLsBq3QSfm54vVHwj10zvj6R8wy8SiXpACSEjP+qOhLbyi4
 x3LyqtQVUC24oNQ==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-2.08 / 15.00];
	BAYES_HAM(-2.58)[98.11%];
	SUSPICIOUS_RECIPS(1.50)[];
	DMARC_POLICY_ALLOW(-0.50)[bootlin.com,reject];
	R_SPF_ALLOW(-0.20)[+ip4:185.171.202.116];
	R_DKIM_ALLOW(-0.20)[bootlin.com:s=dkim];
	MIME_GOOD(-0.10)[text/plain];
	NEURAL_HAM(-0.00)[-0.998];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:212815, ipnet:185.171.202.0/24, country:FR];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[13];
	MIME_TRACE(0.00)[0:+];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[bootlin.com,ti.com,konsulko.com,linaro.org,gmail.com,kernel.org,arm.com,baylibre.com];
	RCVD_COUNT_THREE(0.00)[3];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DNSWL_BLOCKED(0.00)[212.83.139.233:received];
	ALIAS_RESOLVED(0.00)[];
	DKIM_TRACE(0.00)[bootlin.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: E1D8643160
X-Spamd-Bar: --
Message-ID-Hash: 5WU57TE6NCQ23YIB7ERWTL3BHKHQ5CSQ
X-Message-ID-Hash: 5WU57TE6NCQ23YIB7ERWTL3BHKHQ5CSQ
X-MailFrom: antonin.godard@bootlin.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Vignesh Raghavendra <vigneshr@ti.com>, Bryan Brattlof <bb@ti.com>, Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Joakim Bech <joakim.bech@gmail.com>, Jens Wiklander <jenswi@kernel.org>, Jerome Forissier <jerome.forissier@arm.com>, Markus Schneider-Pargmann <msp@baylibre.com>, Antonin Godard <antonin.godard@bootlin.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/5WU57TE6NCQ23YIB7ERWTL3BHKHQ5CSQ/>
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

This series replicates what is done for the AM62 and AM62A SoCs to copy
the bootindex to OCRAM (patch 1/2) and provide a way for non SPL builds
to obtain the boot mode information (patch 2/2). For example, this is
useful for U-Boot on A53 to know where to store the environment
depending on its current boot mode (eMMC/SD/...).

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Antonin Godard (2):
      arm: mach-k3: am62px: copy bootindex to OCRAM for main domain SPL
      arm: mach-k3: am62px: provide a way to obtain boot device for non SPLs

 arch/arm/mach-k3/am62px/Makefile      |   1 +
 arch/arm/mach-k3/am62px/am62p5_init.c | 107 ++++------------------------------
 arch/arm/mach-k3/am62px/boot.c        | 106 +++++++++++++++++++++++++++++++++
 3 files changed, 117 insertions(+), 97 deletions(-)
---
base-commit: b931b651a1f0af844c8045fb6eb35c8e34c04630
change-id: 20261217-bootmode-am62p-cd818ad4f4aa

