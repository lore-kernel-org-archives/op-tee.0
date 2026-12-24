Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0D0606A31F
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=P+OP1KdI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=TmiDGTVS
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 33A0350372
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1798534903;
	bh=zJz2KSh/ztecAP6i4+xH3gnX4DW/09bjbe4Shy4E8Iw=;
	h=Date:Subject:References:In-Reply-To:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=P+OP1KdIwPN0k5PUM3bhXqHAHTaqSpDO/lSSJgF7hkY0KVZyxYobvWRXvBPHY6OAF
	 Z+QBiaSs5urlk4MSS0xjiBzjJxR2I8KXvhuK8RJnI0IiVxMFFrLOKc9taZLu3fAJQk
	 03D7f3KSiPhYoISeOHMviXElmoNSqAj+1Mz8gbV7DLg9/UJlFCtU2sEIfm6cYo56gr
	 s/S6zBVXIqt+LpXwb+83nWnvOQdUAWWPf9SLkWeJsKVp5X3H1zwu9Ap3OpDRxZ2rmt
	 EwwFoR7630W53NXmld7qe+lf942Op87V3TMqczlQW+gMFx39WoxMC8LPQXr0mIz/qO
	 i0NXrt/zhGNmw==
Received: from mx5.sberdevices.ru (mx5.sberdevices.ru [95.181.183.35])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id B969D454D3
	for <op-tee@lists.trustedfirmware.org>; Thu, 24 Dec 2026 09:02:30 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=TmiDGTVS;
	dkim-atps=neutral
Received: from p-antispam-ksmg-gc-msk01.sberdevices.ru (localhost [127.0.0.1])
	by mx5.sberdevices.ru (Postfix) with ESMTP id 6D915240055;
	Thu, 24 Dec 2026 12:02:29 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx5.sberdevices.ru 6D915240055
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salutedevices.com;
	s=post; t=1798102949;
	bh=GLZxjyqKXR6O4zoJ/HbbC0PKRXDcG3U3fx3q1iLttLo=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:To:From;
	b=TmiDGTVSKtIRnIbaqrjcnHs8YtYW3habJt03gy9HEUEJ0j+u9r4KPgzxTt1Be+KT/
	 I/dygAj3EbWqQlnU3Pkusbl+R92gLntN3fGB1bMjvkC+7DFYtIUJv/gW6ilDZ5q1Ep
	 jGPXotv80W7Lmhvdby3xw0cikCAepDQL8pYu0oke8CPQemIa4NgY5A2s6nhq12vJ8Q
	 3njfPKO91AYZoVKZnm4u5POw7csmXtXDTnjREY4GdZzfLk9WgSz0QH5BiL6FpPfpUr
	 6RMQhrmnWZFsx8avmZ6RMeiG74KtIs2EYbgm+DAPSMfheemf6JHL23qsyEP2oA9lDT
	 r4YFtTOUtXWPQ==
Received: from smtp.sberdevices.ru (p-exch-cas-s-m2.sberdevices.ru [172.16.210.3])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "*.sberdevices.ru", Issuer "Russian Trusted Sub CA" (not verified))
	by mx5.sberdevices.ru (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 12:02:29 +0300 (MSK)
Date: Thu, 24 Dec 2026 11:53:10 +0300
Subject: [PATCH 5/6] optee: signalize about shutting down
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261224-optee_fix_reboot_hangs-v1-5-f6445b1e28bb@salutedevices.com>
References: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
In-Reply-To: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
To: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>
X-Mailer: b4 0.14.2
X-ClientProxiedBy: p-exch-cas-s-m2.sberdevices.ru (172.16.210.3) To
 p-exch-cas-s-m2.sberdevices.ru (172.16.210.3)
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: eabachinin@salutedevices.com
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555, {Tracking_from_domain_doesnt_match_to}, d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;smtp.sberdevices.ru:5.0.1,7.1.1;salutedevices.com:7.1.1;127.0.0.199:7.1.2, {Tracking_test_seen_ips_negative}, {Tracking_test_seen_urls_domains_negative}, FromAlignment: s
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
X-Rspamd-Queue-Id: B969D454D3
X-Spamd-Bar: ----
X-MailFrom: eabachinin@salutedevices.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: 2CWMJLKQHU72QW5KRST7XGCI2FJNJYRX
X-Message-ID-Hash: 2CWMJLKQHU72QW5KRST7XGCI2FJNJYRX
X-Mailman-Approved-At: Tue, 29 Dec 2026 09:00:08 +0000
CC: kernel@salutedevices.com, evgen89bachinin@gmail.com, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, rulkc@linuxtesting.org, Evgeny Bachinin <eabachinin@salutedevices.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/2CWMJLKQHU72QW5KRST7XGCI2FJNJYRX/>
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

New optee clients or currently running ones can hang in
wait_for_completion_killable() or in optee_notif_wait() (during
TEEC_OpenSession), because such clients appears (and added into
supp->reqs inside optee_supp_thrd_req()) after the optee_supp_release()
completes all entries in the requests list leading to optee_shutdown()
and these clients stuck.

Patch handles both flavors of clients:
* Signalizing via shutdown flag forbids appearance of new clients.
* Checking the shutdown flag in optee_supp_thrd_req() under the lock
  guarantees the fast-fail of currently running clients with respect to
  optee_shutdown() cleanup in optee_supp_release()

Signed-off-by: Evgeny Bachinin <eabachinin@salutedevices.com>
---
 drivers/tee/optee/smc_abi.c | 3 +++
 drivers/tee/optee/supp.c    | 5 +++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tee/optee/smc_abi.c b/drivers/tee/optee/smc_abi.c
index 282faad21eba83ae28986aacf01bcf73adb2d545..55f9bafae887c322ac3af4e6d815548a6699d38e 100644
--- a/drivers/tee/optee/smc_abi.c
+++ b/drivers/tee/optee/smc_abi.c
@@ -1542,6 +1542,9 @@ static void optee_shutdown(struct platform_device *pdev)
 {
 	struct optee *optee = platform_get_drvdata(pdev);
 
+	tee_device_set_shutdown(optee->teedev);
+	tee_device_set_shutdown(optee->supp_teedev);
+
 	/*
 	 * Force complete all pending, every already queued and in-flight
 	 * requests with TEEC_ERROR_COMMUNICATION. Secure threads stuck in RPC
diff --git a/drivers/tee/optee/supp.c b/drivers/tee/optee/supp.c
index a5014b33355d91915332309e88c77a5f0ec5b6fd..5b2ca5f79bed3b9c0fb32005546b742ccbbb2979 100644
--- a/drivers/tee/optee/supp.c
+++ b/drivers/tee/optee/supp.c
@@ -104,13 +104,14 @@ u32 optee_supp_thrd_req(struct tee_context *ctx, u32 func, size_t num_params,
 	mutex_lock(&supp->mutex);
 	/*
 	 * Return in case there is no supplicant available and non-blocking
-	 * request.
+	 * request or shutdown.
 	 * Protect w.r.t. teardown paths (i.e. optee_supp_release() invocation)
 	 * when all requests from request list are completed by this point.
 	 * So prevent the addition of new one, otherwise leading to infinite
 	 * wait during teardown.
 	 */
-	if (!supp->ctx && ctx->supp_nowait) {
+	if ((!supp->ctx && ctx->supp_nowait) ||
+	    READ_ONCE(ctx->teedev->shutdown)) {
 		mutex_unlock(&supp->mutex);
 		kfree(req);
 		return TEEC_ERROR_COMMUNICATION;

-- 
2.34.1

