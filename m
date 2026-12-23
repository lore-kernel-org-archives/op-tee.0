Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9096606A336
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 11:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=pvMGi8MN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0gUxhpE
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 3719E50360
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 11:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1798025151;
	bh=UlUsngCtGS8agkfQnmplYhli4kxHWHyvWZL8sGyYzZk=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=pvMGi8MNjVFy/flrpVhhmy6ERNauXpIGD2miTEBufhuCosNoFQktjhVxom/v6u9ai
	 HreiQ6/Ls05yJUjaiwyLWtjR4Ds7CuUlUyZY/1fl7ehFIp6GPefxTTZljIo1FkQO3w
	 YNKKKZokvjH2mb93udcsp/mVHS2w4kcEnrKgMmKtH01XM+OI6z4lzkzf2RA0Q5phZ/
	 VgMoZNTO/1tmVXP/jZBlNbv7kpTTuw/pX7a4WOMXc1P0lU9pMjCfuUqSUlAIeu0RDr
	 qIy/nC7hxYyeIuUj5NHYcPlL+aBnNU+LcYPtjABhBpMmWFaRABIDL3NgkKd7T98L9b
	 qTQbEtXBRY7SQ==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id C66B95037E
	for <op-tee@lists.trustedfirmware.org>; Wed, 23 Dec 2026 11:23:30 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0gUxhpE;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4BBAF402F4;
	Wed, 23 Dec 2026 11:23:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D52E71F000DB;
	Wed, 23 Dec 2026 11:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025010;
	bh=WcDHffC44SRP6w8KxSbeCzaGKzbM7kaqdtE8jmNwf0s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I0gUxhpEEsuseQ307kddY7f2+sqMBT+5WhZ/Z5CGlTnnGjsJZRFlcFMxliGK9HImy
	 P5w0aEs87AsfmsSr/Xq5qv8cprOXXtwqyF485JjA3Lexi9NM1d5fLhmtLgHgZRfPbP
	 I1BP+KtOtlXP/m52a/xNm/fNcA5vmwKvjjOleea94JGvbwEXCQTQOYQDxQaixoaxr6
	 2/qM+IVtSDSdZzyg+fiQTjdHleoniTdn6UeDn1eTwDQ2bFgOyXLkBQBFEh5Jr41rwR
	 ZIdfu/akJQ7kJvNx3Vy4Jp1N2GaanEKxuuy2dJHMDnmOJDgb1LAjvcXWemZ9sxKnCs
	 brfxI6gvtspog==
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH v2 07/10] tee: optee: Serialise dynamic protmem pool teardown with refcount_dec_and_mutex_lock()
Date: Wed, 23 Dec 2026 11:20:34 +0000
Message-ID: <20261223112206.439748-8-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223112206.439748-1-lee@kernel.org>
References: <20261223112206.439748-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-5.00 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_TRACE(0.00)[kernel.org:+];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received,172.234.252.31:from];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	TAGGED_RCPT(0.00)[treewide];
	RCPT_COUNT_SEVEN(0.00)[8];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: C66B95037E
X-Spamd-Bar: -----
Message-ID-Hash: NHUSEYKB63UBLY25ARDGZQRQ7CIVA62P
X-Message-ID-Hash: NHUSEYKB63UBLY25ARDGZQRQ7CIVA62P
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org, Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/NHUSEYKB63UBLY25ARDGZQRQ7CIVA62P/>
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
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Sumit Garg
 - Rebase onto latest linux-next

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
2.98.0.rc2.307.g244b56dba8-goog

