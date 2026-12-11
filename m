Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6B8606A334
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=ZwScOlwg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MuCHJoqc
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id D70265036A
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796985935;
	bh=sTuUH+cxkZppq1sn7uz6k5Yft3XLIWdQd4s+quP8iBM=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=ZwScOlwgUPl0GP36y+ERa+IbcYY+Eq7dxcivsqAaBmfnfWHxK5g6GKUYzc+IfbGY9
	 dbV9guYFsXtlHlonI9XzqXKveLygXzus6VQrnlbUmy3svtj5HLl86hdePBbqkoZt9p
	 Xx2O/aznbj9jeKHc4Bs+d2vXm1jexB+mx1yd5v6HTcoXnyfQ7z15uvJ5WNiVZTyUf5
	 Ky78Ougqmt2setHfYa0Z0VWS509n+MdIbe2jTQkjXJOS5vrw1qUfiKFvPPj57zuXJs
	 Irgl2ExD+G7JPpujQjZ07m2U38+/lTjj4QflpBff/KQTGnPi7PdLJd0URafkGPMDIC
	 YfadSxR1A7zJw==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 5BA6450373
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 10:43:13 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MuCHJoqc;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A138F60CA0
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 10:43:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B34E1F0093B;
	Fri, 11 Dec 2026 10:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985792;
	bh=lPSLnr011A7hyZQ4Oh7nRSGrPX7rA5KgWfVCtfDeses=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MuCHJoqcc0+4VgMnl0D9oSo8n1jBznnv+aPdzpNaljizuetgQWZiSE3NekpaSC3gP
	 HmJWipe+dGUenog599tYdtn4VkCftRk5kMgiGtt9QS/UX0GrroE8U8etKBaAVL2T5N
	 zEuxBrctTXdetbvU+g1T0cLwiVFooCnAJqT8MRAVHKaDfB/yrZWzbDYdZ+YU1lRdn6
	 34jCsf4HPM4EAwMuzCARCzOnGGXlINkIiMf1wJz+2qHxYMkexODyRfL2uF8V3EsLcw
	 eS2rM6MufRa+K9zJWLp4ZIehtOC8JMbNWjVEBaMHq/idopcM7hDogTNkf9IRDwypJM
	 Dnk9urUIXVZLQ==
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH 07/10] tee: optee: Serialise dynamic protmem pool teardown with refcount_dec_and_mutex_lock()
Date: Fri, 11 Dec 2026 10:40:36 +0000
Message-ID: <20261211104200.3403178-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.20 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	RCVD_IN_DNSWL_MED(-0.20)[172.105.4.254:from];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[treewide];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 5BA6450373
X-Spamd-Bar: ------
Message-ID-Hash: MAZS2Q5KEPPWICMBDMCJLHJSKGGPZJTW
X-Message-ID-Hash: MAZS2Q5KEPPWICMBDMCJLHJSKGGPZJTW
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/MAZS2Q5KEPPWICMBDMCJLHJSKGGPZJTW/>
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

put_dyn_protmem() decrements rp->refcount to zero before acquiring
rp->mutex.  A concurrent get_dyn_protmem() can fail
refcount_inc_not_zero(), acquire rp->mutex first, observe a non-NULL
rp->gen_pool, and call refcount_inc() on a zero refcount while
put_dyn_protmem() subsequently destroys the pool.  Additionally,
init_dyn_protmem() publishes rp->refcount without release ordering
relative to rp->gen_pool initialisation for the lockless fast path.

Use refcount_dec_and_mutex_lock() in put_dyn_protmem() so the final
decrement to zero and pool release are atomic under rp->mutex, and
publish the initial refcount with release semantics in
init_dyn_protmem().

Fixes: 2b78d79cdf96 ("optee: FF-A: dynamic protected memory allocation")
Closes: https://sashiko.dev/#/bug/linux-b5f17a7f-0f8f-4f04-918e-6dac8233df29
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/optee/protmem.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
index bf2c678108df..cf9e693b0ebf 100644
--- a/drivers/tee/optee/protmem.c
+++ b/drivers/tee/optee/protmem.c
@@ -68,7 +68,7 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 	if (rc)
 		goto err_free_pool;
 
-	refcount_set(&rp->refcount, 1);
+	refcount_set_release(&rp->refcount, 1);
 	return 0;
 
 err_free_pool:
@@ -87,14 +87,13 @@ static int get_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 {
 	int rc = 0;
 
-	if (!refcount_inc_not_zero(&rp->refcount)) {
+	if (!refcount_inc_not_zero_acquire(&rp->refcount)) {
 		mutex_lock(&rp->mutex);
 		if (rp->gen_pool) {
 			/*
 			 * Another thread has already initialized the pool
-			 * before us, or the pool was just about to be torn
-			 * down. Either way we only need to increase the
-			 * refcount and we're done.
+			 * before us. We only need to increase the refcount
+			 * and we're done.
 			 */
 			refcount_inc(&rp->refcount);
 		} else {
@@ -121,8 +120,7 @@ static void release_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 
 static void put_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 {
-	if (refcount_dec_and_test(&rp->refcount)) {
-		mutex_lock(&rp->mutex);
+	if (refcount_dec_and_mutex_lock(&rp->refcount, &rp->mutex)) {
 		if (rp->gen_pool)
 			release_dyn_protmem(rp);
 		mutex_unlock(&rp->mutex);
-- 
2.56.1.987.g2ec0ab4260-goog

