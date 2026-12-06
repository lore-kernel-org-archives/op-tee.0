Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FFA606A31D
	for <op-tee@archiver.kernel.org>; Mon,  7 Dec 2026 08:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=po570GyW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=dSf0e6PX
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 4791D50382
	for <op-tee@archiver.kernel.org>; Mon,  7 Dec 2026 08:09:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796630978;
	bh=vSt0Q2DVp22HMjkxxi7yLZgQiYDjEGFVsFefK/8rm2E=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=po570GyWd5OTHG/I2rwmBZZscPITS3aFTkjrnDuPqCThanXdBQv+tW0u/7S8dlDsZ
	 c6W063ixCwEYxy2wKph7my1mh7IYhiIlJE4eHgJBmvnIrEi5S1npA6+jwPgGTfRR8x
	 kTiX/14EJhmy7UmvWGhsQwUQ+NI2SolZB++fl17ecEqDMy4e4CW2Zk6foB8LywihL5
	 6mNdyOW5G8j/tTOxYGqj+U9upp0rHlADJiU+xWg3WnAFTUtB3MJfWC20kmsAPP7zRU
	 xoUTJ4HFhMELx78F8fFDi2TNhtmorn0rW+uy4Zbrsm5EMV1IdZDz1+FQxaXIGhCc1K
	 J1T3S9YYqdA/Q==
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 2ACF545523
	for <op-tee@lists.trustedfirmware.org>; Sun,  6 Dec 2026 11:38:34 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (1024-bit key; unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=dSf0e6PX;
	dkim-atps=neutral
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796557112; bh=Y6Lp/FtmCMZ+fO2mjCHQvB7ygXacy8uotHa58DJWDqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dSf0e6PXiofDcOUi9fdM+GFJbRPb1+VEQooNrD/8AF9M1teFNWz51iODMRLfKOIGA
	 ROfj30dwj0qYn0ntFHCUF6M/8hXj0BU1q+fNuj8mlNB2jx3Xn4FmpW55Qf0e/Vj+qg
	 f00O02wJeHUzOZP67fr3nkJk6dUwtxmHk/PGoftM=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 98F1AECE; Sun, 06 Dec 2026 19:38:15 +0800
X-QQ-mid: xmsmtpt1796557106t8j0kf7bh
Message-ID: <tencent_503B7C2FDA544BCD29B3FBB7AE5E059C9006@qq.com>
X-QQ-XMAILINFO: ODQfruXGvXmaqTp72PlCaSg6XNpPSoQTH64sA9RksBvgyuJi6Q5IC9gPWQe0kQ
	 uJUTgCPqQcvbMjOQkko+5G6lxtngwKGVi2RB1UjJCgRRxi/ooD/0V/e/MkiHHDqhFEAJx6SdM6AM
	 oHDLYGkbSKGVrpgovrBcw8Xr73OxZS5cJVkpgn1X7n4CLvXjnmodlANUtuSN31prEaDWTbWtZzW5
	 Xgx1wyQZlLzh6iRJAaDa2CuoL+P6Bc0hoCFRsNOYkzjZOaRmNTTLFTutSZvTU761fKVMbOdpqz3Q
	 t8zsWKeMYVlM+3eabHAzkNreGqPayZCef161m0bWI9g5WhT/WdZ1qNm9iQdb0IEvFMPa1H0OTvfK
	 C5IfvouS5XMozpTkE4mUExp800hoDIerdFiXJGTQm+K2s73PLNCZGczX2ZeubPC8RSiiI+uwC5U+
	 JsLxPaMHq4M7akSwaeRMnw/IMfiojjH2wVocZ5oIdl1SC7hd5ODmOTkNMa1cxTKSdHtzs1GTfVYB
	 n9fbaZFqk+lff41Ags9E0KwKzf8cCeMiYnRM0qKvNr3U//bFtA4cL8ZIuybb9+TiyfE2tmPkxNzf
	 NtjadX/v5ck7KXrjZa52yjLqOzf+tC4BRSUBcWlPHsbVTxEocrVMfTLWNpcbrXaYFjnfB5+L3IZY
	 O1wqSN31oXFAO6Gw+IgYZENloy/0XEPGw4zwK6Bv9CxoxsCQFRDqkEffPxRXcWTZl9hownGutK9C
	 iOnImyhCWWAuS9OnfwKYf6knbUCQHRMmSBHyNN2dX12UzF6/HLz30I9QYyyQ7vi+iMdNFiRSDD7j
	 d1V1av15mK5rpdQJFbPP7mqeVn0YBsmucd7NznvSY5QHeVuyYbhoDIX7W9T9o8/G3b+pnNYh3H95
	 NpFwmawo3QDxLcAvpnaphlgZ0mOaFZn1HxDtvSg3PUtnf/pkj3wRZ8a2dbD0/qfNfIbJBHyT6LG0
	 Hm9FnIQMFqlB8Ckg213gRtiWqLVKMtwV3IM2sWRckiILTbJr1pqGA7NSlL90c0ZPl5b9DmmsDqVD
	 gW3Lofy45oT+UU6nzptQDZcBjUnoCtmwUDYsoRqvJd2R5Y9dAiJTLrRqctjzBK+ODfuihOlC3rjo
	 VPr1mQXxIm4lyML6Ytoi/v/HvwmvqrQ1ve942fkxJwFO5d5Y0=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
To: Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH 2/2] optee: avoid phys_addr_t truncation in dynamic protected memory pool
Date: Sun,  6 Dec 2026 19:38:13 +0800
X-OQ-MSGID: <20261206113813.9768-3-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206113813.9768-1-1045704958@qq.com>
References: <20261206113813.9768-1-1045704958@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-3.50 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	R_MISSING_CHARSET(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[qq.com,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:203.205.221.128/25:c];
	R_DKIM_ALLOW(-0.20)[qq.com:s=s201512];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_COUNT_ONE(0.00)[1];
	ASN(0.00)[asn:132203, ipnet:203.205.220.0/23, country:CN];
	DWL_DNSWL_NONE(0.00)[qq.com:dkim];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVFROM(0.00)[qq.com];
	ARC_NA(0.00)[];
	FREEMAIL_FROM(0.00)[qq.com];
	RCVD_IN_DNSWL_NONE(0.00)[203.205.221.164:from];
	RCPT_COUNT_FIVE(0.00)[6];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[lists.trustedfirmware.org,vger.kernel.org,qq.com];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	NEURAL_HAM(-0.00)[-0.999];
	DKIM_TRACE(0.00)[qq.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 2ACF545523
X-Spamd-Bar: ---
X-MailFrom: 1045704958@qq.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: HQYSWBEOVWPXZ5RVH5S67SGATNPMVMAE
X-Message-ID-Hash: HQYSWBEOVWPXZ5RVH5S67SGATNPMVMAE
X-Mailman-Approved-At: Mon, 07 Dec 2026 08:04:15 +0000
CC: op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, Jingyi Sun <1045704958@qq.com>, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/HQYSWBEOVWPXZ5RVH5S67SGATNPMVMAE/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Jingyi Sun via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Jingyi Sun <1045704958@qq.com>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

init_dyn_protmem() allocates DMA pages via tee_shm_alloc_dma_mem(), which
sets rp->protmem->paddr from page_to_phys(page) (a 64-bit phys_addr_t on
32-bit kernels with LPAE, where optee_set_dma_mask() explicitly enables
pa_width > 32). It then passes rp->protmem->paddr directly to
gen_pool_add(), and protmem_pool_op_dyn_alloc() /
protmem_pool_op_dyn_free() pass physical addresses directly through
gen_pool_alloc() and gen_pool_free().

Because gen_pool stores addresses as unsigned long and treats 0 as an
allocation failure, a dynamic protected memory pool above 4 GiB on a
32-bit LPAE kernel has its upper 32 bits truncated: allocations either
fail with -ENOMEM when the low 32 bits are zero, or return a bogus low
physical address that corrupts phys_to_page(pa) and underflows
*offs = pa - rp->protmem->paddr.

Use gen_pool_add_virt() with PAGE_SIZE as a non-zero synthetic virtual
base, obtain the full phys_addr_t via gen_pool_virt_to_phys(), and map
sg_phys(sg) back to the synthetic address on free. Also pass the aligned
size sz on the allocation error path to match gen_pool_alloc().

Fixes: 2b78d79cdf96 ("optee: FF-A: dynamic protected memory allocation")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/tee/optee/protmem.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
index bf2c678108df..716e2b257ec0 100644
--- a/drivers/tee/optee/protmem.c
+++ b/drivers/tee/optee/protmem.c
@@ -57,14 +57,19 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 		goto err_put_shm;
 	rp->protmem->flags |= TEE_SHM_DYNAMIC;
 
+	if (!rp->protmem->size || rp->protmem->size > ULONG_MAX - PAGE_SIZE) {
+		rc = -EINVAL;
+		goto err_reclaim;
+	}
+
 	rp->gen_pool = gen_pool_create(PAGE_SHIFT, -1);
 	if (!rp->gen_pool) {
 		rc = -ENOMEM;
 		goto err_reclaim;
 	}
 
-	rc = gen_pool_add(rp->gen_pool, rp->protmem->paddr,
-			  rp->protmem->size, -1);
+	rc = gen_pool_add_virt(rp->gen_pool, PAGE_SIZE, rp->protmem->paddr,
+			       rp->protmem->size, -1);
 	if (rc)
 		goto err_free_pool;
 
@@ -135,6 +140,7 @@ static int protmem_pool_op_dyn_alloc(struct tee_protmem_pool *pool,
 {
 	struct optee_protmem_dyn_pool *rp = to_protmem_dyn_pool(pool);
 	size_t sz = ALIGN(size, PAGE_SIZE);
+	unsigned long va;
 	phys_addr_t pa;
 	int rc;
 
@@ -142,8 +148,8 @@ static int protmem_pool_op_dyn_alloc(struct tee_protmem_pool *pool,
 	if (rc)
 		return rc;
 
-	pa = gen_pool_alloc(rp->gen_pool, sz);
-	if (!pa) {
+	va = gen_pool_alloc(rp->gen_pool, sz);
+	if (!va) {
 		rc = -ENOMEM;
 		goto err_put;
 	}
@@ -152,12 +158,13 @@ static int protmem_pool_op_dyn_alloc(struct tee_protmem_pool *pool,
 	if (rc)
 		goto err_free;
 
+	pa = gen_pool_virt_to_phys(rp->gen_pool, va);
 	sg_set_page(sgt->sgl, phys_to_page(pa), size, 0);
 	*offs = pa - rp->protmem->paddr;
 
 	return 0;
 err_free:
-	gen_pool_free(rp->gen_pool, pa, size);
+	gen_pool_free(rp->gen_pool, va, sz);
 err_put:
 	put_dyn_protmem(rp);
 
@@ -172,7 +179,9 @@ static void protmem_pool_op_dyn_free(struct tee_protmem_pool *pool,
 	int i;
 
 	for_each_sgtable_sg(sgt, sg, i)
-		gen_pool_free(rp->gen_pool, sg_phys(sg), sg->length);
+		gen_pool_free(rp->gen_pool,
+			      sg_phys(sg) - rp->protmem->paddr + PAGE_SIZE,
+			      sg->length);
 	sg_free_table(sgt);
 	put_dyn_protmem(rp);
 }
-- 
2.43.0

