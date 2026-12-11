Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3725D606A686
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=3nHnJV6f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFqOVdvm
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 86D5A45495
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796985905;
	bh=ea11GI4DRziymvyqhkdeImVVkHpchT+0jE8sIGVniUg=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=3nHnJV6fp0Z7xhh2HnAullymc9b4Jst/8fYLql1eqT9UoFNoZaTYlFR3MPwgodRBz
	 lcxFJ4A2RMF/QXoXjL4W4Ihpc9+vG51U1foufejY/E4JqSWSYxRBGhs/4yx6ZUFoaP
	 e2NfXCWupqYOsYGRa3x/Z6X/afhPkiT+Ozfu41AvBYPXJ69WpxLIkqwStaS4WFnUJe
	 JkcXOuo59dW1jc8Puf8c488lISUyYhHsJyVf/qbpcOG0OaqrqoMW6a6BZJPz9kbSEw
	 AYNRSXIp93sxCS+Uin3/fS0jA3yYd1i/dx/9UqYEnnf/Up5yf8KtCKyQxRsi91wUXy
	 jiZGZSWZ6UMiQ==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id E179C50369
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 10:43:05 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFqOVdvm;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4C84D4363F;
	Fri, 11 Dec 2026 10:43:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C14321F0093B;
	Fri, 11 Dec 2026 10:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985785;
	bh=jO/Jmi0/zYzCkCrTHeaT9F+Mt/xOA60fNewOnpvLHbg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jFqOVdvmvI5m/WLy5Kn31A0bVSG1MUlp5LBpNYcWdcsWXRaBBijnQOMavYkZHSiJ8
	 HOkF/quCa+Th5rU2pRqn9Fzq2SMy9iIlQVjKnRXjR+mYxjpw+0S8bpPVUwXADpk6G3
	 RjXgO5hIZ0uL5IJFSD23HY2550Vv1e8KtcAcJlYFETGbf4OkQ6AElCnh0Yvfve8ym1
	 +hLDbVET5QLAjUv14TSfFExIECoiwi5udonlJgnC78dzAwkrClIKaGveJiS4j6d1am
	 SzGiQFV7kLmzmVovwr/yWFwQoYQbANz/S2j/HhM5EoW/Ofq+1zoRiRKSd+R8MwROs0
	 J7hCZom819V1g==
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Aristo Chen <aristo.chen@canonical.com>,
	Rodrigo Zaiden <rodrigoffzz@gmail.com>,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH 06/10] tee: optee: Initialise scan_bus_work in probe and cancel it on removal
Date: Fri, 11 Dec 2026 10:40:35 +0000
Message-ID: <20261211104200.3403178-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-5.60 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
	RCVD_IN_DNSWL_LOW(-0.10)[172.234.252.31:from];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_TO(0.00)[kernel.org,canonical.com,gmail.com,lists.trustedfirmware.org];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	NEURAL_HAM(-0.00)[-0.999];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: E179C50369
X-Spamd-Bar: -----
Message-ID-Hash: OQX5GOSHGQVH7VFHXDGS5JO6MH572HN6
X-Message-ID-Hash: OQX5GOSHGQVH7VFHXDGS5JO6MH572HN6
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/OQX5GOSHGQVH7VFHXDGS5JO6MH572HN6/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Lee Jones via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Lee Jones <lee@kernel.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

optee_open() lazily calls INIT_WORK() and schedule_work() on
optee->scan_bus_work, and optee_remove_common() only cancels
rpmb_scan_bus_work without cancelling scan_bus_work.  A pending or
running optee_bus_scan() can therefore run concurrently with or after
optee_remove_common(), causing a use-after-free or racing with
optee_unregister_devices().

Initialise optee->scan_bus_work during probe in both the SMC and FF-A
ABIs before registering the TEE devices, and call disable_work_sync()
on it in optee_remove_common() and the probe error paths.

Fixes: cab4a9bc06fd ("tee: optee: Remove redundant custom workqueue")
Closes: https://sashiko.dev/#/bug/linux-fc7bfa02-c690-44cf-81db-92f6e154fee6
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/optee/core.c          | 4 ++--
 drivers/tee/optee/ffa_abi.c       | 3 +++
 drivers/tee/optee/optee_private.h | 1 +
 drivers/tee/optee/smc_abi.c       | 3 +++
 4 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/tee/optee/core.c b/drivers/tee/optee/core.c
index a52c1f498b99..a42dc6b1704e 100644
--- a/drivers/tee/optee/core.c
+++ b/drivers/tee/optee/core.c
@@ -86,7 +86,7 @@ int optee_get_revision(struct tee_device *teedev, char *buf, size_t len)
 	return 0;
 }
 
-static void optee_bus_scan(struct work_struct *work)
+void optee_bus_scan(struct work_struct *work)
 {
 	WARN_ON(optee_enumerate_devices(PTA_CMD_GET_DEVICES_SUPP));
 }
@@ -144,7 +144,6 @@ int optee_open(struct tee_context *ctx, bool cap_memref_null)
 		}
 
 		if (!optee->scan_bus_done) {
-			INIT_WORK(&optee->scan_bus_work, optee_bus_scan);
 			schedule_work(&optee->scan_bus_work);
 			optee->scan_bus_done = true;
 		}
@@ -198,6 +197,7 @@ void optee_remove_common(struct optee *optee)
 	blocking_notifier_chain_unregister(&optee_rpmb_intf_added,
 					   &optee->rpmb_intf);
 	cancel_work_sync(&optee->rpmb_scan_bus_work);
+	disable_work_sync(&optee->scan_bus_work);
 	/* Unregister OP-TEE specific client devices on TEE bus */
 	optee_unregister_devices();
 
diff --git a/drivers/tee/optee/ffa_abi.c b/drivers/tee/optee/ffa_abi.c
index 702da7d98fbc..6d15b40f929c 100644
--- a/drivers/tee/optee/ffa_abi.c
+++ b/drivers/tee/optee/ffa_abi.c
@@ -1165,6 +1165,8 @@ static int optee_ffa_probe(struct ffa_device *ffa_dev)
 	if (optee_ffa_protmem_pool_init(optee, sec_caps))
 		pr_info("Protected memory service not available\n");
 
+	INIT_WORK(&optee->scan_bus_work, optee_bus_scan);
+
 	rc = tee_device_register(optee->teedev);
 	if (rc)
 		goto err_unregister_devices;
@@ -1185,6 +1187,7 @@ static int optee_ffa_probe(struct ffa_device *ffa_dev)
 	return 0;
 
 err_unregister_devices:
+	disable_work_sync(&optee->scan_bus_work);
 	optee_unregister_devices();
 	if (optee->ffa.bottom_half_value != U32_MAX)
 		notif_ops->notify_relinquish(ffa_dev,
diff --git a/drivers/tee/optee/optee_private.h b/drivers/tee/optee/optee_private.h
index 94a4f251f5cf..28c002585fd5 100644
--- a/drivers/tee/optee/optee_private.h
+++ b/drivers/tee/optee/optee_private.h
@@ -362,6 +362,7 @@ int optee_cancel_req(struct tee_context *ctx, u32 cancel_id, u32 session);
 #define PTA_CMD_GET_DEVICES_RPMB	0x2
 int optee_enumerate_devices(u32 func);
 void optee_unregister_devices(void);
+void optee_bus_scan(struct work_struct *work);
 void optee_bus_scan_rpmb(struct work_struct *work);
 int optee_rpmb_intf_rdev(struct notifier_block *intf, unsigned long action,
 			 void *data);
diff --git a/drivers/tee/optee/smc_abi.c b/drivers/tee/optee/smc_abi.c
index 51624443359b..c6d1aad7954d 100644
--- a/drivers/tee/optee/smc_abi.c
+++ b/drivers/tee/optee/smc_abi.c
@@ -1908,6 +1908,8 @@ static int optee_probe(struct platform_device *pdev)
 	if (optee->smc.sec_caps & OPTEE_SMC_SEC_CAP_DYNAMIC_SHM)
 		pr_info("dynamic shared memory is enabled\n");
 
+	INIT_WORK(&optee->scan_bus_work, optee_bus_scan);
+
 	rc = tee_device_register(optee->teedev);
 	if (rc)
 		goto err_disable_shm_cache;
@@ -1928,6 +1930,7 @@ static int optee_probe(struct platform_device *pdev)
 	return 0;
 
 err_disable_shm_cache:
+	disable_work_sync(&optee->scan_bus_work);
 	if (!optee->rpc_param_count)
 		optee_disable_shm_cache(optee);
 	optee_smc_notif_uninit_irq(optee);
-- 
2.56.1.987.g2ec0ab4260-goog

