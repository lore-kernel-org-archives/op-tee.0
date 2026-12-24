Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E52606A31F
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=XEs3/cMZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=GdJp0I34
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id F1BE650385
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1798534874;
	bh=VjYTuyfF6W7AP+CIaAH6RZ+XXH6jge5BRUKsSI1HmqQ=;
	h=Date:Subject:References:In-Reply-To:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=XEs3/cMZxfOKpyevvQYVUO2wgnTWBkKO8d/ISkWZfGywRxbY1jQrCkBlvMNdUEnEk
	 3I5wvmTEgspoUdJ6DOK7u0PIZoWSzRHQvzZF3Vbbbf9hpfPiNw3OowaxnEaS2iOnLL
	 OTVpVcCzzh8GXc/KQ+EscGmajKO6iezMvDDdHxfznRZHQknJVhfwCbKpwUz9kXsrhp
	 xstrDJsoWai35dB+J5iawPhaboYFDY/h5Nivnitf44IllYFTDSW3QzIG8uSsmm8BIZ
	 yRpQbRwD9EyPD5N9OecjLZbGo+Ud0vIu5iJkkJcapjzqJekvSULlGDlG+wnuixkK1H
	 NVywYCTSuE+JA==
Received: from mx5.sberdevices.ru (mx5.sberdevices.ru [95.181.183.35])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id C93DC454C6
	for <op-tee@lists.trustedfirmware.org>; Thu, 24 Dec 2026 09:02:29 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=GdJp0I34;
	dkim-atps=neutral
Received: from p-antispam-ksmg-gc-msk01.sberdevices.ru (localhost [127.0.0.1])
	by mx5.sberdevices.ru (Postfix) with ESMTP id 6CBF8240051;
	Thu, 24 Dec 2026 12:02:28 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx5.sberdevices.ru 6CBF8240051
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salutedevices.com;
	s=post; t=1798102948;
	bh=EOWgoBKXu+w7PXBTzO1WX4bcEz1TW89XE+5F2qzf6pA=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:To:From;
	b=GdJp0I341pEGeBqqxs1g+KClCgGGYopsUPrDdl8Jpo2WTmVXAmM1LW9pq1LEC255Z
	 Ds9x1t8XO8CiydIPMYdRSCNLSapxz92C7EZSaxoy5n5l1G0Iv+lN47kvec8HXwK7qg
	 3Dc2hWEr6rDMYyr66npJ3jgkamsVyNnKvkW+yi2D2tz1J1c+qmhhtPdC3HUbwvd+ZI
	 hqv5FGoEwqxjET8pN5OF/D/O5qbg6lZ2r3LLLsg7PuqOgGFeRKJ7waFVYCs30fjP0H
	 nIn5sSc12J9cz5iuu0nO7A7/GKadSgTT7X3NHez7XL6VMLgR/F6RLnSkCLrexkJyEJ
	 7508g13MVMb+Q==
Received: from smtp.sberdevices.ru (p-exch-cas-s-m2.sberdevices.ru [172.16.210.3])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "*.sberdevices.ru", Issuer "Russian Trusted Sub CA" (not verified))
	by mx5.sberdevices.ru (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 12:02:28 +0300 (MSK)
Date: Thu, 24 Dec 2026 11:53:07 +0300
Subject: [PATCH 2/6] tee_core: allow userland clients to be non-block,
 satisfying GP spec
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261224-optee_fix_reboot_hangs-v1-2-f6445b1e28bb@salutedevices.com>
References: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
In-Reply-To: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
To: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>
X-Mailer: b4 0.14.2
X-ClientProxiedBy: p-exch-cas-s-m2.sberdevices.ru (172.16.210.3) To
 p-exch-cas-s-m2.sberdevices.ru (172.16.210.3)
X-KSMG-AntiPhishing: NotDetected, bases: 2026/12/24 08:56:00
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: eabachinin@salutedevices.com
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555, {Tracking_uf_ne_domains}, {Tracking_from_domain_doesnt_match_to}, d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;smtp.sberdevices.ru:5.0.1,7.1.1;salutedevices.com:7.1.1;github.com:7.1.1;127.0.0.199:7.1.2, {Tracking_test_seen_ips_negative}, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208754 [Dec 24 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.1.8310, bases: 2026/12/24 08:02:00 #29043616
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-KATA-Status: Not Scanned
X-KSMG-LinksScanning: NotDetected, bases: 2026/12/24 08:24:00
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 5
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-4.00 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	DMARC_POLICY_ALLOW(-0.50)[salutedevices.com,quarantine];
	R_SPF_ALLOW(-0.20)[+mx];
	R_DKIM_ALLOW(-0.20)[salutedevices.com:s=post];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	FREEMAIL_CC(0.00)[salutedevices.com,gmail.com,lists.trustedfirmware.org,vger.kernel.org,linuxtesting.org];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:210756, ipnet:95.181.183.0/24, country:RU];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	SUSPICIOUS_AUTH_ORIGIN(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	HAS_XOIP(0.00)[];
	DKIM_TRACE(0.00)[salutedevices.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: C93DC454C6
X-Spamd-Bar: ----
X-MailFrom: eabachinin@salutedevices.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: 7VAUTMBXD36LEP5K4N5FFKTVVLIITEE6
X-Message-ID-Hash: 7VAUTMBXD36LEP5K4N5FFKTVVLIITEE6
X-Mailman-Approved-At: Tue, 29 Dec 2026 09:00:08 +0000
CC: kernel@salutedevices.com, evgen89bachinin@gmail.com, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, rulkc@linuxtesting.org, Evgeny Bachinin <eabachinin@salutedevices.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/7VAUTMBXD36LEP5K4N5FFKTVVLIITEE6/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Evgeny Bachinin via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Evgeny Bachinin <eabachinin@salutedevices.com>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch is about the case when tee-supplicant is absent, i.e. killed or
exited. In such case the behavior was to infinitely wait the appearance
of tee-supplicant [1], that contradicts GlobalPlatform TEE
specifications.

See how simple reproducer #1 leads to the permanent hang of
optee_shutdown() during device reboot.

This patch alone solves issues, disclosed by reproducer #1 and #2 for
GP-compliant Client Applications (supp_nowait=true). To solve the issue
in backward-compatible manner, the patch links the value of supp_nowait
with O_NONBLOCK flag for device file, opened by CA.

Links:
[1] https://github.com/OP-TEE/optee_client/issues/382#issuecomment-2137925615

Signed-off-by: Evgeny Bachinin <eabachinin@salutedevices.com>
---

=== Reproducer #1

1) kill tee-supplicant and do not restart it

$ adb shell pkill -9 tee-supplicant
[T74] tee_release: tee_fops.release()->tee_release(/dev/teepriv0): \
      tee-supplicant (pid:74, state:R) ctx=00000000f3c4fe66 {.refcnt:1}

[T74] teedev_close_context: tee_release()->teedev_close_context(): \
      tee-supplicant (pid:74) ctx=00000000f3c4fe66 {.refcnt:1} \
      ctx->releasing:0
[T74] optee: optee_supp_ops.release()->optee_release_supp(): \
      ctx=00000000f3c4fe66 {.refcnt:0}

2) run your CA

$ adb shell client_application
< ... hang ... >
[T345] handle_rpc_supp_cmd()->optee_supp_thrd_req(): client_application\
       (pid:345) ctx=00000000861ba0ea --> if (!supp->ctx (1) && \
       ctx->supp_nowait (0)) { TEEC_ERROR_COMMUNICATION }
[T345] handle_rpc_supp_cmd()->optee_supp_thrd_req(): client_application\
       (pid:345) ctx=00000000861ba0ea complete(@ffff0000025ea5f0)
[T345] handle_rpc_supp_cmd()->optee_supp_thrd_req(): client_application\
       (pid:345) ctx=00000000861ba0ea Calling \
       wait_for_completion_killable(@ffff0000030670f0)

3) Forcibly reboot device

> busybox reboot -f
[T347] optee: platform_driver optee_driver.shutdown()->optee_shutdown():
[T347] __optee_disable_shm_cache()->optee_cq_wait_for_completion(): \
       busybox (pid:347) Calling wait_for_completion(@ffff800080dfb7c0)
< ... hang ... >

[T28] INFO: task busybox:347 blocked for more than 120 seconds.
[T28]    Tainted: G          O        6.16.12-gbb7d6d130d52-kernel #1
[T28] task:busybox  state:D stack:0  pid:347 tgid:347 ppid:83
[T28] Call trace:
[T28]  __switch_to+0xe4/0x1a0 (T)
[T28]  __schedule+0x35c/0x7f0
[T28]  schedule+0x34/0xf0
[T28]  schedule_timeout+0xd4/0x110
[T28]  wait_for_completion+0x78/0x190
[T28]  optee_cq_wait_for_completion+0x54/0x100
[T28]  __optee_disable_shm_cache+0xc8/0x10c
[T28]  optee_shutdown+0x44/0x54
[T28]  platform_shutdown+0x24/0x40
[T28]  device_shutdown+0x124/0x230
[T28]  kernel_restart+0x44/0xb0
[T28]  __do_sys_reboot+0x114/0x240
[T28]  __arm64_sys_reboot+0x24/0x30
[T28]  invoke_syscall+0x64/0xf0
<...>

=== Reproducer #2

Can be called in cycle: run several CAs, killing of tee-supplicant and
forcing reboot in parallel - the same hang calltrace as in #1 will
appear:
adb shell "client_application" & \
    adb shell "client_application" & \
    adb shell "pkill -9 tee-supplicant" & \
    adb shell "busybox reboot -f"
---
 drivers/tee/tee_core.c  | 7 +++++--
 include/linux/tee_drv.h | 3 ++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/tee/tee_core.c b/drivers/tee/tee_core.c
index 1aac50c7c1de798d5d51bebaea4dc79297fd53ab..4b2cd20a716cecf8b89fa9ef1c64c301337e2635 100644
--- a/drivers/tee/tee_core.c
+++ b/drivers/tee/tee_core.c
@@ -121,9 +121,12 @@ static int tee_open(struct inode *inode, struct file *filp)
 
 	/*
 	 * Default user-space behaviour is to wait for tee-supplicant
-	 * if not present for any requests in this context.
+	 * if not present for any requests in this context. A client
+	 * opening the device with O_NONBLOCK requests non-blocking
+	 * behaviour instead (as required by GlobalPlatform specification),
+	 * its later modification via F_SETFL is not intended.
 	 */
-	ctx->supp_nowait = false;
+	ctx->supp_nowait = !!(filp->f_flags & O_NONBLOCK);
 	filp->private_data = ctx;
 	return 0;
 }
diff --git a/include/linux/tee_drv.h b/include/linux/tee_drv.h
index f3c5e106d853e173a3ab80bbd15d7a52c099dabc..559acf78373cce3bf006b856ceeae5dd23326164 100644
--- a/include/linux/tee_drv.h
+++ b/include/linux/tee_drv.h
@@ -32,7 +32,8 @@ struct tee_device;
  *              wait for tee-supplicant daemon to be started if not present
  *              and just return with an error code. It is needed for requests
  *              that arises from TEE based kernel drivers that should be
- *              non-blocking in nature.
+ *              non-blocking in nature. For userspace clients it is set when
+ *              the device is opened with O_NONBLOCK.
  * @cap_memref_null: flag indicating if the TEE Client support shared
  *                   memory buffer with a NULL pointer.
  */

-- 
2.34.1

