Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8F8606A31F
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=Wb+9isyg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=hM1aeYvV
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id C3B815037E
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:02:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1798534932;
	bh=gCcOeR8YxrElaPsCeCBCTybYnDhUop2j9jhs8nsTPY4=;
	h=Date:Subject:References:In-Reply-To:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=Wb+9isygSr1Qq93/0Je93LBSWxUyMkpH5LYIlRpKqd1gzFD3DgDaIAal6Evb1/sFA
	 2bRJA6uOQNdIIatfyjiE6ckrpcOfCR+fsJTk4CT2gioOHqw8HKSf8qfZHS2axdRxrO
	 G1DshKqXFFytYPwZhcdZkyYjcgJaqTzpZhMLbGn3RBfULVWNnewY6efZyVdOPzRC4T
	 nyMsCpGnZ7HlSpBWSWocxP0Hz+FVjQKs/DjnasMnAnaShd7Fuw51yiSzR3yqtty3SF
	 XMx6JicgobkgoeCZJj6U2/6IWVl0pwE1Bzh82zgevvHFEY0Szs50ZmPB89GKU1d//V
	 mcbAtQAiuPuQQ==
Received: from mx5.sberdevices.ru (mx5.sberdevices.ru [95.181.183.35])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 1B0E9454CF
	for <op-tee@lists.trustedfirmware.org>; Thu, 24 Dec 2026 09:02:31 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=hM1aeYvV;
	dkim-atps=neutral
Received: from p-antispam-ksmg-gc-msk01.sberdevices.ru (localhost [127.0.0.1])
	by mx5.sberdevices.ru (Postfix) with ESMTP id B87F6240056;
	Thu, 24 Dec 2026 12:02:29 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx5.sberdevices.ru B87F6240056
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salutedevices.com;
	s=post; t=1798102949;
	bh=0YnmLWpz5vNYBn582NYYilh7WNeDqO1ycTVNtm8S/8w=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:To:From;
	b=hM1aeYvVGE3ZVitT8hWz7D+mGsF7yxKqnaULwErbPEiD67xox+EdxzkVZ6OmI/F++
	 +0bWwvzYW09A1z7iY8FawUSSz2EuwTzDmxEf242MoDU7ZbZIuDQuXit4wdq/LGu1Zx
	 qnGvfAxtr7ZN5uckl3D0MadA+MhyK1grTpvE+KnlHOSZBQZE+BiP3GgGdFPXHbekIw
	 geF5kbwaOUw2xiKI9io5ySucJiJB3XmhH3uGib07cicP0/uQZs4pj5jzlHfB2nTM4J
	 JKYrgYNbynVuYfxt+iPxdLYidV7o80TNp+z1ymPEAKy0h2Dv/u0UAwfxwCjXnd5C//
	 8CRnflxggUu6Q==
Received: from smtp.sberdevices.ru (p-exch-cas-s-m2.sberdevices.ru [172.16.210.3])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "*.sberdevices.ru", Issuer "Russian Trusted Sub CA" (not verified))
	by mx5.sberdevices.ru (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 12:02:29 +0300 (MSK)
Date: Thu, 24 Dec 2026 11:53:11 +0300
Subject: [PATCH 6/6] optee: stop publishing a new supplicant context after
 shutdown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261224-optee_fix_reboot_hangs-v1-6-f6445b1e28bb@salutedevices.com>
References: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
In-Reply-To: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
To: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>
X-Mailer: b4 0.14.2
X-ClientProxiedBy: p-exch-cas-s-m2.sberdevices.ru (172.16.210.3) To
 p-exch-cas-s-m2.sberdevices.ru (172.16.210.3)
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: eabachinin@salutedevices.com
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555, {diag_burst_silent}, {Tracking_from_domain_doesnt_match_to}, d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;smtp.sberdevices.ru:5.0.1,7.1.1;salutedevices.com:7.1.1;127.0.0.199:7.1.2, {Tracking_test_seen_ips_negative}, {Tracking_test_seen_urls_domains_negative}, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208754 [Dec 24 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.1.8310, bases: 2026/12/24 08:02:00 #29043616
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-KATA-Status: Not Scanned
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 5
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-4.00 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	DMARC_POLICY_ALLOW(-0.50)[salutedevices.com,quarantine];
	R_DKIM_ALLOW(-0.20)[salutedevices.com:s=post];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:210756, ipnet:95.181.183.0/24, country:RU];
	RCPT_COUNT_SEVEN(0.00)[8];
	MIME_TRACE(0.00)[0:+];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-0.998];
	HAS_XOIP(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[salutedevices.com,gmail.com,lists.trustedfirmware.org,vger.kernel.org,linuxtesting.org];
	SUSPICIOUS_AUTH_ORIGIN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[salutedevices.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 1B0E9454CF
X-Spamd-Bar: ----
X-MailFrom: eabachinin@salutedevices.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: 7ADMNGR2MV6SNFJNSICA43CK5KTZB4TG
X-Message-ID-Hash: 7ADMNGR2MV6SNFJNSICA43CK5KTZB4TG
X-Mailman-Approved-At: Tue, 29 Dec 2026 09:00:08 +0000
CC: kernel@salutedevices.com, evgen89bachinin@gmail.com, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, rulkc@linuxtesting.org, Evgeny Bachinin <eabachinin@salutedevices.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/7ADMNGR2MV6SNFJNSICA43CK5KTZB4TG/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Evgeny Bachinin via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Evgeny Bachinin <eabachinin@salutedevices.com>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch fixes racy publishing a new supplicant context between
optee_shutdown() and optee_open().

teedev_open() checks shutdown under teedev->mutex, then releases the
mutex before calling desc->ops->open(). optee_open() then takes
optee->supp.mutex and publishes optee->supp.ctx = ctx without
rechecking shutdown.

Race:
1. Thread A: teedev_open() passes the shutdown check,
             releases teedev->mutex.
2. Thread B: optee_shutdown() sets shutdown on both devices and calls
             optee_supp_release(), which drains requests and clears
	     supp->ctx.
3. Thread A: optee_open() acquires optee->supp.mutex, sees !supp->ctx,
             and installs the new context after shutdown cleanup.

Signed-off-by: Evgeny Bachinin <eabachinin@salutedevices.com>
---
 drivers/tee/optee/core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/tee/optee/core.c b/drivers/tee/optee/core.c
index a52c1f498b9966532cbd1a37b37f5542ac57cb78..27ea36cd92e5090083807d509a6e161c1abb99e4 100644
--- a/drivers/tee/optee/core.c
+++ b/drivers/tee/optee/core.c
@@ -133,6 +133,11 @@ int optee_open(struct tee_context *ctx, bool cap_memref_null)
 		bool busy = true;
 
 		mutex_lock(&optee->supp.mutex);
+		if (READ_ONCE(teedev->shutdown)) {
+			mutex_unlock(&optee->supp.mutex);
+			kfree(ctxdata);
+			return -ENODEV;
+		}
 		if (!optee->supp.ctx) {
 			busy = false;
 			optee->supp.ctx = ctx;

-- 
2.34.1

