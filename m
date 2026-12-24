Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6C9606A31F
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=ypHj2uCG;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=e0pQckoV
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 47B3450387
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1798534813;
	bh=AN+2bl7rUAvZk0n0G6EDkJD0YGh0/LxvnUGeZ/2Emss=;
	h=Date:Subject:References:In-Reply-To:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=ypHj2uCGAYq7Ambqoqtkaz4fEhC9tOPL3U3ys97mj1nlbOga74cPEU/kZj1EcjK06
	 sKALEx/WudEjc1hWu6kf8cI5W9RSWS9LE/nDz6hOJFZum5Jlkt2oXWjjAGxs2FgQ5a
	 fEUPrvxKPVYE4CZjqHKztlvlztFridlzLMYMqeRfze98BjLudwdYD2VSjo461Wsa32
	 s4TzV82WMLJ7gfKlU23QuudgUFVhk4qZF5SJYc5P0zgI2hnefK2MWAhTTjGQnSMjDc
	 I9dwG8d3zYX94mqlcdY48XVTlRPKhJVtvjN1YrbILZSOpDFynQyW0qF1+TC0O9MRjD
	 iZxbY19MAsriw==
Received: from mx5.sberdevices.ru (mx5.sberdevices.ru [95.181.183.35])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id BCF4144A43
	for <op-tee@lists.trustedfirmware.org>; Thu, 24 Dec 2026 09:02:29 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=e0pQckoV;
	dkim-atps=neutral
Received: from p-antispam-ksmg-gc-msk01.sberdevices.ru (localhost [127.0.0.1])
	by mx5.sberdevices.ru (Postfix) with ESMTP id 1D4D1240006;
	Thu, 24 Dec 2026 12:02:28 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx5.sberdevices.ru 1D4D1240006
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salutedevices.com;
	s=post; t=1798102948;
	bh=PVppLxFj+0dobrhylyMYwo26K3Wkh87OwYk0FHnJzhw=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:To:From;
	b=e0pQckoVc/VdU+cQibiT8hMRvzFb4BP+HbG93/gUnTGfwvBsAIE30P4Dqr/8QN4gZ
	 NSTt2wenBxPW/aVkoqeVKRlBm1nKa6jr+kXqwe/JZeegL31+UHMXhRs1NNt7jflPSO
	 KYjPdl5Cmh4kN9IsPXv8EBenGFG3bunsWPkzfG2eDnjjr8Q3V8CTiSOk7mf4UQ1WGO
	 VcHCD5mc5K1UmpOMGfHYEDbYnpxT03W1Homtp0UhyiQTghfVKVITWYzqmQFGuUC7Jk
	 JRTY0JT9TIKc7UYc8Dmm9LER7CHVUibz+iw5xcgVhnpnYFn/na/+aH8JxwR4sxg+l6
	 obdlJnL+fYQ3g==
Received: from smtp.sberdevices.ru (p-exch-cas-s-m2.sberdevices.ru [172.16.210.3])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "*.sberdevices.ru", Issuer "Russian Trusted Sub CA" (not verified))
	by mx5.sberdevices.ru (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 12:02:27 +0300 (MSK)
Date: Thu, 24 Dec 2026 11:53:06 +0300
Subject: [PATCH 1/6] tee: optee: close race window with supp.ctx on
 teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261224-optee_fix_reboot_hangs-v1-1-f6445b1e28bb@salutedevices.com>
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
	NEURAL_HAM(-0.00)[-0.996];
	HAS_XOIP(0.00)[];
	DKIM_TRACE(0.00)[salutedevices.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: BCF4144A43
X-Spamd-Bar: ----
X-MailFrom: eabachinin@salutedevices.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: 5DQAHV5467BO64SSSC2YV67DZLD3UKSN
X-Message-ID-Hash: 5DQAHV5467BO64SSSC2YV67DZLD3UKSN
X-Mailman-Approved-At: Tue, 29 Dec 2026 09:00:08 +0000
CC: kernel@salutedevices.com, evgen89bachinin@gmail.com, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, rulkc@linuxtesting.org, Evgeny Bachinin <eabachinin@salutedevices.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/5DQAHV5467BO64SSSC2YV67DZLD3UKSN/>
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

Race is between
* the check (!supp->ctx && ctx->supp_nowait) in optee_supp_thrd_req()
* and teardown paths of tee-supplicant or shutdown in which there is
  invocation of optee_supp_release(), e.g. during closing of
  /dev/teepriv (release() callback from tee_fops)

Thread A: enter optee_supp_thrd_req(). supp->ctx points to the valid
          context.
Thread A: check if (!supp->ctx && ctx->supp_nowait). Preempted.
Thread B: enter optee_supp_release() and everything necessary is
          completed and cleaned up, including supp->ctx = NULL.
Thread A: Re-scheduled, new request is queued after optee_supp_release,
          then client waits forever on wait_for_completion_killable,
          because nobody ever completes it after teardown happened

Patch drops the lockless fast-path and evaluates the condition only
while holding the lock.

Signed-off-by: Evgeny Bachinin <eabachinin@salutedevices.com>
---

=== Reproducer

1) Apply modifications, like pseudocode below:
* drivers/tee/optee/core.c:
```
+int optee_supp_race_test;
+
+static ssize_t supp_race_test_store()
+{

+    kstrtoint(buf, 10, &optee_supp_race_test);
+    return count;
+}
+static DEVICE_ATTR_WO(supp_race_test);
 static struct attribute *optee_dev_attrs[] = {
     &dev_attr_rpmb_routing_model.attr,
+    &dev_attr_supp_race_test.attr,

```

* drivers/tee/optee/supp.c
```
+extern int optee_supp_race_test;
+static DECLARE_COMPLETION(supp_release_done);

void optee_supp_release()
{
<...>
     supp->ctx = NULL;
     supp->req_id = -1;

+    if (optee_supp_race_test) {
+        complete(&supp_release_done);
+    }
+
     mutex_unlock(&supp->mutex);
 }

 u32 optee_supp_thrd_req()
{
<...>
     req->param = param;

+    if (optee_supp_race_test) {
+        wait_for_completion(&supp_release_done);
+    }
+
     /* Insert the request in the request list */
     mutex_lock(&supp->mutex);
     /*
<...>
+    pr_info("waiting for supplicant response\n");
     if (wait_for_completion_killable(&req->c)) {
         mutex_lock(&supp->mutex);
         if (req->in_queue) {
```

2)
adb shell1:
```
echo 1 > /sys/devices/virtual/tee/tee0/supp_race_test
client_application
  <... hangs & is not unblocked by kill of tee-supplicant ...>
```

adb shell2:
```
pkill -9 tee-supplicant
```
---
 drivers/tee/optee/supp.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/tee/optee/supp.c b/drivers/tee/optee/supp.c
index 06747e90c2309b8a27cfc2e68cb29cdd4a4c0412..a5014b33355d91915332309e88c77a5f0ec5b6fd 100644
--- a/drivers/tee/optee/supp.c
+++ b/drivers/tee/optee/supp.c
@@ -91,13 +91,6 @@ u32 optee_supp_thrd_req(struct tee_context *ctx, u32 func, size_t num_params,
 	struct optee_supp_req *req;
 	u32 ret;
 
-	/*
-	 * Return in case there is no supplicant available and
-	 * non-blocking request.
-	 */
-	if (!supp->ctx && ctx->supp_nowait)
-		return TEEC_ERROR_COMMUNICATION;
-
 	req = kzalloc_obj(*req);
 	if (!req)
 		return TEEC_ERROR_OUT_OF_MEMORY;
@@ -109,6 +102,20 @@ u32 optee_supp_thrd_req(struct tee_context *ctx, u32 func, size_t num_params,
 
 	/* Insert the request in the request list */
 	mutex_lock(&supp->mutex);
+	/*
+	 * Return in case there is no supplicant available and non-blocking
+	 * request.
+	 * Protect w.r.t. teardown paths (i.e. optee_supp_release() invocation)
+	 * when all requests from request list are completed by this point.
+	 * So prevent the addition of new one, otherwise leading to infinite
+	 * wait during teardown.
+	 */
+	if (!supp->ctx && ctx->supp_nowait) {
+		mutex_unlock(&supp->mutex);
+		kfree(req);
+		return TEEC_ERROR_COMMUNICATION;
+	}
+
 	req->id = idr_alloc(&supp->idr, req, 1, 0, GFP_KERNEL);
 	if (req->id < 0) {
 		mutex_unlock(&supp->mutex);

-- 
2.34.1

